# source gamecube/env.sh: tools for the GameCube version. Set DEVKITPRO first if it is not in /opt/devkitpro.
export DEVKITPRO=${DEVKITPRO:-/opt/devkitpro}
export DEVKITPPC=$DEVKITPRO/devkitPPC
export PATH=$DEVKITPPC/bin:$DEVKITPRO/tools/bin:$PATH
export GCFLAGS="-DGEKKO -mogc -mcpu=750 -meabi -mhard-float -O2 -Wall -fno-strict-aliasing -fwrapv -ffp-contract=off -ffixed-r14 -ffixed-fr31 -I$DEVKITPRO/libogc/include $DINO_GC_FLAGS"
export GCLIBS="-L$DEVKITPRO/libogc/lib/cube -lfat -logc -lm"
