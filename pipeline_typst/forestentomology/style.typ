// 《森林昆虫学与病理学：第一卷：昆虫学》中文译本 —— 样式与辅助函数
// 原著编者：Jeremy D. Allison, Timothy D. Paine, Bernard Slippers, Michael J. Wingfield
// Springer, 2023, CC BY 4.0；中文翻译：坟头草

// ---------- 颜色 ----------
#let accent = rgb("#1f4e3a")        // 深林绿
#let accent-2 = rgb("#8a5a2b")      // 树皮棕
#let accent-soft = rgb("#eaf2ec")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let table-head = rgb("#e6efe8")

// ---------- 插图 ----------
#import "figures.typ": *

// ---------- 页眉 ----------
#let running-header() = context {
  let p = counter(page).get().first()
  if p > 0 {
    let pg = here().page()
    let hs = query(heading.where(level: 1)).filter(h => h.location().page() <= pg)
    let name = if hs.len() > 0 { hs.last().body } else { [森林昆虫学与病理学：第一卷：昆虫学] }
    set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, fill: ink-soft)
    text(size: 8pt, name)
    v(-2.5pt)
    line(length: 100%, stroke: 0.4pt + rule-gray)
  }
}

// ---------- 全局版式 ----------
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.82em,
          first-line-indent: (amount: 2em, all: true))
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show raw: set text(font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"), size: 8.4pt)
  show math.equation: set text(font: ("New Computer Modern Math", "Times New Roman"))
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em, justify: true, spacing: 0.4em)
  show link: set text(fill: accent)
  set page(
    width: 170mm,
    height: 240mm,
    margin: (inside: 21mm, outside: 17mm, top: 20mm, bottom: 19mm),
    numbering: "1",
    header: running-header(),
  )

  // 章标题
  show heading.where(level: 1): it => {
    block(above: 0.4em, below: 1.2em, width: 100%, {
      align(center, text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent, it.body))
      v(0.35em)
      align(center, line(length: 26%, stroke: 0.7pt + accent-2))
    })
  }
  // 节标题（正文中已含节号）
  show heading.where(level: 2): it => block(above: 1.1em, below: 0.62em, {
    set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: accent, size: 13.4pt)
    set par(first-line-indent: 0pt, leading: 0.75em)
    it.body
  })
  // 小节标题
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.5em, {
    set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: rgb("#2b6450"), size: 11.2pt)
    set par(first-line-indent: 0pt, leading: 0.75em)
    it.body
  })
  // 四级标题
  show heading.where(level: 4): it => block(above: 0.75em, below: 0.36em, {
    set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: rgb("#356b55"), size: 10.2pt)
    set par(first-line-indent: 0pt, leading: 0.75em)
    it.body
  })
  body
}

// ---------- 章起始 ----------
#let chapter(num, title) = {
  pagebreak(weak: true)
  counter(heading).update(0)
  heading(level: 1, outlined: true, bookmarked: true)[第 #num 章　#title]
}

#let h2(body) = heading(level: 2, outlined: true, bookmarked: true, body)
#let h3(body) = heading(level: 3, outlined: false, bookmarked: false, body)
#let h4(body) = heading(level: 4, outlined: false, bookmarked: false, body)
#let refs-heading() = heading(level: 2, outlined: true, bookmarked: true)[参考文献]

// ---------- 作者与单位 ----------
#let author-line(body) = block(above: 0.2em, below: 0.6em, width: 100%, align(center, {
  set par(first-line-indent: 0pt)
  text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, fill: luma(45), body)
}))

#let affil-block(items) = block(above: 0.4em, below: 1.0em, width: 90%, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.7em, spacing: 0.35em)
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.4pt, fill: luma(95))
  align(center, items.join([；　]))
})

// ---------- 图 ----------
#let fig(num, caption, body) = block(
  width: 100%, above: 0.9em, below: 0.9em, breakable: false,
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

// ---------- 表 ----------
#let tab(num, caption, body) = block(
  width: 100%, above: 0.85em, below: 0.9em, breakable: false,
  {
    align(center, block(width: 88%, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.5em)
      set text(size: 9pt)
      [#text(weight: "bold")[表 #(num)] #h(0.55em) #caption]
    }))
    v(0.4em)
    align(center, body)
  },
)

// 跨页长表（图注在上，表体可断页）
#let longtab(num, caption, body) = block(
  width: 100%, above: 0.85em, below: 0.9em, breakable: true,
  {
    block(width: 100%, {
      align(center, block(width: 88%, {
        set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.5em)
        set text(size: 9pt)
        [#text(weight: "bold")[表 #(num)] #h(0.55em) #caption]
      }))
    })
    v(0.4em)
    body
  },
)

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%, above: 0.5em, below: 0.5em, breakable: false,
  grid(
    columns: (1fr, 2.2em),
    align(center, body),
    align(right + horizon, text(size: 9pt, fill: ink-soft, num)),
  ),
)

// ---------- 列表 ----------
#let bullets(..items) = {
  let items = items.pos()
  set par(first-line-indent: 0pt, leading: 0.80em, spacing: 0.55em)
  grid(
    columns: (1.0em, 1fr),
    column-gutter: 0.35em,
    row-gutter: 0.5em,
    ..items.map(it => (align(left + top, text(fill: accent)[•]), align(left + top, it))).flatten(),
  )
}

#let numbered-list(..items) = {
  let items = items.pos()
  set par(first-line-indent: 0pt, leading: 0.80em, spacing: 0.55em)
  grid(
    columns: (1.7em, 1fr),
    column-gutter: 0.4em,
    row-gutter: 0.5em,
    ..items.enumerate().map(pair => {
      let (i, it) = pair
      (align(right + top, [#(i + 1).]), align(left + top, it))
    }).flatten(),
  )
}

// ---------- 参考文献 ----------
#let refs-list(items) = {
  set par(first-line-indent: 0pt, hanging-indent: 1.35em,
          justify: true, leading: 0.72em, spacing: 0.45em)
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.1pt)
  for it in items {
    par(it)
  }
}

// ---------- 开放获取声明 ----------
#let oa-box() = block(
  width: 94%, breakable: false, above: 0.8em, below: 0.4em, inset: (left: 9pt, right: 4pt, y: 2pt),
  stroke: (left: 1.1pt + rule-gray),
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.62em, spacing: 0.28em)
    set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.8pt, fill: luma(68))
    [*开放获取*　本章依据知识共享署名 4.0 国际许可协议（Creative Commons Attribution 4.0 International License，#link("http://creativecommons.org/licenses/by/4.0/")[http://creativecommons.org/licenses/by/4.0/]）开放获取，允许以任何媒介或格式使用、共享、改编、分发和复制，只要适当署名原作者、提供知识共享许可协议的链接，并说明是否做了改动。\
    本章中的图片或其他第三方材料均包含在本章的知识共享许可协议之内，除非在材料的署名说明中另有标注。若某材料未包含在本章的许可协议内，且您的预期用途不在法定条例允许范围内或超出许可范围，则需直接向版权持有人取得许可。]
  },
)

// ---------- 表体 ----------
#import "tables.typ": *
