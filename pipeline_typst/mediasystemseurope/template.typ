#let book(body) = {
  set document(title: "欧洲媒体体系：连续性与非连续性", author: ("Stylianos Papathanassopoulos", "Andrea Miconi"))
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  set page(paper: "a4", margin: (top: 2.3cm, bottom: 2.2cm, left: 2.4cm, right: 2.4cm),
           numbering: "1", number-align: center,
           footer: context align(center, text(size: 9pt, counter(page).display())))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => {
    set par(first-line-indent: 0pt, justify: false)
    v(0.2em)
    block(below: 0.9em, above: 0.4em, text(size: 19pt, it.body))
  }
  show heading.where(level: 2): it => {
    set par(first-line-indent: 0pt, justify: false)
    block(above: 1.25em, below: 0.65em, text(size: 13.2pt, it.body))
  }
  show heading.where(level: 3): it => {
    set par(first-line-indent: 0pt, justify: false)
    block(above: 1.05em, below: 0.5em, text(size: 11.4pt, it.body))
  }
  body
}

// 章首作者行（不进目录）
#let byline(body) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  align(center, text(size: 10.5pt, body))
  v(0.9em)
}

#let abstract-box(body) = {
  set par(first-line-indent: 0pt, leading: 0.78em, justify: true)
  block(width: 92%, stroke: (left: 1.6pt + rgb("#7a8b99")), inset: (left: 0.8em, right: 0.5em, y: 0.35em), {
    set text(size: 9.6pt)
    body
  })
  v(0.4em)
}

#let kw(body) = {
  set par(first-line-indent: 0pt, leading: 0.78em, justify: true)
  block(width: 92%, inset: (x: 0.2em), text(size: 9.6pt, body))
}

// 图例色块
#let swatch(color, body) = {
  box(fill: color, width: 0.9em, height: 0.5em, baseline: 0.08em, outset: (right: 0.32em))
  body
}

// 居中的中文图例（替代原图中未随位图裁入的英文图例）
#let figlegend(..items) = {
  let items = items.pos()
  v(-0.1em)
  align(center, block(width: 94%, {
    set par(first-line-indent: 0pt, leading: 0.75em, spacing: 0.4em)
    set text(size: 8.3pt, fill: rgb("#333333"))
    grid(columns: (auto,) * items.len(), column-gutter: 0.9em, row-gutter: 0.3em,
      align: center + horizon, ..items)
  }))
}

// 图：紧裁图 + 中文图注（图注 88% 宽，9.2pt，leading 0.72em）
#let fig(path, label, caption, width: 100%, legend: none) = {
  block(breakable: false, width: 100%, {
    align(center, image("/" + path.replace("../", ""), width: width))
    if legend != none { legend }
    v(-0.15em)
    block(width: 88%, {
      set par(justify: true, leading: 0.72em, first-line-indent: 0pt, spacing: 0.5em)
      set text(size: 9.2pt)
      [#text(weight: "bold", label)　#caption]
    })
  })
  v(0.35em)
}

// 表题（置于表上方，88% 宽）
#let tabcap(label, caption) = {
  block(width: 88%, {
    set par(justify: true, leading: 0.72em, first-line-indent: 0pt)
    set text(size: 9.2pt)
    [#text(weight: "bold", label)　#caption]
  })
  v(0.2em)
}

#let tabsrc(body) = {
  block(width: 88%, {
    set par(justify: true, leading: 0.72em, first-line-indent: 0pt)
    set text(size: 8.6pt)
    body
  })
  v(0.4em)
}

// 表格数据单元格样式
#let tcell(body, bold: false) = {
  if bold { text(weight: "bold", size: 8.6pt, body) } else { text(size: 8.6pt, body) }
}

// 项目列表：grid 两列
#let blist(items) = {
  set par(first-line-indent: 0pt, leading: 0.78em, justify: true, spacing: 0.4em)
  block(width: 100%, {
    set text(size: 10pt)
    grid(columns: (auto, 1fr), column-gutter: 0.55em, row-gutter: 0.35em,
      align: (left + top, left + top),
      ..items.map(it => ([•], it)).flatten())
  })
  v(0.2em)
}

// 编号列表：grid 两列
#let nlist(items) = {
  set par(first-line-indent: 0pt, leading: 0.78em, justify: true, spacing: 0.4em)
  block(width: 100%, {
    set text(size: 10pt)
    grid(columns: (auto, 1fr), column-gutter: 0.55em, row-gutter: 0.35em,
      align: (left + top, left + top),
      ..items.enumerate().map(((i, it)) => ([#(i + 1).], it)).flatten())
  })
  v(0.2em)
}

// 参考文献：grid 悬挂缩进，9.3pt，leading 0.74em
#let refs(entries) = {
  set par(justify: true, leading: 0.74em, first-line-indent: 0pt, spacing: 0.38em)
  set text(size: 9.3pt)
  block(width: 100%, {
    grid(columns: (0.9em, 1fr), column-gutter: 0.25em, row-gutter: 0.28em,
      align: (left + top, left + top),
      ..entries.map(it => ([], it)).flatten())
  })
}

#let refline(body) = {
  set par(justify: true, leading: 0.74em, first-line-indent: 0pt, spacing: 0.36em)
  set text(size: 9.3pt)
  block(width: 100%, grid(columns: (0.9em, 1fr), column-gutter: 0.25em,
    align: (left + top, left + top), [], body))
}
