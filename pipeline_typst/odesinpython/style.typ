// 《用 Python 求解常微分方程》中文译本样式与辅助函数
// 原作者：Joakim Sundnes（Springer, 2024, CC BY 4.0）
// 中文翻译：坟头草

// ---------- 颜色 ----------
#let accent = rgb("#1f4e79")
#let accent-soft = rgb("#eaf2fb")
#let code-bg = rgb("#eaf3fc")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let table-head = rgb("#e8eef5")

// ---------- 插图 ----------
#import "figures.typ": *

// ---------- 版式总入口 ----------
#let running-header() = context {
  let p = counter(page).get().first()
  if p > 0 {
    let pg = here().page()
    let hs = query(heading.where(level: 1)).filter(h => h.location().page() <= pg)
    let name = if hs.len() > 0 { hs.last().body } else { [用 Python 求解常微分方程] }
    set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, fill: ink-soft)
    grid(
      columns: (1fr, auto),
      align(left, text(size: 8pt, name)),
      align(right, text(size: 8pt, counter(page).display("1"))),
    )
    v(-2.5pt)
    line(length: 100%, stroke: 0.4pt + rule-gray)
  }
}

#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.82em,
          first-line-indent: (amount: 2em, all: true))
  set heading(numbering: "1.1")
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set block(sticky: true)
  show raw: set text(font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"), size: 8.2pt)
  show raw.where(block: true): set par(first-line-indent: 0pt, leading: 0.6em, spacing: 0.55em)
  show math.equation: set text(font: ("New Computer Modern Math", "Times New Roman"))
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em, justify: true)
  set page(
    width: 170mm,
    height: 240mm,
    margin: (inside: 21mm, outside: 17mm, top: 20mm, bottom: 19mm),
    numbering: "1",
    header: running-header(),
  )

  // 一级标题：章
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.6em, below: 1.05em, {
      if it.numbering != none {
        align(center, text(font: ("Noto Sans SC", "Times New Roman"), size: 9.8pt, fill: luma(105), tracking: 0.18em)[第 #counter(heading).display("1") 章])
        v(0.32em)
      }
      align(center, text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent, it.body))
      v(0.25em)
      align(center, line(length: 28%, stroke: 0.6pt + rule-gray))
    })
  }
  // 二级标题
  show heading.where(level: 2): it => block(above: 1.05em, below: 0.8em, {
    set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: accent, size: 13pt)
    if it.numbering != none {
      text(fill: accent)[#counter(heading).display("1.1")] + h(0.55em) + it.body
    } else {
      it.body
    }
  })
  // 三级标题
  show heading.where(level: 3): it => block(above: 0.85em, below: 0.8em, {
    set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: rgb("#2b5f8a"), size: 11pt)
    if it.numbering != none {
      text(fill: rgb("#2b5f8a"))[#counter(heading).display("1.1.1")] + h(0.5em) + it.body
    } else {
      it.body
    }
  })
  show link: set text(fill: accent)
  body
}

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%, above: 0.5em, below: 0.5em, breakable: false,
  grid(
    columns: (1fr, 2.2em),
    align(center, body),
    align(right + horizon, text(size: 9pt, fill: ink-soft, num)),
  ),
)

#let ceq(body) = block(above: 0.5em, below: 0.5em, breakable: false, align(center, body))

// ---------- 图 ----------
#let fig(num, caption, body) = block(
  width: 100%, above: 0.85em, below: 0.85em, breakable: false,
  {
    align(center, body)
    v(0.35em)
    align(center, block(width: 88%, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.5em)
      set text(size: 9pt)
      [#text(weight: "bold")[图 #(num)] #h(0.55em) #caption]
    }))
  },
)

// 图表编号 → 图片宽度映射
#let _fig-img-map = (
  "1.1": ("figures/fig-1-1.png", 68%),
  "1.2": ("figures/fig-1-2.png", 68%),
  "1.4": ("figures/fig-1-4.png", 68%),
  "1.5": ("figures/fig-1-5.png", 58%),
  "2.1": ("figures/fig-2-1.png", 64%),
  "3.1": ("figures/fig-3-1.png", 68%),
  "3.2": ("figures/fig-3-2.png", 82%),
  "3.3": ("figures/fig-3-3.png", 82%),
  "3.4": ("figures/fig-3-4.png", 68%),
  "3.5": ("figures/fig-3-5.png", 82%),
  "3.6": ("figures/fig-3-6.png", 62%),
  "4.1": ("figures/fig-4-1.png", 82%),
  "4.2": ("figures/fig-4-2.png", 68%),
  "5.2": ("figures/fig-5-2.png", 62%),
  "5.3": ("figures/fig-5-3.png", 62%),
  "5.6": ("figures/fig-5-6.png", 64%),
  "A.1": ("figures/fig-A-1.png", 60%),
)

#let figph(id) = {
  let ce = (
    "1.3": fig-pendulum,
    "5.1": fig-sir,
    "5.4": fig-seir,
    "5.5": fig-seeiir,
  )
  if id in ce {
    ce.at(id)()
  } else if id in _fig-img-map {
    let (path, frac) = _fig-img-map.at(id)
    align(center, image(path, width: frac))
  } else {
    text(size: 8pt, fill: luma(150))[图 #id]
  }
}

// ---------- 表 ----------
#let datatable(num, caption, body) = block(
  width: 100%, above: 0.8em, below: 0.85em, breakable: false,
  {
    align(center, block(width: 88%, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.5em)
      set text(size: 9pt)
      [#text(weight: "bold")[表 #(num)] #h(0.55em) #caption]
    }))
    v(0.4em)
    align(center, {
      set par(first-line-indent: 0pt, leading: 0.72em)
      set text(size: 9pt)
      body
    })
  },
)

// ---------- 代码块 ----------
#let py(body) = block(
  width: 100%, above: 0.5em, below: 0.55em, inset: (x: 8pt, y: 6pt),
  fill: code-bg, radius: 2pt, breakable: true,
  {
    set par(first-line-indent: 0pt, leading: 0.6em, spacing: 0.5em)
    set text(font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"), size: 8.2pt)
    body
  },
)

// ---------- 列表 ----------
#let numbered(..items) = {
  let items = items.pos()
  set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.55em)
  grid(
    columns: (1.7em, 1fr),
    column-gutter: 0.4em,
    row-gutter: 0.45em,
    ..items.enumerate().map(pair => {
      let (i, it) = pair
      (align(right + top, [#(i + 1).]), align(left + top, it))
    }).flatten(),
  )
}

#let bullets(..items) = {
  let items = items.pos()
  set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.55em)
  grid(
    columns: (1.0em, 1fr),
    column-gutter: 0.3em,
    row-gutter: 0.45em,
    ..items.map(it => (align(left + top, text(fill: accent)[•]), align(left + top, it))).flatten(),
  )
}


// ---------- Butcher 表 ----------
#let btab(rows, size: 9.2pt, sep: none) = {
  let nrows = rows.len()
  let ncols = rows.at(0).len()
  let line-y = if sep == none { nrows - 1 } else { sep }
  align(center, block(breakable: false, {
    set text(size: size)
    table(
      columns: ncols,
      align: center + horizon,
      stroke: none,
      inset: (x: 5.5pt, y: 3.4pt),
      table.vline(x: 1, stroke: 0.5pt + luma(60)),
      table.hline(y: line-y, stroke: 0.5pt + luma(60)),
      ..rows.flatten(),
    )
  }))
}

// ---------- 脚注辅助 ----------
#let fn(body) = footnote(body)

// ---------- 引文 / 强调 ----------
#let lead-term(body) = text(weight: "bold", body)
