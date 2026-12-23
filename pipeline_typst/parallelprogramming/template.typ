#import "@preview/cetz:0.5.3": canvas, draw

// ============================================================
//  《面向科学与工程的并行编程》中文译本 —— 统一版式
//  Victor Eijkhout, The Art of HPC, Volume 2
//  Parallel Programming in MPI and OpenMP (2nd ed., 2022+; CC BY 4.0)
// ============================================================

#let accent = rgb("#12355b")
#let accent2 = rgb("#2a6b8f")
#let accent3 = rgb("#c8562b")
#let ink-soft = luma(92)
#let rule-gray = luma(175)
#let code-bg = rgb("#f6f7f9")
#let note-bg = rgb("#f2f7fb")

#let book-title = "面向科学与工程的并行编程"
#let book-title-en = "Parallel Programming in MPI and OpenMP"
#let series-title = "The Art of HPC · 第 2 卷"

// ---------- 封面 ----------
#let cover-page() = page(numbering: none, margin: 0pt)[
  #block(width: 100%, height: 297mm, fill: white)[
    // 左侧深蓝书脊
    #place(top + left, rect(width: 68mm, height: 297mm, fill: accent, stroke: none))
    #place(top + left, dx: 9mm, dy: 26mm, block(width: 50mm)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.95em)
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 18pt, weight: "bold", fill: white)[面向科学与工程]
      #v(0.25em)
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 28pt, weight: "bold", fill: white)[并行编程]
      #v(0.9em)
      #line(length: 24mm, stroke: 1.4pt + rgb("#e9b872"))
      #v(0.8em)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, fill: rgb("#dbe9f5"))[Parallel Programming in MPI and OpenMP]
      #v(0.4em)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, fill: rgb("#bcd3e7"))[The Art of HPC · Volume 2]
    ])
    #place(bottom + left, dx: 9mm, dy: -24mm, block(width: 50mm)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.9em)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 10.5pt, fill: white)[维克托·艾克豪特　著]
      #v(0.25em)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, fill: rgb("#bcd3e7"))[Victor Eijkhout]
      #v(0.9em)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 10pt, fill: white)[坟头草　译]
    ])
    // 右侧主视觉
    #place(top + right, dx: -16mm, dy: 20mm, block(width: 116mm)[
      #set par(first-line-indent: 0pt, justify: false)
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, fill: luma(85), tracking: 0.4pt)[TEXAS ADVANCED COMPUTING CENTER · 2022+]
      #v(0.4em)
      #text(font: ("Times New Roman", "Noto Serif SC"), size: 8.8pt, fill: luma(110))[CC BY 4.0 · 持续更新版]
    ])
    #place(top + right, dx: -24mm, dy: 64mm, block(width: 104mm, height: 110mm)[
      #align(center + horizon)[
        #canvas(length: 1cm, {
          import draw: *
          // 外框
          rect((-4.7, -5.4), (4.7, 5.4), radius: 0.18, fill: rgb("#f7fafc"), stroke: (paint: accent2.lighten(35%), thickness: 0.9pt))
          // MPI 进程网格
          let xs = (-3.6, -1.8, 0.0, 1.8, 3.6)
          let ys = (-3.4, -1.7, 0.0, 1.7, 3.4)
          for y in ys {
            line((-4.0, y), (4.0, y), stroke: (paint: accent2.lighten(55%), thickness: 0.7pt, dash: "dashed"))
          }
          for x in xs {
            line((x, -3.9), (x, 3.9), stroke: (paint: accent2.lighten(55%), thickness: 0.7pt, dash: "dashed"))
          }
          for x in xs {
            for y in ys {
              circle((x, y), radius: 0.25, fill: white, stroke: (paint: accent2, thickness: 1.1pt))
              circle((x, y), radius: 0.08, fill: accent2)
            }
          }
          // 高亮一次归约路径
          let hi = ((-1.8, 3.4), (0.0, 1.7), (1.8, 0.0), (3.6, -1.7))
          for (a, b) in ((hi.at(0), hi.at(1)), (hi.at(1), hi.at(2)), (hi.at(2), hi.at(3))) {
            line(a, b, stroke: (paint: accent3, thickness: 1.8pt), mark: (end: "stealth", fill: accent3))
          }
          for p in hi {
            circle(p, radius: 0.3, fill: accent3.lighten(20%), stroke: (paint: accent3, thickness: 1pt))
          }
          // 顶部共享内存线程
          for (dx, dy) in ((-0.8, 4.45), (-0.3, 4.67), (0.3, 4.67), (0.8, 4.45)) {
            circle((dx, dy), radius: 0.16, fill: accent, stroke: none)
          }
          content((0, 4.55), text(size: 7.5pt, fill: accent)[共享内存线程], anchor: "south")
        })
      ]
    ])
    // 底部右侧
    #place(bottom + right, dx: -18mm, dy: -22mm, block(width: 116mm)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.9em)
      #align(right)[
        #text(font: ("Noto Sans SC", "Times New Roman"), size: 12pt, fill: luma(55))[MPI · OpenMP · PETSc · CUDA · Kokkos · SYCL]
        #v(0.35em)
        #text(font: ("Times New Roman", "Noto Serif SC"), size: 8.6pt, fill: luma(110))[中译本依据作者持续更新版译出]
      ]
    ])
  ]
]

// ---------- 扉页 ----------
#let title-page() = {
  page(numbering: none)[
    #set par(first-line-indent: 0pt)
    #v(24mm)
    #align(center)[
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 27pt, weight: "bold", fill: accent)[面向科学与工程的并行编程]
      #v(0.55em)
      #text(font: "Times New Roman", size: 14pt, fill: luma(65))[Parallel Programming in MPI and OpenMP]
      #v(0.35em)
      #text(font: "Times New Roman", size: 11pt, fill: luma(95))[The Art of HPC, Volume 2]
      #v(1.6em)
      #line(length: 38%, stroke: 1pt + accent2)
      #v(1.4em)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 13pt)[维克托·艾克豪特　著]
      #v(0.35em)
      #text(font: "Times New Roman", size: 10pt, fill: luma(90))[Victor Eijkhout]
      #v(0.9em)
      #text(font: ("Noto Serif SC", "Times New Roman"), size: 12pt)[坟头草　译]
      #v(2.2em)
      #block(width: 82%, inset: (x: 14pt, y: 10pt), stroke: (left: 1.3pt + accent2))[
        #set par(first-line-indent: 0pt, leading: 0.78em)
        #text(size: 9.3pt, fill: luma(70))[
          本书根据 Victor Eijkhout 所著 *Parallel Programming in MPI and OpenMP*（The Art of HPC, Volume 2，第 2 版，2022 年及持续更新版，Texas Advanced Computing Center）译出。原著以 Creative Commons Attribution 4.0 International（CC BY 4.0）许可发布。
        ]
      ]
    ]
    #v(1fr)
    #align(center)[
      #text(size: 9pt, fill: luma(115))[2026]
    ]
  ]
}

// ---------- 版权与版本说明 ----------
#let copyright-page() = {
  page(numbering: "i", margin: (x: 22mm, y: 23mm))[
    #set par(first-line-indent: 0pt)
    #v(12mm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 14pt, weight: "bold", fill: accent)[图书信息与版权说明]
    #v(2.5mm)
    #line(length: 100%, stroke: 0.6pt + rule-gray)
    #v(5mm)
    #set text(size: 9.4pt)
    #grid(columns: (auto, 1fr), column-gutter: 1.1em, row-gutter: 0.55em,
      [原书名], [Parallel Programming in MPI and OpenMP: The Art of HPC, Volume 2],
      [作者], [Victor Eijkhout（维克托·艾克豪特）],
      [版本], [第 2 版，2022 年；持续更新版（本译本依据 2026 年 PDF 版本译出）],
      [出版], [Texas Advanced Computing Center, The University of Texas at Austin],
      [电子版], [https://theartofhpc.com/pcse.html],
      [许可], [Creative Commons Attribution 4.0 International（CC BY 4.0）],
      [中译书名], [面向科学与工程的并行编程],
      [译者], [坟头草],
      [排版], [Typst 0.15.1],
    )
    #v(7mm)
    #set par(first-line-indent: (amount: 2em, all: true), leading: 0.84em, justify: true)
    #text(size: 9.4pt)[
      本书是 Victor Eijkhout 所著《The Art of HPC》系列第二卷的中文全译本。原著以 CC BY 4.0 许可发布，允许在署名原著作者的前提下自由复制、分发、改编与再发布。中译本依据原著持续更新版本译出，保留原著全部章节、专题、示例代码、图、表、习题与参考文献；书中的 C、C++、Fortran、Python 代码示例保持原语言语法，术语首次出现时附注英文原文。原著作者与 Texas Advanced Computing Center 不对中译文中的错误负责，翻译与排版中的疏漏由译者承担。
    ]
    #v(3mm)
    #text(size: 9.4pt)[
      原著中的硬件照片、性能曲线与部分数据图沿用原作者提供的素材，并在图注中说明；示意图、体系结构图与流程图依据原著重绘为中文标注。Mandelbrot 集等示例项目由课程教学材料整理而成，练习题保留原有编号与参考答案提示。
    ]
    #v(1fr)
    #align(center)[#text(size: 8.6pt, fill: luma(115))[Typst 0.15.1 排版　·　坟头草 译]]
  ]
}

// ---------- 目录 ----------
#let toc-page() = {
  page(numbering: "i", margin: (inside: 2.0cm, outside: 1.8cm, top: 2.0cm, bottom: 1.9cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center)[
      #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目　　录]
    ]
    #v(0.9em)
    #show outline.entry: set text(size: 9.5pt)
    #outline(title: none, depth: 2, indent: auto)
  ]
}

// ---------- 部分扉页 ----------
#let part-page(num-zh, title-zh, title-en, blurb: none) = {
  pagebreak(weak: true)
  page(numbering: none, margin: (x: 2.4cm, y: 2.4cm))[
    #set par(first-line-indent: 0pt, justify: false)
    #v(40mm)
    #heading(level: 1, numbering: none, outlined: true, bookmarked: true)[#num-zh　#title-zh]
    #v(0.9em)
    #line(length: 40%, stroke: 1.1pt + accent2)
    #v(0.8em)
    #text(font: "Times New Roman", size: 14pt, fill: luma(80))[#title-en]
    #if blurb != none [#v(1.2em) #blurb]
    #v(1fr)
  ]
}

// ---------- 章标题 ----------
#let chapter-head(num, title-zh, title-en) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[第 #num 章　#title-zh]
  v(-0.35em)
  block(below: 1.1em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(font: "Times New Roman", size: 10pt, fill: luma(112), tracking: 0.25pt)[#title-en]
    #v(0.35em)
    #line(length: 100%, stroke: 0.9pt + accent2)
  ]
}

// 节 / 小节 / 小小节
#let sec(num, title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true)[#num　#title]
#let subsec(num, title) = heading(level: 3, numbering: none, outlined: true, bookmarked: false)[#num　#title]
#let subsubsec(num, title) = heading(level: 4, numbering: none, outlined: false, bookmarked: false)[#num　#title]

// ---------- 列表 ----------
#let b-list(body) = list(marker: [•], body)

// ---------- 提示 / 备注框 ----------
#let notebox(kind, title, body) = {
  let col = if kind == "remark" { rgb("#8a5a00") } else if kind == "impl" { rgb("#6b4c8a") } else { accent2 }
  let bg = if kind == "remark" { rgb("#fbf6ec") } else if kind == "impl" { rgb("#f6f1fb") } else { rgb("#f2f7fb") }
  let label = if kind == "remark" { "备注" } else if kind == "impl" { "实现说明" } else { kind }
  block(width: 100%, breakable: true, fill: bg, stroke: (left: 2.2pt + col),
    inset: (left: 10pt, right: 9pt, top: 6pt, bottom: 6pt), radius: 1.5pt, above: 0.75em, below: 0.75em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.55em)
    #set text(size: 9.4pt)
    #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.2pt, fill: col)[#label#if title != none and title != "" [：#title]]
    #h(0.4em)
    #body
  ]
}

#let remark-box(body, title: none) = notebox("remark", title, body)
#let impl-box(body) = notebox("impl", none, body)

// ---------- 习题框 ----------
#let ex-box(num, body, kind: "习题") = {
  block(width: 100%, breakable: true, fill: rgb("#f3f9f3"), stroke: (left: 2.2pt + rgb("#3f7d4e")),
    inset: (left: 10pt, right: 9pt, top: 6pt, bottom: 6pt), radius: 1.5pt, above: 0.7em, below: 0.7em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.55em)
    #set text(size: 9.6pt)
    #text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 9.3pt, fill: rgb("#2f633c"))[#kind #num]
    #h(0.6em)
    #body
  ]
}
#let exercise-box(num, body) = ex-box(num, body, kind: "习题")
#let review-box(num, body) = ex-box(num, body, kind: "复习题")

// ---------- 代码块样式 ----------
#let code-style(body) = {
  block(width: 100%, breakable: true, fill: code-bg, stroke: (left: 1.8pt + luma(185)),
    inset: (left: 8pt, right: 6pt, top: 4.5pt, bottom: 4.5pt), radius: 1pt, above: 0.55em, below: 0.55em)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em, spacing: 0.5em)
    #set text(font: ("Consolas", "DejaVu Sans Mono", "Noto Sans SC"), size: 7.85pt)
    #body
  ]
}

// ---------- 图 / 表 ----------
#let figbox(num, content, caption) = {
  block(width: 100%, breakable: false, above: 0.8em, below: 0.8em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, content)
    #v(0.35em)
    #block(width: 90%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.1pt)
      #align(center)[#text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold", size: 8.8pt)[图 #num]　#caption]
    ]
  ]
}

#let tabbox(num, caption, body) = {
  block(width: 100%, breakable: false, above: 0.8em, below: 0.8em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, body)
    #v(0.3em)
    #block(width: 90%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #set text(size: 9.1pt)
      #align(center)[#text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold", size: 8.8pt)[表 #num]　#caption]
    ]
  ]
}

// ---------- 参考文献条目 ----------
#let ref-item(n, body) = {
  block(above: 0.28em, below: 0.28em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.4em)
    #set text(size: 9.15pt)
    #grid(columns: (2.0em, 1fr), column-gutter: 0.25em,
      text(fill: accent2, weight: "bold")[[#n]],
      body)
  ]
}

// ---------- 索引条目 ----------
#let idx-entry(term, pages) = {
  block(above: 0.12em, below: 0.12em, width: 100%)[
    #set par(first-line-indent: 0pt, leading: 0.68em)
    #set text(size: 8.8pt)
    #grid(columns: (auto, 1fr), column-gutter: 0.4em, term, text(fill: luma(115))[#pages])
  ]
}

// ---------- 正文主函数 ----------
#let book(body) = {
  set document(title: "面向科学与工程的并行编程", author: "维克托·艾克豪特（Victor Eijkhout）著；坟头草 译")
  set page(paper: "a4", margin: (inside: 2.15cm, outside: 1.95cm, top: 2.15cm, bottom: 2.0cm),
    numbering: "1", number-align: center)
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.3pt,
    lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.84em, spacing: 0.85em,
    first-line-indent: (amount: 2em, all: true))
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set block(sticky: true)
  show heading.where(level: 1): it => block(above: 0.15em, below: 0.9em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 19pt, fill: accent, it)
  ]
  show heading.where(level: 2): it => block(above: 1.15em, below: 0.55em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 12.8pt, fill: accent2, it)
  ]
  show heading.where(level: 3): it => block(above: 0.95em, below: 0.42em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 11pt, fill: accent2, it)
  ]
  show heading.where(level: 4): it => block(above: 0.8em, below: 0.35em, width: 100%)[
    #set par(first-line-indent: 0pt)
    #text(size: 10.2pt, fill: ink-soft, it)
  ]
  set math.equation(numbering: none)
  show math.equation: set text(font: ("New Computer Modern Math", "Noto Serif SC"))
  show raw: set text(font: ("Consolas", "DejaVu Sans Mono", "Noto Serif SC"))
  show raw.where(block: true): it => code-style(it)
  show raw.where(block: false): it => box(baseline: -0.08em, text(fill: rgb("#7a2e1f"), it))
  set list(indent: 0.6em, body-indent: 0.55em, spacing: 0.52em)
  set enum(indent: 0.6em, body-indent: 0.55em, spacing: 0.52em)
  set quote(block: true)
  set footnote.entry(separator: line(length: 30%, stroke: 0.4pt + rule-gray))
  show footnote.entry: set text(size: 8.4pt)
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let cur = here().page()
      let onpage = query(heading.where(level: 1)).filter(h => h.location().page() == cur)
      let before = query(heading.where(level: 1).before(here()))
      let hs = if onpage.len() > 0 { onpage } else { before }
      let ht = if hs.len() > 0 { hs.last().body } else { [] }
      set text(font: ("Noto Sans SC", "Times New Roman", "Noto Serif SC"), size: 7.8pt, fill: luma(110))
      grid(columns: (1fr, auto),
        align(left)[面向科学与工程的并行编程],
        align(right)[#ht])
      v(-3pt)
      line(length: 100%, stroke: 0.35pt + rule-gray)
    }
  })
  body
}
