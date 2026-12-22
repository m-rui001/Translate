// 《水与地震》中文译本样式与辅助函数
// 原作者：Chi-Yuen Wang、Michael Manga（Springer, 2021, CC BY 4.0）
// 中文翻译：坟头草

// ---------- 颜色 ----------
#let accent = rgb("#14456b")
#let accent2 = rgb("#2a6f97")
#let accent-soft = rgb("#e8f1f7")
#let code-bg = rgb("#eaf3fc")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let table-head = rgb("#e4eef5")

// ---------- 插图 ----------
#import "figures.typ": *

// ---------- 版式总入口 ----------
#let running-header() = context {
  let p = counter(page).get().first()
  if p > 0 {
    let pg = here().page()
    let hs = query(heading.where(level: 1)).filter(h => h.location().page() <= pg)
    let name = if hs.len() > 0 { hs.last().body } else { [水与地震] }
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
      align(center, text(font: ("Noto Sans SC", "Times New Roman"), size: 19pt, weight: "bold", fill: accent, it.body))
      v(0.25em)
      align(center, line(length: 28%, stroke: 0.6pt + rule-gray))
    })
  }
  // 二级标题
  show heading.where(level: 2): it => block(above: 1.05em, below: 0.55em, {
    set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: accent, size: 13pt)
    if it.numbering != none {
      text(fill: accent)[#counter(heading).display("1.1")] + h(0.55em) + it.body
    } else {
      it.body
    }
  })
  // 三级标题
  show heading.where(level: 3): it => block(above: 0.85em, below: 0.45em, {
    set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: rgb("#2b5f8a"), size: 11pt)
    if it.numbering != none {
      text(fill: rgb("#2b5f8a"))[#counter(heading).display("1.1.1")] + h(0.5em) + it.body
    } else {
      it.body
    }
  })
  show heading.where(level: 4): it => block(above: 0.7em, below: 0.35em, {
    set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: rgb("#2b5f8a"), size: 10.2pt)
    it.body
  })
  show link: set text(fill: accent)
  body
}

// ---------- 章节入口 ----------
#let chapter(num, title) = {
  pagebreak(weak: true)
  counter(heading).update(num - 1)
  heading(level: 1, outlined: true, bookmarked: true)[#title]
}

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%, above: 0.55em, below: 0.55em, breakable: false,
  grid(
    columns: (1fr, 2.6em),
    align(center, body),
    align(right + horizon, text(size: 9pt, fill: ink-soft, num)),
  ),
)

#let ceq(body) = block(above: 0.55em, below: 0.55em, breakable: false, align(center, body))

// ---------- 图 ----------
#let fig(num, caption, body, width: 100%) = block(
  width: 100%, above: 0.9em, below: 0.9em, breakable: false,
  {
    align(center, block(width: width, body))
    v(0.35em)
    align(center, block(width: 88%, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.5em)
      set text(size: 9.1pt)
      [#text(weight: "bold")[图 #(num)] #h(0.55em) #caption]
    }))
  },
)

// 图片文件映射与 CeTZ 重绘图均来自 figures.typ
#let figph(id) = {
  if id in _fig-cetz {
    _fig-cetz.at(id)()
  } else if id in _fig-img-map {
    let (path, frac) = _fig-img-map.at(id)
    align(center, image(path, width: frac))
  } else {
    text(size: 8pt, fill: luma(150))[图 #id]
  }
}

// ---------- 表 ----------
#let tab(num, caption, body, width: 88%) = block(
  width: 100%, above: 0.85em, below: 0.9em, breakable: false,
  {
    align(center, block(width: width, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.5em)
      set text(size: 9.1pt)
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

// ---------- 列表 ----------
#let bullets(..items) = {
  let items = items.pos()
  set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.5em)
  grid(
    columns: (1.0em, 1fr),
    column-gutter: 0.3em,
    row-gutter: 0.45em,
    ..items.map(it => (align(left + top, text(fill: accent)[•]), align(left + top, it))).flatten(),
  )
}

#let numbered(..items) = {
  let items = items.pos()
  set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.5em)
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

// ---------- 脚注辅助 ----------
#let fn(body) = footnote(body)
