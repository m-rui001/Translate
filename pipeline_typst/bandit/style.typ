// 《多臂赌博机算法》（Bandit Algorithms）中文译本样式与数学宏
// 原作者：Tor Lattimore & Csaba Szepesvári（Cambridge University Press, 2020）
// 中文翻译：坟头草

// ---------- 颜色 ----------
#let accent = rgb("#1f4e79")
#let accent-soft = rgb("#e8eef5")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let c-thm = rgb("#1f4e79")
#let c-lem = rgb("#0f6b5c")
#let c-prop = rgb("#5a3e7a")
#let c-def = rgb("#7a3e3e")
#let c-ex = rgb("#3e5f8a")
#let c-rem = rgb("#6b5b3e")

// ---------- 数学符号与算符 ----------
#let argmax = math.op("argmax", limits: true)
#let norm(x, ..rest) = math.norm(x)
#let argmin = math.op("argmin", limits: true)
#let esssup = math.op("ess sup", limits: true)
#let sign = math.op("sign")
#let dist = math.upright("dist")
#let KL = math.upright("KL")
#let supp = math.upright("supp")
#let dom = math.upright("dom")
#let ker = math.upright("ker")
#let im = math.upright("im")
#let span = math.upright("span")
#let rank = math.upright("rank")
#let trace = math.upright("trace")
#let Pr = math.upright("Pr")
#let erf = math.upright("erf")
#let var = math.upright("Var")
#let cov = math.upright("Cov")
#let ind = math.upright("1")  // 示性函数 1{A}
#let d = math.upright("d")

// 常用黑体符号
#let R = math.RR
#let N = math.NN
#let E = math.EE
#let P = math.PP
#let F = math.cal("F")
#let B = math.cal("B")
#let Acal = math.cal("A")
#let Dcal = math.cal("D")

// ---------- 章与节 ----------
#let chapter(num, title) = {
  pagebreak(weak: true)
  counter(heading).update(num - 1)
  heading(level: 1, outlined: true, bookmarked: true)[#title]
}

#let partpage(roman, title, body) = {
  pagebreak(weak: true)
  counter(heading).update(0)
  page(numbering: none, header: none)[
    #block(height: 38%, above: 4.2cm, {
      align(center, text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 12pt, fill: luma(110), tracking: 0.18em)[第 #roman 部分])
      v(0.7em)
      align(center, text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 23pt, weight: "bold", fill: accent)[#title])
      v(1.2em)
      align(center, line(length: 35%, stroke: 0.6pt + rule-gray))
    })
    #if body != [] {
      block(width: 82%, inset: (x: 6mm), {
        set par(first-line-indent: 0pt, leading: 0.8em)
        set text(size: 10pt, fill: luma(50))
        body
      })
    }
  ]
  pagebreak(weak: true)
}

// ---------- 定理类环境（显式编号，与原书一致） ----------
#let _env(kind, num, title, color, body) = block(
  width: 100%,
  above: 8pt,
  below: 8pt,
  inset: (left: 9pt, right: 4pt, y: 4pt),
  stroke: (left: 1.4pt + color),
  breakable: true,
  {
    set par(first-line-indent: 0pt, leading: 0.75em, spacing: 0.7em)
    text(weight: "bold", fill: color)[#kind #num]
    if title != none [（#title）]
    [。#h(0.35em)]
    body
  },
)

#let _split-title-body(rest) = {
  let t = rest.named().at("title", default: none)
  let ps = rest.pos()
  let title = if t != none { t } else if ps.len() >= 2 { ps.at(0) } else { none }
  let body = if ps.len() >= 1 { ps.last() } else { [] }
  (title, body)
}
#let thm(num, ..rest) = { let (t, b) = _split-title-body(rest); _env("定理", num, t, c-thm, b) }
#let lem(num, ..rest) = { let (t, b) = _split-title-body(rest); _env("引理", num, t, c-lem, b) }
#let prop(num, ..rest) = { let (t, b) = _split-title-body(rest); _env("命题", num, t, c-prop, b) }
#let cor(num, ..rest) = { let (t, b) = _split-title-body(rest); _env("推论", num, t, c-prop, b) }
#let defn(num, ..rest) = { let (t, b) = _split-title-body(rest); _env("定义", num, t, c-def, b) }
#let exmp(num, ..rest) = { let (t, b) = _split-title-body(rest); _env("例", num, t, c-ex, b) }

// 注记 / 警告 / 重要 / 实验（边注样式）
#let remark(body) = block(
  width: 100%,
  above: 6pt,
  below: 7pt,
  inset: (left: 10pt, right: 4pt, y: 3pt),
  stroke: (left: 1.2pt + c-rem),
  breakable: true,
  {
    set par(first-line-indent: 0pt, leading: 0.75em)
    text(size: 9.6pt, body)
  },
)

// 证明
#let proof(body) = block(
  above: 4pt,
  below: 8pt,
  inset: (left: 8pt, right: 0pt),
  breakable: true,
  {
    set par(first-line-indent: 0pt, leading: 0.75em)
    [#text(weight: "bold")[证明。]#h(0.35em)#body#h(0.5em)#box[∎]]
  },
)

// 带编号的公式
#let eqn(num, body) = block(
  width: 100%,
  above: 6pt,
  below: 6pt,
  breakable: false,
  grid(
    columns: (1fr, auto),
    align(center, text(size: 10.3pt, body)),
    align(right + horizon, pad(left: 8pt, text(size: 9pt, fill: ink-soft, num))),
  ),
)

// 不带编号的居中公式
#let ceq(body) = block(above: 6pt, below: 6pt, align(center, text(size: 10.3pt, body)))

// 图环境（编号如 "2.1"）
#let fig(num, ..rest) = {
  let ps = rest.pos()
  let cap = rest.named().at("caption", default: none)
  let caption = if ps.len() >= 2 { ps.at(0) } else if cap != none { cap } else { [] }
  let body = if ps.len() >= 1 { ps.last() } else { [] }
  block(
    width: 100%, above: 11pt, below: 11pt, breakable: false,
    {
      align(center, body)
      v(0.35em)
      align(center, text(size: 9pt)[图 #num　#caption])
    },
  )
}

// 表环境
#let tab(num, ..rest) = {
  let ps = rest.pos()
  let cap = rest.named().at("caption", default: none)
  let caption = if ps.len() >= 2 { ps.at(0) } else if cap != none { cap } else { [] }
  let body = if ps.len() >= 1 { ps.last() } else { [] }
  block(
    width: 100%, above: 10pt, below: 10pt, breakable: false,
    {
      align(center, text(size: 9pt)[表 #num　#caption])
      v(0.4em)
      align(center, body)
    },
  )
}

// 算法框（num 为原书全局算法编号，如 "3"）
#let algo(num, ..rest) = {
  let ps = rest.pos()
  let cap = rest.named().at("caption", default: none)
  let caption = if ps.len() >= 2 { ps.at(0) } else if cap != none { cap } else { [] }
  let body = if ps.len() >= 1 { ps.last() } else { [] }
  block(
    width: 100%, above: 10pt, below: 10pt, inset: 8pt, stroke: 0.7pt + luma(150),
    radius: 2pt, breakable: true,
    {
      set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.45em)
      set text(size: 9.4pt)
      block(above: 0pt, below: 5pt, {
        set text(size: 9.2pt)
        grid(columns: (1fr, auto), align(left)[算法 #num], align(right)[#caption])
      })
      line(length: 100%, stroke: 0.4pt + luma(160))
      v(2pt)
      body
    },
  )
}

// 算法伪代码行：algo-line("1:", [内容]) 或自定义列表
#let algoline(no, body) = grid(columns: (1.8em, 1fr), align(right, text(fill: luma(110))[#no]), body)

#let algolines(rows) = {
  set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.4em)
  for (n, body) in rows {
    grid(columns: (1.8em, 1fr), align(right, text(fill: luma(110))[#n]), body)
  }
}

// 习题条目
#let exer(num, ..rest) = {
  let (t, body) = _split-title-body(rest)
  block(
    width: 100%,
    above: 5pt,
    below: 5pt,
    inset: (left: 2.5em),
    breakable: true,
    {
      set par(first-line-indent: 0pt, leading: 0.75em, spacing: 0.65em)
      place(top + left, dx: -2.5em, text(weight: "bold")[#num])
      if t != none {
        text(weight: "bold")[#t]
        [。]
      }
      body
    },
  )
}

// 注记条目（章节末尾 Notes 的编号条目）
#let noteitem(num, ..rest) = {
  let (t, body) = _split-title-body(rest)
  block(
    width: 100%,
    above: 4pt,
    below: 4pt,
    inset: (left: 1.9em),
    breakable: true,
    {
      set par(first-line-indent: 0pt, leading: 0.75em, spacing: 0.65em)
      set text(size: 9.6pt)
      place(top + left, dx: -1.9em, text(weight: "bold", size: 9.2pt)[#num])
      if t != none [#t。]
      body
    },
  )
}

// 术语首次出现（夹注英文）
#let en(body) = text(fill: ink-soft, size: 0.92em, body)

// 无编号小标题
#let subhead(body) = block(above: 10pt, below: 8pt, {
  set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold", fill: accent, size: 11pt)
  body
})

// 引用块
#let quoteblock(body) = block(
  width: 92%,
  inset: (left: 12pt, right: 6pt, y: 2pt),
  above: 5pt,
  below: 8pt,
  stroke: (left: 1pt + rule-gray),
  {
    set par(first-line-indent: 0pt, leading: 0.75em)
    set text(size: 9.6pt, fill: luma(55))
    body
  },
)

// ---------- 插图分发：按图号取图（CeTZ 重绘或原图裁切） ----------
#import "figures.typ": *
#let _fig-ph-map = (
  "1.1": ("img", "figures/fig-1-1.svg", 0.50),
  "1.2": ("img", "figures/fig-1-2.svg", 0.36),
  "10.1": ("img", "figures/fig-10-1.svg", 0.67),
  "11.1": ("img", "figures/fig-11-1.svg", 0.36),
  "11.3": ("img", "figures/fig-11-3.svg", 0.69),
  "11.4": ("img", "figures/fig-11-4.svg", 0.70),
  "11.5": ("img", "figures/fig-11-5.svg", 0.59),
  "12.1": ("img", "figures/fig-12-1.svg", 0.55),
  "12.2": ("img", "figures/fig-12-2.svg", 0.65),
  "14.1": ("img", "figures/fig-14-1.svg", 0.36),
  "14.2": ("img", "figures/fig-14-2.svg", 0.70),
  "15.1": ("img", "figures/fig-15-1.svg", 0.74),
  "16.1": ("img", "figures/fig-16-1.svg", 0.44),
  "18.2": ("img", "figures/fig-18-2.svg", 0.68),
  "19.1": ("img", "figures/fig-19-1.svg", 0.72),
  "2.1": ("img", "figures/fig-2-1.svg", 0.60),
  "2.2": ("img", "figures/fig-2-2.svg", 0.49),
  "20.1": ("img", "figures/fig-20-1.svg", 0.79),
  "21.1": ("img", "figures/fig-21-1.svg", 0.37),
  "26.1": ("img", "figures/fig-26-1-fixed.svg", 0.65),
  "26.2": ("img", "figures/fig-26-2-fixed.svg", 0.36),
  "26.3": ("img", "figures/fig-26-3.svg", 0.36),
  "26.4": ("img", "figures/fig-26-4.svg", 0.36),
  "27.1": ("img", "figures/fig-27-1.svg", 0.36),
  "28.1": ("img", "figures/fig-28-1.svg", 0.36),
  "28.2": ("img", "figures/fig-28-2.svg", 0.55),
  "29.1": ("img", "figures/fig-29-1.svg", 0.36),
  "30.1": ("img", "figures/fig-30-1.svg", 0.70),
  "31.1": ("img", "figures/fig-31-1.svg", 0.36),
  "32.1": ("img", "figures/fig-32-1.svg", 0.39),
  "32.2": ("img", "figures/fig-32-2.svg", 0.36),
  "33.1": ("img", "figures/fig-33-1.svg", 0.36),
  "34.1": ("img", "figures/fig-34-1.svg", 0.42),
  "35.1": ("img", "figures/fig-35-1.svg", 0.36),
  "35.2": ("img", "figures/fig-35-2.svg", 0.66),
  "35.3": ("img", "figures/fig-35-3.svg", 0.79),
  "37.1": ("img", "figures/fig-37-1.svg", 0.36),
  "37.2": ("img", "figures/fig-37-2.svg", 0.36),
  "37.3": ("img", "figures/fig-37-3.svg", 0.36),
  "37.4": ("img", "figures/fig-37-4.svg", 0.36),
  "37.5": ("img", "figures/fig-37-5.svg", 0.56),
  "37.6": ("img", "figures/fig-37-6.svg", 0.36),
  "37.7": ("img", "figures/fig-37-7.svg", 0.54),
  "38.1": ("img", "figures/fig-38-1.svg", 0.79),
  "38.2": ("img", "figures/fig-38-2.svg", 0.82),
  "38.3": ("img", "figures/fig-38-3.svg", 0.82),
  "38.4": ("img", "figures/fig-38-4.svg", 0.36),
  "38.5": ("img", "figures/fig-38-5.svg", 0.63),
  "4.1": ("img", "figures/fig-4-1.svg", 0.43),
  "4.2": ("img", "figures/fig-4-2.svg", 0.67),
  "4.3": ("img", "figures/fig-4-3.svg", 0.70),
  "5.1": ("img", "figures/fig-5-1.svg", 0.57),
  "6.1": ("img", "figures/fig-6-1.svg", 0.77),
  "6.2": ("img", "figures/fig-6-2.svg", 0.45),
  "6.3": ("img", "figures/fig-6-3.svg", 0.46),
  "7.1": ("img", "figures/fig-7-1.svg", 0.64),
)
#let figph(id) = {
  let ce = (
    "2.3": fig-2-3,
    "2.4": fig-2-4,
    "11.2": fig-11-2,
    "18.1": fig-18-1,
    "18.3": fig-18-3,
  )
  if id in ce {
    ce.at(id)()
  } else if id in _fig-ph-map {
    let (kind, path, frac) = _fig-ph-map.at(id)
    align(center, image(path, width: frac * 100%))
  } else {
    block(width: 62%, height: 1.8cm, stroke: 0.45pt + luma(170), radius: 2pt)[
      #align(center + horizon)[#text(size: 8.2pt, fill: luma(130))[图 #id 原图缺失]]
    ]
  }
}
