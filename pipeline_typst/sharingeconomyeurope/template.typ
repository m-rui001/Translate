// 统一版式：字体、行距、缩进、标题、图表、参考文献
#let book(body) = {
  set document(title: "欧洲共享经济：发展、实践与矛盾",
    author: ("Vida Česnuitytė", "Andrzej Klimczuk", "Cristina Miguel", "Gabriela Avram"))
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  set page(paper: "a4",
           margin: (top: 2.3cm, bottom: 2.2cm, left: 2.4cm, right: 2.4cm),
           numbering: "1", number-align: center,
           footer: context align(center, text(size: 9pt, counter(page).display())))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  // 部分扉页标题（第 1 级）
  show heading.where(level: 1): it => {
    set par(first-line-indent: 0pt, justify: false)
    block(above: 0em, below: 0em, text(size: 21pt, it.body))
  }
  // 章标题（第 2 级）
  show heading.where(level: 2): it => {
    set par(first-line-indent: 0pt, justify: false)
    align(center, block(above: 0.2em, below: 0.75em, text(size: 17.5pt, it.body)))
  }
  // 节标题（第 3 级）
  show heading.where(level: 3): it => {
    set par(first-line-indent: 0pt, justify: false)
    block(above: 1.2em, below: 0.55em, text(size: 13pt, it.body))
  }
  // 小节标题（第 4 级）
  show heading.where(level: 4): it => {
    set par(first-line-indent: 0pt, justify: false)
    block(above: 0.95em, below: 0.45em, text(size: 11.4pt, it.body))
  }
  show footnote.entry: set text(size: 8.8pt)
  show table.cell: set par(first-line-indent: 0pt, leading: 0.7em, justify: false, spacing: 0.25em)
  show table.cell: set text(size: 8.6pt)
  body
}

// 章首作者行（不进目录）
#let byline(body) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.75em)
  align(center, text(size: 10.6pt, weight: "bold", body))
  v(0.55em)
  align(center, line(length: 3.4cm, stroke: 0.55pt + rgb("#7a8b99")))
  v(0.75em)
}

// 部分扉页：标题为第 1 级标题，英文副题放在标题之外
#let partpage(num, zh, en) = {
  pagebreak(weak: true)
  v(5.0cm)
  align(center)[
    #text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt,
          fill: rgb("#5c6b78"), weight: "bold", tracking: 1.2pt)[PART #num]
    #v(0.35em)
    #heading(level: 1, outlined: true, bookmarked: true, numbering: none)[第 #num 部分　#zh]
    #v(0.7em)
    #line(length: 3.0cm, stroke: 0.6pt + rgb("#8a9aa5"))
    #v(0.7em)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 10.8pt,
          fill: rgb("#5c6b78"))[#en]
  ]
  pagebreak()
}

// 图注/图块：图注 88% 宽、9.2pt、leading 0.72em，两端对齐而非逐行居中
#let figbox(label, caption, body, width: 96%) = {
  block(breakable: false, width: 100%, {
    align(center, block(width: width, body))
    v(0.4em)
    block(width: 88%, {
      set par(justify: true, leading: 0.72em, first-line-indent: 0pt, spacing: 0.5em)
      set text(size: 9.2pt)
      [#text(weight: "bold", label)　#caption]
    })
  })
  v(0.4em)
}

// 位图插图（路径相对项目根目录）
#let figimg(path, label, caption, width: 96%) = {
  figbox(label, caption, image("/" + path, width: 100%), width: width)
}

// 表题（置于表上方，88% 宽）
#let tabcap(label, caption) = {
  block(width: 88%, {
    set par(justify: true, leading: 0.72em, first-line-indent: 0pt, spacing: 0.5em)
    set text(size: 9.2pt)
    [#text(weight: "bold", label)　#caption]
  })
  v(0.25em)
}

// 表下资料来源
#let tabsrc(body) = {
  block(width: 92%, {
    set par(justify: true, leading: 0.7em, first-line-indent: 0pt, spacing: 0.4em)
    set text(size: 8.4pt, fill: rgb("#333333"))
    body
  })
  v(0.55em)
}

// 表格包裹：居中、不首行缩进
#let tablewrap(body) = {
  set par(first-line-indent: 0pt)
  align(center, body)
  v(0.3em)
}

// 项目列表：grid 两列
#let blist(items) = {
  set par(first-line-indent: 0pt, leading: 0.8em, justify: true, spacing: 0.45em)
  block(width: 100%, {
    grid(columns: (auto, 1fr), column-gutter: 0.55em, row-gutter: 0.35em,
      align: (left + top, left + top),
      ..items.map(it => ([•], it)).flatten())
  })
  v(0.25em)
}

// 编号列表：grid 两列
#let nlist(items) = {
  set par(first-line-indent: 0pt, leading: 0.8em, justify: true, spacing: 0.45em)
  block(width: 100%, {
    grid(columns: (auto, 1fr), column-gutter: 0.55em, row-gutter: 0.35em,
      align: (left + top, left + top),
      ..items.enumerate().map(((i, it)) => ([#(i + 1).], it)).flatten())
  })
  v(0.25em)
}

// 参考文献：grid 悬挂缩进，9.2pt，leading 0.72em
#let refs(entries) = {
  set par(justify: true, leading: 0.72em, first-line-indent: 0pt, spacing: 0.34em)
  set text(size: 9.2pt)
  block(width: 100%, {
    grid(columns: (0.85em, 1fr), column-gutter: 0.25em, row-gutter: 0.28em,
      align: (left + top, left + top),
      ..entries.map(it => ([], it)).flatten())
  })
  v(0.5em)
}

// 单独一条参考文献（用于 Suggested Readings / Relevant Websites 等）
#let refline(body) = {
  set par(justify: true, leading: 0.72em, first-line-indent: 0pt, spacing: 0.36em)
  set text(size: 9.2pt)
  block(width: 100%, body)
  v(0.35em)
}

// 摘要/提要框（若某章有）
#let notebox(body) = {
  set par(first-line-indent: 0pt, leading: 0.78em, justify: true)
  block(width: 94%, stroke: (left: 1.6pt + rgb("#7a8b99")),
        inset: (left: 0.8em, right: 0.5em, y: 0.35em), {
    set text(size: 9.6pt)
    body
  })
  v(0.45em)
}

// 居中小标题（不进入目录，如章末致谢）
#let minih(body) = {
  set par(first-line-indent: 0pt, justify: false)
  align(center, text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
                     weight: "bold", body))
  v(0.4em)
}

// 读取标签所在页码（用于图表目录）
#let pg(lbl) = context {
  let q = query(label(lbl))
  if q.len() > 0 {
    let loc = q.first().location()
    str(counter(page).at(loc).first())
  } else { "" }
}
