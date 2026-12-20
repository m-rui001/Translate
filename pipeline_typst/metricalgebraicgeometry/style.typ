// 《度量代数几何》中文版样式与数学宏
// 原作者：Paul Breiding, Kathlén Kohn, Bernd Sturmfels
// 中文翻译：坟头草

// ---------- 颜色 ----------
#let c-thm = rgb("#1f4e79")
#let c-lem = rgb("#0f6b5c")
#let c-prop = rgb("#5a3e7a")
#let c-cor = rgb("#5a3e7a")
#let c-def = rgb("#7a3e3e")
#let c-ex = rgb("#3e5f8a")
#let c-rem = rgb("#6b5b3e")

// ---------- 常用数学符号 ----------
#let R = math.upright("R")
#let C = math.upright("C")
#let P = math.upright("P")
#let N = math.upright("N")
#let Z = math.upright("Z")
#let Q = math.upright("Q")
#let deg = math.upright("deg")
#let rank = math.upright("rank")
#let dist = math.upright("dist")
#let ED = math.upright("ED")
#let EDdeg = math.op("EDdeg", limits: false)
#let span = math.op("span")
#let aff = math.op("aff")
#let conv = math.op("conv")
#let int = math.upright("int")
#let relint = math.upright("relint")
#let cl = math.op("cl")
#let edge = math.upright("∂")
#let Var = math.op("Var")
#let Codeg = math.op("Codeg")
#let Vol = math.op("Vol")
#let Off = math.op("Off")
#let Vor = math.op("Vor")
#let Crit = math.op("Crit")
#let argmin = math.op("argmin", limits: true)
#let argmax = math.op("argmax", limits: true)
#let diag = math.op("diag")
#let tr = math.op("tr")
#let sgn = math.op("sgn")
#let id = math.op("id")
#let pr = math.op("pr")
#let self = math.op("id")

// ---------- 标题与段落 ----------
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  set page(paper: "a4", margin: (x: 2.15cm, top: 2.35cm, bottom: 2.15cm),
           numbering: "1")
  set heading(numbering: "1.1", outlined: true, bookmarked: true)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.3em)

  // 一级标题：单行纯文本，目录条目保持单行
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.1em, below: 1.35em, {
      if it.numbering != none {
        align(center, text(size: 10pt, fill: luma(105), tracking: 0.18em)[
          第 #counter(heading).display("1") 章
        ])
        v(0.28em)
      }
      align(center, text(size: 18.5pt, weight: "bold", it.body))
    })
  }
  show heading.where(level: 2): it => block(above: 1.05em, below: 0.6em,
    text(size: 13pt, weight: "bold")[
      #if it.numbering != none { counter(heading).display() }　#it.body
    ])
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.45em,
    text(size: 11.3pt, weight: "bold")[
      #if it.numbering != none { counter(heading).display() }　#it.body
    ])

  // 图表与公式中的首行缩进归零

  // 过宽公式自动缩放
  // 块级公式使用 Typst 默认排版

  show link: set text(fill: rgb("#1f4e79"))
  body
}

// ---------- 正文块级公式 ----------
#let eqn(num, body) = math.equation(block: true,
  numbering: _ => "(" + num + ")", body)
#let dmath(body) = math.equation(block: true, numbering: none, body)

// ---------- 定理环境 ----------
#let _env(kind, num, title, color, body) = block(
  width: 100%, above: 8pt, below: 8pt,
  inset: (left: 8pt, right: 4pt, y: 4pt),
  stroke: (left: 1.3pt + color),
  breakable: true,
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
    [#text(weight: "bold", fill: color)[#kind #num#if title != none [（#title）]]
    #if title == none [#h(0.25em)]#h(0.35em)#body]
  },
)

#let thm(num, title: none, body) = _env("定理", num, title, c-thm, body)
#let lem(num, title: none, body) = _env("引理", num, title, c-lem, body)
#let prop(num, title: none, body) = _env("命题", num, title, c-prop, body)
#let cor(num, title: none, body) = _env("推论", num, title, c-cor, body)
#let defn(num, title: none, body) = _env("定义", num, title, c-def, body)
#let ex(num, title: none, body) = _env("例", num, title, c-ex, body)
#let conj(num, title: none, body) = _env("猜想", num, title, c-thm, body)
#let claim(num, title: none, body) = _env("断言", num, title, c-thm, body)

#let rem(num, body) = block(
  width: 100%, above: 6pt, below: 7pt,
  inset: (left: 8pt, right: 4pt, y: 3pt),
  stroke: (left: 1.1pt + c-rem),
  breakable: true,
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
    [#text(weight: "bold", fill: c-rem)[注记 #num]
    #h(0.35em)#body]
  },
)

#let proof(body) = block(
  above: 4pt, below: 8pt, inset: (left: 8pt, right: 0pt), breakable: true,
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
    [#text(weight: "bold")[证明。]#h(0.35em)#body#h(0.45em)#box[∎]]
  },
)

#let proofof(body) = block(
  above: 4pt, below: 8pt, inset: (left: 8pt, right: 0pt), breakable: true,
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
    [#h(0.35em)#body#h(0.45em)#box[∎]]
  },
)

// ---------- 图与表 ----------
#let fig(num, caption, body) = block(
  width: 100%, above: 11pt, below: 11pt, breakable: false, {
    align(center, body)
    v(0.38em)
    block(width: 88%, breakable: false, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      text(size: 9.2pt)[#text(weight: "bold")[图 #num]　#caption]
    })
  },
)

#let tab(num, caption, body) = block(
  width: 100%, above: 11pt, below: 11pt, breakable: false, {
    block(width: 88%, breakable: false, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      text(size: 9.2pt)[#text(weight: "bold")[表 #num]　#caption]
    })
    v(0.4em)
    align(center, body)
  },
)

// ---------- 列表辅助 ----------
#let numlist(items) = grid(
  columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.38em,
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => (
    text[#(i + 1).], block(par(first-line-indent: 0pt, it))
  )).flatten()
)

#let bullist(items) = grid(
  columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.38em,
  align: (left + top, left + top),
  ..items.map(it => (text[•], block(par(first-line-indent: 0pt, it)))).flatten()
)

#let refitem(num, body) = grid(
  columns: (auto, 1fr), column-gutter: 0.45em,
  align: (left + top, left + top),
  text(size: 9.35pt)[[#num]],
  block({
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    text(size: 9.35pt, font: ("Times New Roman", "Noto Serif SC"), body)
  }),
)

#let unnumhead(body) = block(
  above: 1.3em, below: 0.7em, sticky: true,
  {
    set par(first-line-indent: 0pt)
    text(size: 13.5pt, weight: "bold", body)
  },
)

// ---------- 补充数学算子 ----------
#let codim = math.op("codim")
#let ker = math.op("ker")
#let dim = math.op("dim")
#let ord = math.op("ord")
#let denom = math.op("denom")
#let wfs = math.op("wfs")
#let Med = math.op("Med")
#let Bis = math.op("Bis")
#let Tube = math.op("Tube")
#let OC = math.op("OC")
#let Ann = math.op("Ann")
#let Sol = math.op("Sol")
#let Reg = math.op("Reg")
#let Gr = math.op("Gr")
#let Prob = math.op("Prob")
#let RelError = math.op("RelError")
#let LT = math.op("LT")
#let degree = math.op("degree")
#let disc = math.op("disc")
#let Gen = math.op("Gen")
#let TV = math.op("TV")
#let minimize = math.upright("minimize")
#let maximize = math.upright("maximize")
#let subject = math.upright("subject")
#let to = math.upright("to")
#let where = math.upright("where")
#let adj = math.op("adj")
