// 《代数几何初阶》中文版样式与数学宏
// 原著：Emily Clader, Dustin Ross, Beginning in Algebraic Geometry (Springer UTM, 2025)
// 中文翻译：坟头草

// ---------- 颜色 ----------
#let c-thm = rgb("#1f4e79")
#let c-lem = rgb("#0f6b5c")
#let c-prop = rgb("#5a3e7a")
#let c-cor = rgb("#5a3e7a")
#let c-def = rgb("#7a3e3e")
#let c-ex = rgb("#3e5f8a")
#let c-rem = rgb("#6b5b3e")

// ---------- 常用数学算子 ----------
#let dim = math.op("dim")
#let codim = math.op("codim")
#let rank = math.op("rank")
#let ker = math.op("ker")
#let im = math.op("im")
#let span = math.op("span")
#let deg = math.op("deg")
#let id = math.op("id")
#let Frac = math.op("Frac")
#let Bl = math.op("Bl")
#let char = math.op("char")
#let ann = math.op("Ann")
#let Supp = math.op("Supp")
#let mult = math.op("mult")
#let ord = math.op("ord")
#let lcm = math.op("lcm")
#let rad = math.op("rad")
#let Aut = math.op("Aut")
#let Hom = math.op("Hom")
#let Mat = math.op("Mat")
#let diag = math.op("diag")
#let cl = math.op("cl")
#let rk = math.op("rk")
#let trdeg = math.op("trdeg")
#let maxSpec = math.op("maxSpec")
#let Spec = math.op("Spec")

// ---------- 标题与段落 ----------
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  set page(paper: "a4", margin: (x: 2.15cm, top: 2.35cm, bottom: 2.15cm),
           numbering: "1")
  set heading(outlined: true, bookmarked: true)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.35em)

  // 一级标题：单行纯文本，章/部分/后记/参考文献
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.9em, below: 1.25em, sticky: true,
      align(center, text(size: 17.5pt, weight: "bold", it.body)))
  }
  // 二级标题：节
  show heading.where(level: 2): it => block(above: 1.0em, below: 0.58em, sticky: true,
    text(size: 12.8pt, weight: "bold", fill: rgb("#1f3a5f"), it.body))
  // 三级标题
  show heading.where(level: 3): it => block(above: 0.85em, below: 0.42em, sticky: true,
    text(size: 11.1pt, weight: "bold", it.body))

  show link: set text(fill: rgb("#1f4e79"))
  body
}

// ---------- 正文块级公式 ----------
#let eqn(num, body) = math.equation(block: true,
  numbering: _ => "(" + num + ")", body)
#let dmath(body) = math.equation(block: true, numbering: none, body)

// ---------- 定理环境 ----------
#let _env(kind, num, title, color, body) = {
  let title = if title != none and type(title) == str { eval(title, mode: "markup") } else { title }
  block(
  width: 100%, above: 7pt, below: 7pt,
  inset: (left: 8pt, right: 4pt, y: 4pt),
  stroke: (left: 1.4pt + color),
  breakable: true,
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
    [#text(weight: "bold", fill: color)[#kind #num#if title != none [　#title]]
    #if title == none [#h(0.25em)]#h(0.35em)#body]
  },
)
}

#let thm(num, title: none, body) = _env("定理", num, title, c-thm, body)
#let lem(num, title: none, body) = _env("引理", num, title, c-lem, body)
#let prop(num, title: none, body) = _env("命题", num, title, c-prop, body)
#let propdef(num, title: none, body) = _env("命题/定义", num, title, c-prop, body)
#let lemdef(num, title: none, body) = _env("引理/定义", num, title, c-lem, body)
#let cor(num, title: none, body) = _env("推论", num, title, c-cor, body)
#let defn(num, title: none, body) = _env("定义", num, title, c-def, body)
#let ex(num, title: none, body) = _env("例", num, title, c-ex, body)
#let rem(num, title: none, body) = _env("注", num, title, c-rem, body)
#let keyidea(num, title: none, body) = _env("核心思想", num, title, c-rem, body)
#let notation(num, title: none, body) = _env("记号", num, title, c-rem, body)
#let termchange(title, body) = _env("术语变更", "", title, c-rem, body)

#let proof(body) = block(
  above: 4pt, below: 8pt, inset: (left: 8pt, right: 0pt), breakable: true,
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
    [#text(weight: "bold")[证明。]#h(0.35em)#body#h(0.45em)#box[∎]]
  },
)

#let proofof(prefix, body) = block(
  above: 4pt, below: 8pt, inset: (left: 8pt, right: 0pt), breakable: true,
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
    [#text(weight: "bold")[#prefix。]#h(0.35em)#body#h(0.45em)#box[∎]]
  },
)

// ---------- 边注 ----------
#let sidenote(body) = block(
  width: 94%, above: 5pt, below: 6pt, breakable: false,
  inset: (x: 8pt, y: 5pt), fill: luma(245), stroke: (left: 1.2pt + luma(180)),
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
    set text(size: 9.0pt)
    body
  },
)

// ---------- 图与表 ----------
#let fig(num, caption, body) = block(
  width: 100%, above: 10pt, below: 10pt, breakable: false, {
    align(center, body)
    v(0.42em)
    block(width: 88%, breakable: false, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      text(size: 9.2pt)[#text(weight: "bold")[图 #num]　#caption]
    })
  },
)

#let figrow(imgs, gap: 1.2em) = grid(
  columns: (1fr,) * imgs.len(), column-gutter: gap, align: center + horizon, ..imgs
)

#let tab(num, caption, body) = block(
  width: 100%, above: 10pt, below: 10pt, breakable: false, {
    block(width: 88%, breakable: false, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      text(size: 9.2pt)[#text(weight: "bold")[表 #num]　#caption]
    })
    v(0.4em)
    align(center, body)
  },
)

// ---------- 列表与习题 ----------
#let _to-arr(items) = if type(items) == array { items } else { items.children }

#let numlist(items) = {
  let arr = _to-arr(items)
  grid(
    columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.36em,
    align: (left + top, left + top),
    ..arr.enumerate().map(((i, it)) => (
      text[#(i + 1).], block(par(first-line-indent: 0pt, it))
    )).flatten()
  )
}

#let bullist(items) = {
  let arr = _to-arr(items)
  grid(
    columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.36em,
    align: (left + top, left + top),
    ..arr.map(it => (text[•], block(par(first-line-indent: 0pt, it)))).flatten()
  )
}

#let exer(num, body) = block(
  above: 4pt, below: 4pt, breakable: true,
  grid(columns: (auto, 1fr), column-gutter: 0.55em,
    align: (left + top, left + top),
    text(size: 9.5pt, weight: "bold")[#num],
    block({
      set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
      body
    })),
)

#let unnumhead(body) = block(
  above: 1.15em, below: 0.6em, sticky: true,
  {
    set par(first-line-indent: 0pt)
    text(size: 12.6pt, weight: "bold", fill: rgb("#1f3a5f"), body)
  },
)

// ---------- 结构页 ----------
#let partpage(title) = {
  pagebreak(weak: false)
  // 局部覆盖一级标题样式，避免章标题的自动分页把部分标题推到下一页
  show heading.where(level: 1): it => block(
    width: 100%, above: 0pt, below: 0pt,
    align(center, text(size: 17.5pt, weight: "bold", it.body)),
  )
  v(7.2cm)
  align(center, text(size: 9.5pt, fill: luma(110), tracking: 0.2em)[PART])
  v(0.55cm)
  align(center, heading(level: 1, numbering: none, outlined: true, bookmarked: true, title))
  v(1fr)
}

#let chapter(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
#let section(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let subsection(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)

// ---------- 补充数学宏 ----------
#let quotient(a, b) = $a slash b$
#let ideal(body) = $⟨#body⟩$
#let abs(x) = $|#x|$
#let norm(x) = $‖#x‖$
