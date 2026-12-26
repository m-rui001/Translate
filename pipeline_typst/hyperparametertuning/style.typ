// ============================================================
//  《使用 R 的机器学习与深度学习超参数调优：实用指南》样式文件
//  原书：Hyperparameter Tuning for Machine and Deep Learning with R:
//        A Practical Guide（Springer, 2023）
//  编者：Eva Bartz, Thomas Bartz-Beielstein, Martin Zaefferer, Olaf Mersmann
//  中文翻译：坟头草
//  使用 Typst 0.15.1 与 CeTZ 0.5.3 排版
// ============================================================

// ---------- 颜色 ----------
#let accent = rgb("#1f4e79")
#let accent-2 = rgb("#2b5f8a")
#let accent-soft = rgb("#eef3f8")
#let ink-soft = luma(95)
#let rule-gray = luma(180)
#let code-bg = rgb("#f6f7f9")
#let warn-bg = rgb("#fdf5e6")
#let warn-line = rgb("#c98a1b")
#let tip-bg = rgb("#edf6f0")
#let tip-line = rgb("#3d7a5a")
#let def-line = rgb("#1f4e79")

// ---------- 统一版式包装（必须通过 #show: book 生效） ----------
#let book(body) = {
  set text(
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.4pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
  )
  set par(
    justify: true,
    leading: 0.85em,
    spacing: 0.8em,
    first-line-indent: (amount: 2em, all: true),
  )
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set block(sticky: true)
  show heading: set par(first-line-indent: 0pt, justify: false)
  show heading.where(level: 1): it => {
    block(above: 0.4em, below: 1.25em, {
      align(center, text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, fill: luma(110), tracking: 0.18em)[#it.body])
    })
  }
  show heading.where(level: 2): it => block(above: 1.1em, below: 0.8em, {
    set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: accent, size: 13pt)
    it.body
  })
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.8em, {
    set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: accent-2, size: 11pt)
    it.body
  })
  show heading.where(level: 4): it => block(above: 0.75em, below: 0.8em, {
    set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", fill: luma(45), size: 10.2pt)
    it.body
  })
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.4em)
  show footnote.entry: set text(size: 8.4pt)
  show link: set text(fill: accent)
  show raw: set text(font: ("Consolas", "DejaVu Sans Mono"))
  show raw.where(block: false): box.with(fill: code-bg, inset: (x: 1.2pt, y: 0.4pt), radius: 1pt)
  show raw.where(block: true): it => block(
    width: 100%,
    fill: code-bg,
    inset: (x: 6pt, y: 4.5pt),
    radius: 2pt,
    above: 5pt,
    below: 6pt,
    breakable: true,
    {
      set par(first-line-indent: 0pt, justify: false, leading: 0.62em, spacing: 0.35em)
      set text(font: ("Consolas", "DejaVu Sans Mono"), size: 8.1pt)
      it
    },
  )
  show list: set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.45em)
  show enum: set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.45em)
  set list(indent: 1.1em, body-indent: 0.55em, marker: text(fill: accent)[•])
  set enum(indent: 1.1em, body-indent: 0.55em)
  body
}

// ---------- 章 / 节 / 部分扉页 ----------
#let chapter(title, authors: (), email: none) = {
  pagebreak(weak: true)
  heading(level: 1, outlined: true, bookmarked: true)[#title]
  if authors.len() > 0 {
    block(above: -0.5em, below: 1.3em, {
      set par(first-line-indent: 0pt, justify: false)
      set text(size: 9.8pt, fill: luma(70))
      authors.join(", ")
    })
  }
}

#let partpage(roman, title, subtitle: none) = {
  pagebreak(weak: true)
  page(numbering: none)[
    #block(height: 42%, above: 5.6cm, {
      align(center, text(font: ("Noto Sans SC", "Times New Roman"), size: 12pt, fill: luma(110), tracking: 0.18em)[第 #roman 部分])
      v(0.65em)
      align(center, text(font: ("Noto Sans SC", "Times New Roman"), size: 24pt, weight: "bold", fill: accent)[#title])
      if subtitle != none {
        v(0.7em)
        align(center, text(font: ("Noto Sans SC", "Times New Roman"), size: 11.5pt, fill: luma(80))[#subtitle])
      }
      v(1.1em)
      align(center, line(length: 32%, stroke: 0.6pt + rule-gray))
    })
  ]
  pagebreak(weak: true)
}

// ---------- 摘要 ----------
#let abstract(body) = block(
  width: 100%,
  above: 2pt,
  below: 12pt,
  inset: (left: 8pt, right: 4pt, y: 2pt),
  stroke: (left: 1.1pt + luma(170)),
  breakable: true,
  {
    set par(first-line-indent: 0pt, leading: 0.76em, spacing: 0.55em, justify: true)
    set text(size: 9.4pt, fill: luma(45))
    text(weight: "bold", fill: accent)[摘要　]
    body
  },
)

// ---------- 定义 / 例 / 提示 / 注意 ----------
#let defn(num, title, body) = block(
  width: 100%,
  above: 6pt,
  below: 7pt,
  inset: (left: 8pt, right: 4pt, y: 2pt),
  stroke: (left: 1.3pt + def-line),
  breakable: true,
  {
    set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.6em)
    text(weight: "bold", fill: accent)[定义 #num]
    if title != none { text(weight: "bold", fill: accent)[（#title）] }
    [。]; h(0.35em)
    body
  },
)

#let exmp(title, body) = block(
  width: 100%,
  above: 5pt,
  below: 6pt,
  inset: (left: 8pt, right: 4pt, y: 1pt),
  stroke: (left: 1.1pt + luma(150)),
  breakable: true,
  {
    set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.55em)
    text(weight: "bold", fill: accent-2)[例：]
    if title != none { text(weight: "bold")[#title]; [。]; h(0.25em) }
    body
  },
)

#let tips(title, body) = block(
  width: 100%,
  above: 7pt,
  below: 8pt,
  fill: tip-bg,
  inset: (x: 8pt, y: 5pt),
  radius: 2pt,
  stroke: (left: 1.6pt + tip-line),
  breakable: true,
  {
    set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.55em)
    set text(size: 9.8pt)
    if title != none { text(weight: "bold", fill: tip-line)[提示：#title]; h(0.35em) }
    body
  },
)

#let note(title: none, body) = block(
  width: 100%,
  above: 7pt,
  below: 8pt,
  fill: accent-soft,
  inset: (x: 8pt, y: 5pt),
  radius: 2pt,
  stroke: (left: 1.6pt + accent),
  breakable: true,
  {
    set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.55em)
    set text(size: 9.8pt)
    if title != none { text(weight: "bold", fill: accent)[注：#title]; h(0.35em) }
    body
  },
)

#let attention(title: none, body) = block(
  width: 100%,
  above: 7pt,
  below: 8pt,
  fill: warn-bg,
  inset: (x: 8pt, y: 5pt),
  radius: 2pt,
  stroke: (left: 1.6pt + warn-line),
  breakable: true,
  {
    set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.55em)
    set text(size: 9.8pt)
    text(weight: "bold", fill: warn-line)[注意]
    if title != none { text(weight: "bold", fill: warn-line)[：#title] }
    h(0.35em)
    body
  },
)

// ---------- 行间公式（带编号 / 不带编号） ----------
#let eqn(num, body) = block(
  width: 100%,
  above: 5pt,
  below: 5pt,
  breakable: false,
  grid(
    columns: (1fr, auto),
    align(center, body),
    align(right + horizon, pad(left: 8pt, text(size: 9pt, fill: ink-soft)[(#num)])),
  ),
)

#let ceq(body) = block(above: 5pt, below: 5pt, align(center, body))

#let _r5(r) = (r.at(0, default: []), r.at(1, default: []), r.at(2, default: []), r.at(3, default: []), r.at(4, default: []))

// ---------- 图环境 ----------
#let fig(num, caption, body) = block(
  width: 100%,
  above: 10pt,
  below: 11pt,
  breakable: false,
  {
    align(center, block(width: 88%, body))
    v(0.35em)
    block(width: 88%, {
      set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.3em, justify: true)
      set text(size: 9pt, fill: luma(35))
      [#text(weight: "bold")[图 #num]　#caption]
    })
  },
)

// ---------- 表环境 ----------
#let tab(num, caption, body, breakable: false) = block(
  width: 100%,
  above: 9pt,
  below: 10pt,
  breakable: breakable,
  {
    block(width: 88%, {
      set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.3em, justify: true)
      set text(size: 9pt, fill: luma(35))
      [#text(weight: "bold")[表 #num]　#caption]
    })
    v(0.4em)
    align(center, body)
  },
)

// 表格基础样式：三线表
#let tbl3(columns: none, ..args) = {
  set text(size: 8.6pt)
  set par(first-line-indent: 0pt, leading: 0.68em, justify: false)
  table(
    columns: columns,
    stroke: none,
    inset: (x: 3.5pt, y: 2.6pt),
    align: left + horizon,
    table.hline(stroke: 0.9pt + luma(40)),
    ..args,
    table.hline(stroke: 0.5pt + luma(40)),
  )
}

// ---------- 代码清单（保留原文 R / Python 代码） ----------
#let codeblock(code) = block(
  width: 100%,
  fill: code-bg,
  inset: (x: 6pt, y: 4.5pt),
  radius: 2pt,
  above: 5pt,
  below: 6pt,
  breakable: true,
  {
    set par(first-line-indent: 0pt, justify: false, leading: 0.62em, spacing: 0.3em)
    set text(font: ("Consolas", "DejaVu Sans Mono"), size: 8.1pt)
    code
  },
)

// ---------- 插图分发：CeTZ 重绘或原图裁切 ----------
#import "figures.typ": *
#let _fig-img = (
  "4.3": "figures/fig-4-3.png",
  "5.1": "figures/fig-5-1.png",
  "8.2": "figures/fig-8-2.png",
  "5.2": "figures/fig-5-2.png",
  "5.3": "figures/fig-5-3.png",
  "5.4": "figures/fig-5-4.png",
  "5.5": "figures/fig-5-5.png",
  "5.6": "figures/fig-5-6.png",
  "5.7": "figures/fig-5-7.png",
  "5.8": "figures/fig-5-8.png",
  "5.9": "figures/fig-5-9.png",
  "5.10": "figures/fig-5-10.png",
  "5.11": "figures/fig-5-11.png",
  "5.12": "figures/fig-5-12.png",
  "5.13": "figures/fig-5-13.png",
  "5.14": "figures/fig-5-14.png",
  "5.15": "figures/fig-5-15.png",
  "5.16": "figures/fig-5-16.png",
  "5.17": "figures/fig-5-17.png",
  "5.18": "figures/fig-5-18.png",
  "5.19": "figures/fig-5-19.png",
  "7.1": "figures/fig-7-1.png",
  "7.2": "figures/fig-7-2.png",
  "7.3": "figures/fig-7-3.png",
  "8.6": "figures/fig-8-6.png",
  "8.7": "figures/fig-8-7.png",
  "8.8": "figures/fig-8-8.png",
  "8.9": "figures/fig-8-9.png",
  "8.10": "figures/fig-8-10.png",
  "8.11": "figures/fig-8-11.png",
  "8.12": "figures/fig-8-12.png",
  "8.13": "figures/fig-8-13.png",
  "9.1": "figures/fig-9-1.png",
  "9.2": "figures/fig-9-2.png",
  "9.3": "figures/fig-9-3.png",
  "9.4": "figures/fig-9-4.png",
  "9.5": "figures/fig-9-5.png",
  "9.6": "figures/fig-9-6.png",
  "9.7": "figures/fig-9-7.png",
  "9.8": "figures/fig-9-8.png",
  "10.3": "figures/fig-10-3.png",
  "10.5": "figures/fig-10-5.png",
  "10.6": "figures/fig-10-6.png",
  "10.7": "figures/fig-10-7.png",
  "10.8": "figures/fig-10-8.png",
  "10.9": "figures/fig-10-9.png",
  "10.10": "figures/fig-10-10.png",
  "10.11": "figures/fig-10-11.png",
  "10.12": "figures/fig-10-12.png",
  "10.13": "figures/fig-10-13.png",
  "10.14": "figures/fig-10-14.png",
  "11.2": "figures/fig-11-2.png",
  "11.3": "figures/fig-11-3.png",
  "11.4": "figures/fig-11-4.png",
  "12.1": "figures/fig-12-1.png",
  "12.2": "figures/fig-12-2.png",
  "12.3": "figures/fig-12-3.png",
  "12.4": "figures/fig-12-4.png",
  "12.5": "figures/fig-12-5.png",
  "12.6": "figures/fig-12-6.png",
  "12.7": "figures/fig-12-7.png",
  "12.8": "figures/fig-12-8.png",
  "12.9": "figures/fig-12-9.png",
  "12.10": "figures/fig-12-10.png",
  "12.11": "figures/fig-12-11.png",
  "12.12": "figures/fig-12-12.png",
  "12.13": "figures/fig-12-13.png",
  "12.14": "figures/fig-12-14.png",
  "12.15": "figures/fig-12-15.png",
)

#let _fig-width = (
  "9.2": 74%,
  "10.8": 88%,
  "10.14": 62%,
  "8.7": 88%,
  "8.12": 86%,
  "12.13": 76%,
  "12.14": 82%,
)

#let figph(id) = {
  let ce = (
    "1.1": cetz-1-1,
    "2.1": cetz-2-1,
    "2.2": cetz-2-2,
    "4.1": cetz-4-1,
    "4.2": cetz-4-2,
    "8.1": cetz-8-1,

    "8.3": cetz-8-3,
    "8.4": cetz-8-4,
    "8.5": cetz-8-5,
    "10.1": cetz-10-1,
    "10.2": cetz-10-2,
    "10.4": cetz-10-4,
    "11.1": cetz-11-1,
  )
  if id in ce {
    ce.at(id)()
  } else if id in _fig-img {
    let w = _fig-width.at(id, default: 100%)
    image(_fig-img.at(id), width: w, height: 11.2cm, fit: "contain")
  } else {
    text(size: 8pt, fill: luma(150))[图 #id]
  }
}
