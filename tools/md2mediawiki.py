#!/usr/bin/env python3
"""Turn the articles in wiki/github/*.md into MediaWiki markup in wiki/mediawiki/.

Edit the Markdown only.  The file name is the title: Cape-Claw.md is the page
"Cape Claw", and its first line must be "# Cape Claw" (MediaWiki shows the title
itself, so the line is dropped).  An optional last line
<!-- categories: Places, Dragon Rock --> becomes category links.

Supported: headings, paragraphs, tables, nested lists, quotes, code blocks,
rules, bold, italic, inline code, links.  Anything else in HTML is an error.

  md2mediawiki.py          write the files, delete those without a source
  md2mediawiki.py --check  only compare; exit status 1 if something differs"""
import argparse
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC, DST, INDEX = ROOT / "wiki/github", ROOT / "wiki/mediawiki", ROOT / "wiki/README.md"
BLOB = "https://github.com/GamingFanboy365/dplanet-disasm/blob/main/"

CATEGORIES = re.compile(r"<!--\s*categories:\s*(.*?)\s*-->")
LIST = re.compile(r"( *)([-*+]|\d+\.) +(.*)")
HEADING = re.compile(r"(#{1,6}) +(.*?) *#*$")
RULE = re.compile(r" *([-*_])( *\1){2,} *$")
TABLE_LINE = re.compile(r" *\|?( *:?-+:? *\|)+( *:?-+:? *)?$")
FENCE = re.compile(r" *(```+|~~~+)")
# the order matters: code first, then links, then emphasis
INLINE = re.compile(r"""
    \\(?P<esc>[!-/:-@\[-`{-~])
  | (?P<tick>`+)(?P<code>.+?)(?<!`)(?P=tick)(?!`)
  | \[(?P<text>(?:\\.|`[^`]*`|[^\]\\])*)\]\((?P<url>[^()\s]*(?:\([^()\s]*\)[^()\s]*)*)\)
  | <(?P<auto>https?://[^>\s]+)>
  | \*\*(?P<bold>\S(?:.*?\S)??)\*\*(?!\*)
  | \*(?P<italic>[^\s*](?:[^*]*[^\s*])?)\*
  | (?<!\w)_(?P<under>[^\s_](?:[^_]*[^\s_])?)_(?!\w)
""", re.X)
# what MediaWiki would take for markup in running text
MAGIC = re.compile(r"'{2,}|\[|\]|\{\{+|\}\}+|~{3,}|__(?=[A-Z])|\|")


class Error(Exception):
    pass


def title_of(path):
    return path.stem.replace("-", " ")


def html(s):
    return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


def plain(s):
    """Markdown text without its markup, for headings and anchors."""
    def one(m):
        return m["esc"] or m["code"] or m["auto"] or plain(m["text"] or m["bold"] or m["italic"] or m["under"] or "")
    return INLINE.sub(one, s)


def slug(s):
    """The anchor GitHub gives a heading."""
    return re.sub(r"[^\w\- ]", "", plain(s).lower()).replace(" ", "-")


def anchors(path):
    out, seen, code = {}, {}, False
    for line in path.read_text(encoding="utf-8").splitlines():
        if FENCE.match(line):
            code = not code
        m = None if code else HEADING.match(line)
        if m:
            s = slug(m[2])
            n = seen.get(s, 0)
            seen[s] = n + 1
            out[f"{s}-{n}" if n else s] = plain(m[2])
    return out


class Page:
    def __init__(self, path):
        self.path, self.title = path, title_of(path)
        self.lines = path.read_text(encoding="utf-8").splitlines()

    # --- inline -------------------------------------------------------------
    def text(self, s):
        if re.search(r"</?[A-Za-z!]", s):
            raise Error(f"HTML is not supported: {s.strip()[:60]!r}")
        return MAGIC.sub(lambda m: f"<nowiki>{m[0]}</nowiki>", html(s))

    def link(self, label, url):
        text = self.inline(label)
        target, _, anchor = url.partition("#")
        if re.match(r"https?://", url):
            return f"[{url} {text}]"
        if not target:
            goal = self.path
        else:
            goal = (self.path.parent / target).resolve()
        if goal.parent == SRC and goal.suffix == ".md":
            if not goal.is_file():
                raise Error(f"link to a missing article: {url}")
            page = "" if goal == self.path and anchor else title_of(goal)
            if anchor:
                names = anchors(goal)
                if anchor not in names:
                    raise Error(f"no such heading: {url}")
                page += "#" + names[anchor]
            return f"[[{page}]]" if page == text else f"[[{page}|{text}]]"
        if ROOT not in goal.parents:
            raise Error(f"link out of the repository: {url}")
        return f"[{BLOB}{goal.relative_to(ROOT).as_posix()}{'#' + anchor if anchor else ''} {text}]"

    def inline(self, s):
        out, p = [], 0
        for m in INLINE.finditer(s):
            out.append(("text", self.text(s[p:m.start()])))
            p = m.end()
            if m["esc"]:
                c = m["esc"]
                out.append(("text", f"<nowiki>{html(c)}</nowiki>" if c in "*#:;|[]{}~'=" else html(c)))
            elif m["code"]:
                c = m["code"]
                if len(c) > 2 and c[0] == c[-1] == " " and c.strip():
                    c = c[1:-1]
                out.append(("text", f"<code><nowiki>{html(c)}</nowiki></code>"))
            elif m["auto"]:
                out.append(("text", m["auto"]))
            elif m["text"] is not None:
                out.append(("text", self.link(m["text"], m["url"])))
            elif m["bold"]:
                out.append(("quote", f"'''{self.inline(m['bold'])}'''"))
            else:
                out.append(("quote", f"''{self.inline(m['italic'] or m['under'])}''"))
        out.append(("text", self.text(s[p:])))
        r = ""
        for kind, t in out:    # keep apostrophes away from the quote marks
            if t and r.endswith("'") and t.startswith("'"):
                r += "<nowiki/>"
            r += t
        return r

    # --- blocks -------------------------------------------------------------
    def cells(self, line):
        line = line.strip()
        line = line[1:] if line.startswith("|") else line
        parts, cur, i, tick = [], "", 0, False
        while i < len(line):
            c = line[i]
            if line[i:i + 2] == "\\|":
                cur, i = cur + ("|" if tick else "\\|"), i + 2
                continue
            if c == "`":
                tick = not tick
            if c == "|":
                parts, cur = parts + [cur.strip()], ""
            else:
                cur += c
            i += 1
        return parts + [cur.strip()] if cur.strip() else parts

    def table(self, rows):
        head, marks = self.cells(rows[0]), self.cells(rows[1])
        if len(head) != len(marks):
            raise Error(f"table heading and rule differ: {rows[0]}")
        align = ["center" if a[0] == a[-1] == ":" and len(a) > 1 else "right" if a[-1] == ":" else "" for a in marks]
        style = [f'style="text-align:{a}" | ' if a else "" for a in align]
        out = ['{| class="wikitable"', "|-"] + [f"! {s}{self.inline(c)}" for s, c in zip(style, head)]
        for row in rows[2:]:
            row = self.cells(row)
            if len(row) != len(head):
                raise Error(f"{len(row)} cells instead of {len(head)}: {row}")
            out += ["|-"] + [f"| {s}{self.inline(c)}".rstrip() for s, c in zip(style, row)]
        return out + ["|}"]

    def paragraph(self, s):
        t = self.inline(s)
        return f"<nowiki>{t[0]}</nowiki>{t[1:]}" if t[:1] in tuple("*#:;=") and t else t

    def convert(self):
        L, out, i = self.lines, [], 0
        if not L or L[0] != f"# {self.title}":
            raise Error(f"the first line must be '# {self.title}'")
        cats, i = [], 1
        while i < len(L):
            line = L[i]
            if not line.strip():
                i += 1
                continue
            m = CATEGORIES.fullmatch(line.strip())
            if m:
                cats += [c.strip() for c in m[1].split(",") if c.strip()]
                i += 1
                continue
            m = FENCE.match(line)
            if m:
                body, i = [], i + 1
                while i < len(L) and not L[i].strip().startswith(m[1]):
                    body, i = body + [L[i]], i + 1
                if i == len(L):
                    raise Error("code block without an end")
                out.append("<pre>\n" + html("\n".join(body)) + "\n</pre>")
                i += 1
                continue
            m = HEADING.match(line)
            if m:
                if len(m[1]) == 1:
                    raise Error(f"second title: {line}")
                out.append(f"{'=' * len(m[1])} {self.inline(m[2])} {'=' * len(m[1])}")
                i += 1
                continue
            if RULE.match(line):
                out.append("----")
                i += 1
                continue
            if "|" in line and i + 1 < len(L) and TABLE_LINE.match(L[i + 1]):
                j = i + 2
                while j < len(L) and "|" in L[j] and L[j].strip():
                    j += 1
                out.append("\n".join(self.table(L[i:j])))
                i = j
                continue
            if line.startswith(">"):
                body = []
                while i < len(L) and L[i].startswith(">"):
                    body, i = body + [L[i][1:].strip()], i + 1
                out.append("<blockquote>\n" + self.paragraph(" ".join(body)) + "\n</blockquote>")
                continue
            if LIST.match(line):
                items, stack = [], []
                while i < len(L) and L[i].strip():
                    m = LIST.match(L[i])
                    if m:
                        depth = len(m[1])
                        while stack and depth < stack[-1][0]:
                            stack.pop()
                        mark = "#" if m[2][0].isdigit() else "*"
                        if stack and depth == stack[-1][0]:
                            stack[-1] = (depth, mark)
                        else:
                            stack.append((depth, mark))
                        items.append(["".join(k for _, k in stack), m[3]])
                    elif L[i][0] == " ":
                        items[-1][1] += " " + L[i].strip()
                    else:
                        raise Error(f"text right after a list: {L[i]}")
                    i += 1
                out.append("\n".join(f"{k} {self.inline(t)}" for k, t in items))
                continue
            body = []
            while i < len(L) and L[i].strip() and not (body and (HEADING.match(L[i]) or LIST.match(L[i])
                                                                 or FENCE.match(L[i]) or L[i].startswith(">"))):
                if "|" in L[i] and i + 1 < len(L) and TABLE_LINE.match(L[i + 1]):
                    break
                body, i = body + [L[i].strip()], i + 1
            out.append(self.paragraph(" ".join(body)))
        out.append("\n".join(f"[[Category:{c}]]" for c in cats))
        return "\n\n".join(filter(None, out)) + "\n"


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--check", action="store_true", help="compare only")
    check = ap.parse_args().check
    want, errors = {}, []
    for p in sorted(SRC.glob("*.md")):
        try:
            want[p.stem.replace("-", "_") + ".mediawiki"] = Page(p).convert()
        except Error as e:
            errors.append(f"{p.relative_to(ROOT)}: {e}")
    index = INDEX.read_text(encoding="utf-8") if INDEX.is_file() else ""
    for name in want:
        for link in (f"github/{name[:-10].replace('_', '-')}.md", f"mediawiki/{name}"):
            if f"({link})" not in index:
                errors.append(f"wiki/README.md: no link to {link}")
    for link in re.findall(r"\(((?:github|mediawiki)/[^)#]+)\)", index):
        if Path(link).name not in want and not (ROOT / "wiki" / link).is_file():
            errors.append(f"wiki/README.md: {link} does not exist")
    old = {p.name: p.read_text(encoding="utf-8") for p in DST.glob("*.mediawiki")}
    stale = [n for n in sorted(want.keys() | old.keys()) if want.get(n) != old.get(n)]
    if check:
        errors += [f"wiki/mediawiki/{n}: out of date, run tools/md2mediawiki.py" for n in stale]
    elif not errors:
        DST.mkdir(parents=True, exist_ok=True)
        for n in stale:
            if n in want:
                (DST / n).write_text(want[n], encoding="utf-8", newline="\n")
            else:
                (DST / n).unlink()
    if errors:
        sys.exit("\n".join(errors))
    print(f"wiki: {len(want)} articles, {len(stale)} changed")


if __name__ == "__main__":
    main()
