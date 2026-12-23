// 《大规模凸优化：基于单调算子的算法与分析》样式与数学宏
// 原作者：Ernest K. Ryu & Wotao Yin；中文翻译：坟头草

// ---------- 颜色 ----------
#let c-thm = rgb("#1f4e79")
#let c-lem = rgb("#0f6b5c")
#let c-prop = rgb("#5a3e7a")
#let c-rem = rgb("#6b5b3e")
#let c-ex = rgb("#3e5f8a")
#let c-def = rgb("#7a3e3e")

// ---------- 常用数学符号简写 ----------
#let dom = math.upright("dom")
#let gra = math.upright("gra")
#let ran = math.upright("ran")
#let Fix = math.upright("Fix")
#let Zer = math.upright("Zer")
#let ri = math.upright("ri")
#let cl = math.upright("cl")
#let aff = math.upright("aff")
#let span = math.upright("span")
#let dist = math.upright("dist")
#let epi = math.upright("epi")
#let argmin = math.op("argmin", limits: true)
#let argmax = math.op("argmax", limits: true)
#let diag = math.op("diag")
#let Prox = math.op("Prox")
#let prox = math.op("prox")
#let Crit = math.op("Crit")
#let sol = math.upright("Sol")
#let rec = math.upright("rec")
#let conv = math.op("conv")
#let cone = math.op("cone")
#let Id = math.upright("Id")
#let sgn = math.op("sgn")
#let st = math.upright("s.t.")

// ---------- 定理类环境 ----------
#let _env(kind, num, title, color, body) = block(
  width: 100%,
  above: 9pt,
  below: 9pt,
  inset: (left: 9pt, right: 6pt, y: 5pt),
  stroke: (left: 1.4pt + color),
  breakable: true,
  {
    text(weight: "bold", fill: color)[#kind #num#(if title != none [（#title）])]
    [。#h(0.35em)]
    body
  },
)

#let _thm = counter("thm")
#let _lem = counter("lem")
#let _prop = counter("prop")
#let _ex = counter("example")

#let theorem(title: none, body) = {
  _thm.step()
  context {
    let n = _thm.get().first()
    _env("定理", str(n), title, c-thm, body)
  }
}

#let lemma(title: none, body) = {
  _lem.step()
  context {
    let n = _lem.get().first()
    _env("引理", str(n), title, c-lem, body)
  }
}

#let proposition(title: none, body) = {
  _prop.step()
  context {
    let n = _prop.get().first()
    _env("命题", str(n), title, c-prop, body)
  }
}

#let example(body) = {
  _ex.step()
  context {
    let n = _ex.get().first()
    let ch = counter(heading).get().first()
    _env("例", str(ch) + "." + str(n), none, c-ex, body)
  }
}

// 注记（无编号）
#let remark(body) = block(
  width: 100%,
  above: 6pt,
  below: 8pt,
  inset: (left: 9pt, right: 6pt, y: 4pt),
  stroke: (left: 1.2pt + c-rem),
  breakable: true,
)[
  #text(weight: "bold", fill: c-rem)[注记。]#h(0.35em)#body
]

// 证明
#let proof(body) = block(
  above: 5pt,
  below: 9pt,
  inset: (left: 9pt, right: 0pt),
  breakable: true,
)[
  #text(weight: "bold")[证明。]#h(0.35em)#body#h(0.5em)#box[∎]
]

// 习题条目（编号如 2.1，由调用处给出）
#let exer(num, body) = block(
  width: 100%,
  above: 6pt,
  below: 6pt,
  inset: (left: 2.2em),
  breakable: true,
  {
    place(top + left, dx: -2.2em, text(weight: "bold")[#num])
    body
  },
)

// 图环境（编号由调用处给出，如 "2.1"）
#let fig(num, caption, body) = block(
  width: 100%,
  above: 12pt,
  below: 12pt,
  breakable: false,
  {
    align(center, body)
    v(0.35em)
    align(center, text(size: 9pt)[图 #num　#caption])
  },
)

// 算法框
#let algo(title, body) = block(
  width: 100%,
  above: 10pt,
  below: 10pt,
  inset: 9pt,
  stroke: 0.7pt + luma(165),
  radius: 3pt,
  breakable: false,
)[
  #align(center, text(weight: "bold")[#title])
  #v(3pt)
  #body
]

// 居中“无编号”标题（用于文献注记、习题等）
#let unnumhead(body) = block(
  above: 1.2em,
  below: 0.7em,
  sticky: true,
  text(size: 13.5pt, weight: "bold", body),
)

// 参考文献条目（悬挂缩进）
#let refitem(key, body) = block(
  width: 100%,
  above: 2.5pt,
  below: 2.5pt,
  inset: (left: 2.4em, right: 0pt),
  breakable: true,
  {
    place(top + left, dx: -2.4em, text(size: 8.4pt)[#key])
    text(size: 8.8pt, body)
  },
)

// 数学里的常用短语（避免与内置冲突时使用）
#let R = math.upright("R")

// 不带编号的二级标题（前言中的小节）
#let subhead(body) = block(above: 1.15em, below: 0.65em, text(size: 13.5pt, weight: "bold", body))

// 带手动子编号的公式（用于 a/b/c 形式，配合 counter(math.equation).step() 使用）
#let subeq(tag, body) = grid(
  columns: (1fr, auto),
  align(center, body),
  align(right + horizon, pad(left: 6pt, text(size: 9.5pt)[#tag])),
)
