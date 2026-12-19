"""Insert/normalize tables in assembled chapter files."""
import os, re

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
OUT = os.path.join(ROOT, "pipeline_typst", "zkproofs")

def rd(ch):
    return open(os.path.join(OUT, f"ch{ch:02d}.typ"), encoding="utf-8").read()
def wr(ch, s):
    open(os.path.join(OUT, f"ch{ch:02d}.typ"), "w", encoding="utf-8").write(s)

def table(headers, rows, widths=None, header=True):
    cols = len(headers)
    w = f"columns: {widths},\n  " if widths else f"columns: {cols},\n  "
    h = "table.header(" + ", ".join(f"[*{x}*]" for x in headers) + "),\n  " if header else ""
    body = ",\n  ".join("[" + "], [".join(r) + "]" for r in rows)
    return f"#table(\n  {w}align: center + horizon,\n  stroke: 0.45pt + rgb(\"#999999\"),\n  inset: 5pt,\n  {h}{body}\n)"

def insert_before_caption(text, label, tbl):
    pat = re.compile(r"(?m)^(表\s*" + re.escape(label) + r"：[^\n]*)$")
    m = pat.search(text)
    if not m:
        print("CAPTION NOT FOUND", label)
        return text
    cap = m.group(1)
    prefix = text[max(0, m.start() - 1400):m.start()]
    if "#table(" in prefix:
        return text
    return text[:m.start()] + tbl + "\n\n#ztabcap[" + cap + "]" + text[m.end():]

# ── chapter 4 ──────────────────────────────────────────────
s = rd(4)
# table 4.1: replace existing table (columns:5 -> 4)
t41 = table(["通信", "轮数", "V 时间", "P 时间"], [
    [r'$O(sum_(i=1)^v upright("deg")_i (g))$ 个域元素', "$v$",
     r'$O(v + sum_(i=1)^v upright("deg")_i (g)) + T$',
     r'$O(sum_(i=1)^v upright("deg")_i (g) dot 2^(v-i) dot T) = O(2^v dot T)$（若对所有 $i$ 有 $upright("deg")_i (g) = O(1)$）']
], widths="(1.1fr, 0.5fr, 1.3fr, 1.9fr)")
s = re.sub(r"#table\(\n  columns: 5,.*?\n\)\n", t41 + "\n", s, count=1, flags=re.S)

t42 = table(["通信", "轮数", "V 时间", "P 时间"], [
    ["$O(S)$ 个域元素", "$n$", "$O(S)$", "$O(S^2 dot 2^n)$"]
])
s = insert_before_caption(s, "4.2", t42)
t43 = table(["通信", "轮数", "V 时间", "P 时间"], [
    ["$O(log n)$ 个域元素", "$log n$", "$O(n^2)$", "$T + O(n^2)$"]
])
s = insert_before_caption(s, "4.3", t43)
t44 = table(["通信", "轮数", "V 时间", "P 时间", "可靠性误差"], [
    [r'$d dot upright("polylog")(S)$ 个域元素', r'$d dot upright("polylog")(S)$',
     r'$O(n + d dot upright("polylog")(S))$', r'$upright("poly")(S)$', r'$O(d log(S) / |bb(F)|)$']
], widths="(1.4fr, 1.2fr, 1.7fr, 1.1fr, 1.2fr)")
s = insert_before_caption(s, "4.4", t44)
t45 = table(["通信", "轮数", "V 时间", "P 时间"], [
    [r'$O(d dot log(B dot S))$ 个域元素', r'$O(d dot log(B dot S))$',
     r'在线时间：$O(B dot n + d dot log(B dot S))$；预处理时间：$O(S)$', r'$O(B dot S + S dot log(S))$']
], widths="(1.2fr, 1.1fr, 2.0fr, 1.4fr)")
s = insert_before_caption(s, "4.5", t45)
wr(4, s)

# ── chapter 16 table 16.1 ─────────────────────────────────
s = rd(16)
t161 = table(["方案", "承诺大小", "求值证明大小", "V 时间", "承诺时间", "P 时间"], [
    ["FRI（10.4.4 与 10.4.2 节）", "一个哈希值", r"$O(log^2 N dot lambda)$ 个哈希值", r"$O(log^2 N dot lambda)$ 次哈希求值", r"$O(N log N)$ 次域运算", r"$O(N log N)$ 次域运算"],
    ["Ligero-commit（10.5 节）", "一个哈希值", r"$O(sqrt(N) dot lambda)$ 个域元素", r"$O(sqrt(N) dot lambda)$ 次域运算", r"$O(N log N)$ 次域运算", r"$O(N)$ 次域运算"],
    ["Hyrax-commit（14.3 节）", r"$O(sqrt(N))$ 个群元素", r"$O(sqrt(N))$ 个群元素", r"规模为 $sqrt(N)$ 的多重幂运算", r"$sqrt(N)$ 次规模为 $sqrt(N)$ 的多重幂运算", r"$O(N)$ 次域运算"],
    ["Bulletproofs（14.4 节）", "一个群元素", r"$O(log N)$ 个群元素", r"规模为 $O(N)$ 的多重幂运算", r"规模为 $O(N)$ 的多重幂运算", r"$O(N)$ 次群幂运算"],
    ["Hyrax-commit + Bulletproofs（14.4.2 节）", r"$O(sqrt(N))$ 个群元素", r"$O(log N)$ 个群元素", r"规模为 $sqrt(N)$ 的多重幂运算", r"$sqrt(N)$ 次规模为 $sqrt(N)$ 的多重幂运算", r"$O(N)$ 次域运算"],
    ["Dory（15.4 节）", "一个群元素", r"$O(log N)$ 个群元素", r"规模为 $O(log N)$ 的多重幂运算", r"$sqrt(N)$ 次规模为 $sqrt(N)$ 的多重幂运算", r"$O(N)$ 次域运算"],
], widths="(1.25fr, 0.95fr, 1.25fr, 1.35fr, 1.35fr, 1.15fr)")
# replace placeholder + caption, and drop raw table following
m = re.search(r"#table-placeholder\[表 16\.1\]\n\n(表 16\.1：.*?)\n\n```text\n.*?\n```\n", s, re.S)
if m:
    s = s[:m.start()] + t161 + "\n\n#ztabcap[" + m.group(1) + "]\n" + s[m.end():]
else:
    print("16.1 pattern not found")
wr(16, s)

# ── chapter 17 tables 17.1, 17.2 ───────────────────────────
s = rd(17)
def repl_placeholder(s, label, tbl):
    m = re.search(r"#table-placeholder\[表 " + re.escape(label) + r"\]\n\n(表 " + re.escape(label) + r"：[^\n]*)", s)
    if not m:
        print("NOT FOUND", label)
        return s
    return s[:m.start()] + tbl + "\n\n#ztabcap[" + m.group(1) + "]" + s[m.end():]
t171 = table(["V → P 通信", "P → V 通信", "V 时间", "P 时间"], [
    [r"$O(S^2)$ 个域元素", r"$O(1)$ 个域元素", r"$O(S^2)$", r"$O(S^2)$"]
])
s = repl_placeholder(s, "17.1", t171)
t172 = table(["V → P 通信", "P → V 通信", "V 时间", "P 时间"], [
    [r"$O(S)$ 个域元素", r"$O(1)$ 个域元素", r"$tilde(O)(S)$", r"$tilde(O)(S)$"]
])
s = repl_placeholder(s, "17.2", t172)
wr(17, s)
print("tables fixed")
