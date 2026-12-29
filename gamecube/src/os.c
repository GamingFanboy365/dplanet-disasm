/* Threads, messages, time: the functions of libultra on top of the kernel of libogc.
   The queues and the fields of a thread that the game can see stay in the game's memory. A thread of the kernel
   runs or is suspended exactly when the game's thread is runnable or not, so the kernel does the switching. */
#include <gccore.h>
#include <malloc.h>
#include <ogc/cast.h>
#include <string.h>
#include "os.h"

/* OSThread */
#define T_NEXT(t) L32(t)
#define T_PRI(t) L32((t) + 4)
#define T_QUEUE(t) L32((t) + 8)
#define T_ALL(t) L32((t) + 0xC)
#define T_STATE(t) L16((t) + 0x10)
#define T_SLOT(t) L32((t) + 0x18)   /* "fp" in libultra: here the number in natives[] */
enum { STOPPED = 1, RUNNABLE = 2, RUNNING = 4, WAITING = 8 };
/* OSMesgQueue */
#define Q_WAIT(q) (q)
#define Q_FULL(q) ((q) + 4)
#define Q_VALID(q) L32((q) + 8)
#define Q_FIRST(q) L32((q) + 0xC)
#define Q_COUNT(q) L32((q) + 0x10)
#define Q_MESG(q) L32((q) + 0x14)

#define LIST_END N64(0x80097ED0)    /* a thread of priority -1 */
#define ACTIVE N64(0x80097EDC)
#define CURRENT N64(0x80097EE0)
#define EVENTS N64(0x800CD330)

#define MAX_THREADS 16
static struct { KThread k; u32 ot, entry, arg, sp; } *natives[MAX_THREADS];
static int count;

#define LOCK u32 irq_ = PPCIrqLockByMsr()
#define UNLOCK PPCIrqUnlockByMsr(irq_)
#define GAME_THREAD(k) ((u32)(k)->user - N64_RAM < 0x800000u)

#ifdef OS_TRACE
u64 os_ticks[4];
static void count_time(KThread *k)
{
    static u64 last;
    u64 now = PPCGetTickCount();
    os_ticks[GAME_THREAD(k) ? 0 : k->prio == KPRIO_GFX ? 1 : k->prio >= 0x7F ? 3 : 2] += now - last;
    last = now;
}

static KThread *own[8];
static int own_count;

static void report_stack(KThread *k)
{
    u32 *stack = (u32 *)(k + 1), used = 0, sp = k->ctx.gpr[1];
    while (stack[4 + used] == 0xA5A5A5A5) used++;
    SYS_Report("  kernel: state %d suspended %d pri %d, free stack %u, at %x", k->state, k->suspend, k->prio, (unsigned)used * 4, (unsigned)k->ctx.pc);
    for (int d = 0; d < 16 && sp > 0x80003000 && sp < 0x81800000 && !(sp & 3); d++, sp = L32(sp)) SYS_Report(" %x", (unsigned)L32(sp + 4));
    SYS_Report("\n");
}

void os_report(void)
{
    for (int i = 0; i < count; i++) {
        u32 t = natives[i]->ot;
        if (!t) continue;
        SYS_Report("thread %d pri %d state %d queue %x\n", (int)L32(t + 0x14), (int)T_PRI(t), T_STATE(t), (unsigned)T_QUEUE(t));
        report_stack(&natives[i]->k);
    }
    for (int i = 0; i < own_count; i++) report_stack(own[i]);
}
#endif

/* the kernel is about to run another thread */
static KThread *on_switch(KThread *next)
{
    KThread *old = KThreadGetSelf();
#ifdef OS_TRACE
    count_time(old);
#endif
    if (GAME_THREAD(old) && T_STATE((u32)old->user) == RUNNING) T_STATE((u32)old->user) = RUNNABLE;
    if (GAME_THREAD(next)) {
        T_STATE((u32)next->user) = RUNNING;
        L32(CURRENT) = (u32)next->user;
    }
    return next;
}

void os_init(void)
{
    CAST_Init();
    KThreadSetSwitchCallback(on_switch);
}

/* The kernel keeps the conversion registers of paired singles only over interrupts, not when a thread waits.
   So all threads start with the same ones, those of CAST_Init. */
static void set_conversions(KThread *k)
{
    for (int i = 2; i < 6; i++) k->ctx.gqr[i] = (i + 2) * 0x10001;
}

KThread *os_thread(KThreadFn fn, void *arg, u32 stack, int prio)
{
    KThread *k = memalign(32, sizeof *k + stack);
    memset(k + 1, 0xA5, stack);
    KThreadPrepare(k, fn, arg, (u8 *)k + sizeof *k + stack, prio);
    set_conversions(k);
#ifdef OS_TRACE
    if (own_count < 8) own[own_count++] = k;
#endif
    KThreadResume(k);
    return k;
}

static u32 self(void)
{
    KThread *k = KThreadGetSelf();
    return GAME_THREAD(k) ? (u32)k->user : 0;
}

static KThread *native(u32 t) { return &natives[T_SLOT(t)]->k; }

/* Lists of threads: a pointer to the first one, sorted by priority */
static void enqueue(u32 list, u32 t)
{
    u32 at = list;
    while (L32(at) && L32(at) != LIST_END && (s32)T_PRI(L32(at)) >= (s32)T_PRI(t)) at = L32(at);
    T_NEXT(t) = L32(at);
    L32(at) = t;
    T_QUEUE(t) = list;
}

static void dequeue(u32 list, u32 t)
{
    for (u32 at = list; L32(at) && L32(at) != LIST_END; at = L32(at))
        if (L32(at) == t) {
            L32(at) = T_NEXT(t);
            return;
        }
}

static void wake_first(u32 list)
{
    u32 t = L32(list);
    if (!t || t == LIST_END) return;
    L32(list) = T_NEXT(t);
    T_QUEUE(t) = 0;
    T_STATE(t) = RUNNABLE;
    KThreadResume(native(t));
}

/* interrupts are off here and still off when the thread goes on */
static void wait_in(u32 list)
{
    u32 t = self();
    if (!t) {
        SYS_Report("os: a thread that is not the game's waits for a message\n");
        KThreadSuspend(KThreadGetSelf());
        return;
    }
    T_STATE(t) = WAITING;
    enqueue(list, t);
    KThreadSuspend(native(t));
}

static sptr run_thread(void *arg)
{
    typeof(natives[0]) n = arg;
    CALL(n->entry)(n->arg, 0, 0, 0, n->sp, 0, 0);
    LOCK;
    T_STATE(n->ot) = STOPPED;
    dequeue(ACTIVE, n->ot);
    n->k.user = 0;
    UNLOCK;
    return 0;
}

static u32 stack_size(u32 id)
{
    switch (id) {
    case 1: return 0x2000;      /* only starts the main program */
    case 3: return 0x20000;     /* main program */
    case 0x63: return 0x10000;  /* loader: also unpacks and sets up objects */
    default: return 0x8000;
    }
}

F(g_osCreateThread)     /* thread, id, entry, arg, stack, priority */
{
    u32 slot;
    for (slot = 0; slot < count && natives[slot]->ot != a0; slot++) ;
    if (slot < count && natives[slot]->k.state != KTHR_STATE_FINISHED) {
        KThreadSuspend(&natives[slot]->k);      /* the same place again: the old one never runs any more */
        natives[slot]->ot = 0;
        slot = count;
    }
    if (slot == count && count == MAX_THREADS) {
        SYS_Report("os: too many threads\n");
        return 0;
    }
    u32 size = stack_size(a1);
    if (slot == count) natives[slot] = memalign(32, sizeof *natives[0] + size);
    typeof(natives[0]) n = natives[slot];
    n->ot = a0;
    n->entry = a2;
    n->arg = a3;
    n->sp = ARG(4) - 0x10;
    u8 *stack = (u8 *)(n + 1);
    memset(stack, 0xA5, size);
    KThreadPrepare(&n->k, run_thread, n, stack + size, KPRIO((s32)ARG(5)));
    set_conversions(&n->k);
    n->k.user = (void *)a0;
    if (slot == count) count++;
    T_NEXT(a0) = 0;
    T_PRI(a0) = ARG(5);
    T_QUEUE(a0) = 0;
    T_STATE(a0) = STOPPED;
    S16(a0 + 0x12, 0);
    S32(a0 + 0x14, a1);
    T_SLOT(a0) = slot;
    S32(a0 + 0xF4, ARG(4) - 0x10);
    S32(a0 + 0x11C, a2);
    LOCK;
    T_ALL(a0) = L32(ACTIVE);
    S32(ACTIVE, a0);
    UNLOCK;
    return 0;
}

F(g_osStartThread)
{
    LOCK;
    u32 list = T_QUEUE(a0);
    if (T_STATE(a0) == STOPPED && list) {       /* it was waiting when it was stopped */
        T_STATE(a0) = WAITING;
        enqueue(list, a0);
        wake_first(list);
    } else if (T_STATE(a0) == STOPPED) {
        T_STATE(a0) = RUNNABLE;
        KThreadResume(native(a0));
    }
    UNLOCK;
    return 0;
}

F(g_osStopThread)
{
    LOCK;
    u32 t = a0 ? a0 : self(), state = t ? T_STATE(t) : STOPPED;
    if (state == WAITING) dequeue(T_QUEUE(t), t);
    if (state != STOPPED) {
        T_STATE(t) = STOPPED;
        if (state != WAITING) {
            T_QUEUE(t) = 0;
            KThreadSuspend(native(t));
        }
    }
    UNLOCK;
    return 0;
}

F(g_osDestroyThread)
{
    LOCK;
    u32 t = a0 ? a0 : self();
    for (u32 at = ACTIVE; L32(at) && L32(at) != LIST_END; at = L32(at) + 0xC)
        if (L32(at) == t) {
            L32(at) = T_ALL(t);
            break;
        }
    UNLOCK;
    return g_osStopThread(t, 0, 0, 0, sp, 0, 0);
}

F(g_osYieldThread)
{
    KThreadYield();
    return 0;
}

static void set_priority(u32 t, u32 pri)
{
    LOCK;
    if (T_PRI(t) != pri) {
        T_PRI(t) = pri;
        if (T_STATE(t) == WAITING) {
            dequeue(T_QUEUE(t), t);
            enqueue(T_QUEUE(t), t);
        }
        KThreadSetPrio(native(t), KPRIO((s32)pri));
    }
    UNLOCK;
}

F(g_osSetThreadPri)
{
    u32 t = a0 ? a0 : self();
    if (t) set_priority(t, a1);
    return 0;
}

F(g_osGetThreadPri)
{
    u32 t = a0 ? a0 : self();
    return t ? T_PRI(t) : 0;
}

F(g___osGetActiveQueue) { return L32(ACTIVE); }

/* The fixed version lets no other user of the heap run between these two by its priority. */
F(g_interruptsDisable)
{
    u32 t = self(), old = t ? T_PRI(t) : 0;
    if (t && (s32)old < 13) set_priority(t, 13);
    return old;
}

F(g_interruptsEnable)
{
    u32 t = self();
    if (t) set_priority(t, a0);
    return 0;
}

/* Here the interrupts are really switched off; each thread has its own state. */
F(g_osSetIntMask)
{
    u32 was = PPCMfmsr() & MSR_EE;
    if ((a0 & 0xFF01) == 1) PPCIrqLockByMsr();
    else PPCIrqUnlockByMsr(MSR_EE);
    return was ? 0x3FFF01 : 1;
}

F(g_osCreateMesgQueue)
{
    S32(Q_WAIT(a0), LIST_END);
    S32(Q_FULL(a0), LIST_END);
    Q_VALID(a0) = 0;
    Q_FIRST(a0) = 0;
    Q_COUNT(a0) = a2;
    Q_MESG(a0) = a1;
    return 0;
}

/* also from interrupts, if block is 0 */
static u32 send(u32 q, u32 mesg, u32 block, int front)
{
    LOCK;
    while ((s32)Q_VALID(q) >= (s32)Q_COUNT(q)) {
        if (!block) {
            UNLOCK;
            return -1;
        }
        wait_in(Q_FULL(q));
    }
    u32 n = Q_COUNT(q), at;
    if (front) at = Q_FIRST(q) = (Q_FIRST(q) + n - 1) % n;
    else at = (Q_FIRST(q) + Q_VALID(q)) % n;
    S32(Q_MESG(q) + 4 * at, mesg);
    Q_VALID(q)++;
    wake_first(Q_WAIT(q));
    UNLOCK;
    return 0;
}

F(g_osSendMesg) { return send(a0, a1, a2, 0); }
F(g_osJamMesg) { return send(a0, a1, a2, 1); }

F(g_osRecvMesg)
{
    LOCK;
    while (!Q_VALID(a0)) {
        if (!a2) {
            UNLOCK;
            return -1;
        }
        wait_in(Q_WAIT(a0));
    }
    if (a1) S32(a1, L32(Q_MESG(a0) + 4 * Q_FIRST(a0)));
    Q_FIRST(a0) = (Q_FIRST(a0) + 1) % Q_COUNT(a0);
    Q_VALID(a0)--;
    wake_first(Q_FULL(a0));
    UNLOCK;
    return 0;
}

F(g_osSetEventMesg)
{
    LOCK;
    S32(EVENTS + 8 * a0, a1);
    S32(EVENTS + 8 * a0 + 4, a2);
    UNLOCK;
    return 0;
}

void os_event(int event)
{
    u32 q = L32(EVENTS + 8 * event);
    if (q) send(q, L32(EVENTS + 8 * event + 4), 0, 0);
}

/* Time in units of the Nintendo 64: 46.875 MHz against 40.5 MHz here */
static u64 offset;
static u64 now(void) { return PPCGetTickCount() * 125 / 108; }

F(g_osGetCount) { return (u32)now(); }

F(g_osGetTime)
{
    u64 t = now() + offset;
    RET_V1 = (u32)t;
    return t >> 32;
}

F(g_osSetTime)
{
    offset = ((u64)a0 << 32 | a1) - now();
    return 0;
}

F(g_osVirtualToPhysical) { return a0 & 0x1FFFFFFF; }

/* Our DMA functions look after the cache themselves. */
STUB(g_osInitialize)
STUB(g_osInvalDCache)
STUB(g_osInvalICache)
STUB(g_osWritebackDCache)
STUB(g_osWritebackDCacheAll)

/* Text for the development board; the first word is the format */
F(g_osSyncPrintf)
{
    SYS_Report("game: %s", (char *)a0);
    return 0;
}
F(g_rdbPutString)
{
    SYS_Report("game: %s", (char *)a0);
    return 0;
}

/* The first thread only starts the main program; the original then stays as the idle thread. */
F(g_thread1Main)
{
    u32 t = N64(0x800A5FF0);
    S32(sp - 32 + 0x10, N64(0x800A5DB8));
    S32(sp - 32 + 0x14, 10);
    g_osCreateThread(t, 3, N64(0x80013170), 0, sp - 32, 0, 0);
    S32(N64(0x800A3DB8), 0);
    S32(N64(0x800A3DBC), 0);
    S32(N64(0x800A5DB8), 0);
    S32(N64(0x800A5DBC), 0);
    g_osStartThread(t, 0, 0, 0, sp - 32, 0, 0);
    return 0;
}
