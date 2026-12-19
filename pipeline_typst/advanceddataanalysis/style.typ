// 《高级数据分析：初等视角》样式与辅助函数
// 原作者：Cosma Rohilla Shalizi；中文翻译：坟头草
#import "@preview/cetz:0.5.3": canvas, draw

#let book-title = "高级数据分析：初等视角"
#let ink = rgb("#1a1a1a")
#let accent = rgb("#1f4e79")

// ---------- 全书样式（通过 main.typ 的 #show: book 应用） ----------
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.1cm, top: 2.15cm, bottom: 2.0cm),
    numbering: "1",
    header: context {
      if counter(page).get().first() > 1 {
        set text(size: 8pt, fill: luma(140))
        align(center)[#book-title]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")
  set par(justify: true, leading: 0.86em, spacing: 0.82em, first-line-indent: (amount: 2em, all: true))
  set list(indent: 1.2em, body-indent: 0.5em)
  set enum(indent: 1.2em, body-indent: 0.5em)

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 1.6em, below: 1.4em, sticky: true, {
      align(center, text(size: 18pt, weight: "bold", fill: accent, it.body))
    })
  }
  show heading.where(level: 2): it => {
    block(above: 1.25em, below: 0.65em, sticky: true, text(size: 13pt, weight: "bold", fill: ink, it.body))
  }
  show heading.where(level: 3): it => {
    block(above: 1.05em, below: 0.5em, sticky: true, text(size: 11.4pt, weight: "bold", fill: ink, it.body))
  }
  show heading.where(level: 4): it => {
    block(above: 0.9em, below: 0.45em, sticky: true, text(size: 10.8pt, weight: "bold", style: "italic", fill: ink, it.body))
  }
  show link: set text(fill: rgb("#1f4e79"))
  show math.equation.where(block: true): it => layout(size => {
    let w = measure(it).width
    if w > size.width {
      scale(x: size.width / w * 100%, reflow: true, it)
    } else {
      it
    }
  })
  show raw.where(block: true): it => block(
    width: 100%,
    above: 0.7em,
    below: 0.7em,
    inset: (x: 8pt, y: 6pt),
    radius: 2pt,
    fill: luma(247),
    stroke: (left: 1.2pt + luma(200)),
    text(font: ("Consolas", "Courier New"), size: 8.4pt, it),
  )
  show raw: set text(font: ("Consolas", "Courier New"))
  show table: it => block(above: 0.8em, below: 0.8em, align(center, it))
  set table(stroke: 0.5pt + luma(170), inset: 4pt)
  body
}

// ---------- 块级公式（右侧编号） ----------
#let deq(tag, body) = {
  if tag == none {
    align(center, block(above: 0.55em, below: 0.55em, body))
  } else {
    block(above: 0.55em, below: 0.55em, width: 100%, grid(
      columns: (1fr, 2.1em),
      align(center, body),
      align(right + horizon, text(size: 9pt)[(#tag)]),
    ))
  }
}

// ---------- 图与表 ----------
#let fig(num, caption, body) = block(
  width: 100%,
  above: 0.9em,
  below: 0.9em,
  breakable: false,
  {
    set par(first-line-indent: 0em, justify: true)
    align(center, body)
    v(0.35em)
    align(center, block(width: 92%, text(size: 9.2pt)[#text(weight: "bold")[图 #num]　#caption]))
  },
)
#let figcap(num, caption) = align(center, block(width: 90%, text(size: 9.2pt)[#text(weight: "bold")[表 #num]　#caption]))

// ---------- 参考文献 ----------
#let refitem(num, body) = block(
  width: 100%,
  above: 3pt,
  below: 3pt,
  inset: (left: 2.5em, right: 0pt),
  breakable: true,
  {
    set par(first-line-indent: 0em, justify: true, leading: 0.7em)
    place(top + left, dx: -2.5em, text(size: 8.4pt)[[#num]])
    text(size: 8.5pt, body)
  },
)

// ---------- 边注 ----------
#let margin-note(body) = block(
  width: 100%,
  above: 0.5em, below: 0.7em,
  inset: (x: 8pt, y: 5pt),
  fill: rgb("#f4f6f8"),
  stroke: (left: 1.2pt + luma(170)),
  radius: 1pt,
  {
    set par(first-line-indent: 0em, justify: true, leading: 0.72em)
    text(size: 9pt, fill: luma(60))[#text(weight: "bold", size: 8.5pt)[作者边注　]#body]
  },
)

// ---------- 部分页 ----------
#let partpage(part-en, part-zh) = page[#set par(first-line-indent: 0em)
  #v(6.5cm)
  #align(center)[
    #text(size: 12pt, fill: luma(110), tracking: 0.28em)[#part-en]
    #v(0.7cm)
    #text(size: 24pt, weight: "bold", fill: accent)[#part-zh]
  ]
]

// 无编号提示框（索引等）
#let plainblock(body) = block(width: 100%, above: 0.6em, below: 0.6em, {
  set par(first-line-indent: 0em)
  body
})
