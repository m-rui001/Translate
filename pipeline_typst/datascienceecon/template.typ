// 《经济学与金融学的数据科学：方法论与应用》样式与宏
// 原书：Data Science for Economics and Finance: Methodologies and Applications
// 编者：Sergio Consoli, Diego Reforgiato Recupero, Michaela Saisana（Springer, 2021, CC BY 4.0）
// 中文翻译：坟头草

#import "@preview/cetz:0.5.3": canvas, draw

#let c-accent = rgb("#1f4e79")
#let c-muted = luma(108)
#let c-rule = luma(168)

// ---------- 统一版式入口：必须在 main.typ 中 #show: book ----------
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set block(sticky: true)
  show link: set text(fill: c-accent)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, justify: true)
  show footnote.entry: set text(size: 8.4pt)
  body
}

// ---------- 标题 ----------
#let chead(num, title) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true,
    [第 #num 章　#title])
}

#let authorline(auth) = align(center, {
  set par(first-line-indent: 0pt, justify: false, leading: 0.8em)
  text(size: 10.5pt, auth)
})

#let absbox(body) = block(width: 92%, above: 0.9em, below: 1.1em, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.5em)
  set text(size: 9.2pt)
  [#text(weight: "bold")[摘要　]#body]
})

#let fronthead(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)

#let sec(num, title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true,
  [#num　#title])

#let subsec(num, title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true,
  [#num　#title])

#let subsubsec(num, title) = heading(level: 4, numbering: none, outlined: true, bookmarked: true,
  [#num　#title])

// ---------- 章首/标题样式 ----------
#show heading.where(level: 1): it => block(above: 1.15em, below: 1.15em, align(center,
  text(size: 18pt, weight: "bold", it.body)))
#show heading.where(level: 2): it => block(above: 1.1em, below: 0.5em,
  text(size: 13pt, weight: "bold", it.body))
#show heading.where(level: 3): it => block(above: 0.9em, below: 0.4em,
  text(size: 11.2pt, weight: "bold", it.body))
#show heading.where(level: 4): it => block(above: 0.75em, below: 0.3em,
  text(size: 10.5pt, weight: "bold", it.body))

// ---------- 带编号的行间公式 ----------
#let eqn(num, body) = block(width: 100%, above: 0.72em, below: 0.72em, breakable: false,
  grid(columns: (1fr, auto), align(center, body),
       align(right + horizon, if num != none and num != "" { text(size: 9.4pt, fill: luma(60))[(#num)] })))

// ---------- 图 ----------
#let fitimg(src, width: 80%, maxh: 76%) = layout(size => {
  let w = width * size.width
  let cap = maxh * size.height
  let nat = measure(image(src, width: w))
  if nat.height > cap { image(src, height: cap) } else { image(src, width: w) }
})

#let fig(num, cap, body) = block(width: 100%, above: 10pt, below: 11pt, breakable: false, {
  align(center, body)
  v(0.42em)
  block(width: 88%, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9pt)
    [图 #num　#cap]
  })
})

// ---------- 表 ----------
#let tab(num, cap, body) = block(width: 100%, above: 10pt, below: 12pt, breakable: false, {
  block(width: 88%, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9pt, weight: "bold")
    [表 #num　#cap]
  })
  v(0.45em)
  align(center, body)
})

// ---------- 表格数据样式 ----------
#let tdata(body, size: 8.2pt) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  set text(size: size)
  body
}

// ---------- 参考文献条目 ----------
#let refitem(n, body) = block(width: 100%, above: 2.4pt, below: 2.4pt, breakable: true,
  grid(columns: (auto, 1fr), column-gutter: 0.45em,
       align: (left + top, left + top),
       text(size: 9pt, weight: "bold")[\[#n\]],
       { set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
         set text(size: 9pt)
         body }))

#let refhead(title) = block(above: 1em, below: 0.4em,
  text(size: 12pt, weight: "bold", title))
