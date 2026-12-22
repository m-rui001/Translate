// ============================================================
//  《神经科学基础》中文译本
//  Foundations of Neuroscience — Casey Henley
//  Michigan State University Libraries, 2021（CC BY-NC-SA 4.0）
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 配色
#let c-main = rgb("#1c4566")
#let c-main-d = rgb("#12324d")
#let c-accent = rgb("#2c7f7a")
#let c-accent-l = rgb("#eaf5f3")
#let c-amber = rgb("#a8631a")
#let c-amber-l = rgb("#fbf4e8")
#let c-soft = rgb("#edf3f7")
#let c-soft2 = rgb("#f7fafc")
#let c-line = rgb("#b9cdd8")
#let c-ink = luma(22)
// 下标辅助（章节中写作 G#sub[olf] 等）
#let sub(body) = text(size: 0.68em, baseline: -0.22em, body)

// 统一版式包装器：main.typ 以 `#show: book` 启用
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.1cm, top: 2.25cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 0 {
        set text(size: 7.6pt, fill: luma(130), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[神经科学基础　·　凯西·亨利 著　·　坟头草 译]
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")

  // 一级标题：单元扉页
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 3.4cm, below: 1.5em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
      #align(center)[
        #line(length: 32%, stroke: 1.2pt + c-accent)
        #v(0.9em)
        #text(size: 25pt, fill: c-main-d, it.body)
        #v(0.9em)
        #line(length: 18%, stroke: 1.0pt + c-line)
      ]
    ]
  }
  // 二级标题：章扉页
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    block(above: 1.9cm, below: 1.4em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
      #line(length: 100%, stroke: 2.0pt + c-main)
      #v(0.55em)
      #text(size: 21pt, fill: c-main-d, it.body)
      #v(0.45em)
      #line(length: 24%, stroke: 1.1pt + c-accent)
    ]
  }
  // 三级标题：节
  show heading.where(level: 3): it => block(above: 1.35em, below: 0.55em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 14.4pt, fill: c-main-d, it.body)
    #v(0.22em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  // 四级标题：小节
  show heading.where(level: 4): it => block(above: 1.05em, below: 0.42em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    #text(size: 12.0pt, fill: c-main, it.body)
  ]
  // 五级标题：更小节
  show heading.where(level: 5): it => block(above: 0.9em, below: 0.32em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 11.0pt, fill: c-accent, it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.6pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em)
  show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 9pt)
  body
}

// ---------------- 图注 / 图块 ----------------
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]

// 位图插图（原书图像，紧边界使用，无页眉/英文图注）
#let figimg(num, cap, src, width: 82%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.32em)
  #figcap(num, cap)
]

// CeTZ 矢量重绘插图
#let figcetz(num, cap, body, width: 88%, above: 0.9em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, align(center, body)))
  #v(0.34em)
  #figcap(num, cap)
]

// 以表格/文字排版重绘的图
#let figt(num, cap, body, above: 0.85em, breakable: false) = block(width: 100%, breakable: breakable, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #body
  #v(0.3em)
  #figcap(num, cap)
]

// ---------------- 表格样式 ----------------
#let tstroke = (x, y) => (
  top: if y == 0 { 0.95pt + c-main } else { 0.35pt + luma(205) },
  bottom: if y == 0 { 0.65pt + c-main } else { 0.35pt + luma(205) },
  left: none, right: none,
)
#let tstroke-full = (x, y) => (
  top: if y == 0 { 0.95pt + c-main } else { 0.35pt + luma(208) },
  bottom: if y == 0 { 0.65pt + c-main } else { 0.35pt + luma(208) },
  left: if x == 0 { 0.5pt + luma(190) } else { 0.3pt + luma(220) },
  right: if x == 0 { 0.5pt + luma(190) } else { 0.3pt + luma(220) },
)
#let th(body, size: 8.6pt) = table.cell(fill: c-soft, text(weight: "bold", size: size, fill: c-main-d, body))
#let tc(body, size: 8.6pt) = text(size: size, body)
#let tbz(body, size: 8.5pt) = text(size: size, weight: "bold", fill: c-main-d, body)

#let tabcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
  ]
]
#let tableblock(num, cap, body, breakable: false) = block(width: 100%, breakable: breakable, above: 0.85em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #tabcap(num, cap)
  #v(0.28em)
  #align(center, body)
]
#let tnote(body) = block(width: 96%, above: 0.25em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #text(size: 8.0pt, fill: luma(70), body)
]

// ---------------- 公式块 ----------------
#let formula(body, note: none) = block(width: 100%, above: 0.5em, below: 0.5em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, body)
  #if note != none [ #v(0.15em) #align(center, text(size: 8.6pt, fill: luma(80), note)) ]
]

// ---------------- 示例 / 要点 / 提示框 ----------------
#let example-box(title, body) = block(
  width: 100%, breakable: true, above: 0.9em, below: 0.9em,
  stroke: (left: 2.6pt + c-amber), fill: c-amber-l,
  inset: (left: 12pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
  #set text(size: 9.8pt)
  #text(weight: "bold", size: 10.2pt, fill: c-amber)[#title]
  #v(0.35em)
  #body
]

#let keybox(body) = block(
  width: 100%, breakable: false, above: 0.8em, below: 0.8em,
  fill: c-accent-l, stroke: (left: 2.4pt + c-accent),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 7pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.6pt)
  #body
]

#let keypoint(body) = block(
  width: 100%, breakable: false, above: 0.75em, below: 0.75em,
  fill: c-soft2, stroke: (top: 0.6pt + c-line, bottom: 0.6pt + c-line),
  inset: (x: 10pt, y: 8pt),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.9pt, fill: c-main-d)
  #align(center, body)
]

// ---------------- 列表（grid 两列，避免悬挂错位） ----------------
#let glist(..items, marker: "•") = block(width: 100%, grid(
  columns: (1.15em, 1fr), column-gutter: 0.35em, row-gutter: 0.34em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
))
#let glist2(..items, marker: "◦") = block(width: 100%, grid(
  columns: (1.0em, 1fr), column-gutter: 0.3em, row-gutter: 0.26em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent, size: 9.6pt)[#marker], it)).flatten()
))
#let glist-enum(..items) = block(width: 100%, grid(
  columns: (1.55em, 1fr), column-gutter: 0.35em, row-gutter: 0.34em,
  align: (left + top, left + top),
  ..items.pos().enumerate().map(((i, it)) => (
    text(fill: c-main-d, weight: "bold")[#(i + 1).], it)).flatten()
))
#let glist-enum2(..items) = block(width: 100%, grid(
  columns: (1.2em, 1fr), column-gutter: 0.3em, row-gutter: 0.24em,
  align: (left + top, left + top),
  ..items.pos().enumerate().map(((i, it)) => (
    text(size: 8.8pt, fill: c-main-d)[#(i + 1).], text(size: 9.3pt, it))).flatten()
))
#let qlist(..items) = block(width: 100%, grid(
  columns: (1.7em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em,
  align: (left + top, left + top),
  ..items.pos().enumerate().map(((i, it)) => (
    text(fill: c-main-d, weight: "bold")[#(i + 1).], it)).flatten()
))

// ---------------- 特殊块：要点 / 术语 / 自测 / 动画 / 视频 / 参考文献 ----------------
#let takeaway-box(body) = block(
  width: 100%, breakable: false, above: 0.9em, below: 0.9em,
  fill: c-accent-l, stroke: (left: 2.4pt + c-accent),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 8pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.6pt)
  #text(weight: "bold", size: 10.1pt, fill: c-main-d)[要点回顾]
  #v(0.4em)
  #body
]

#let terms-box(..items) = block(
  width: 100%, breakable: false, above: 0.8em, below: 0.85em,
  stroke: 0.7pt + c-line, fill: c-soft2,
  inset: (x: 10pt, y: 7pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(size: 9.4pt)
  #text(weight: "bold", size: 10.0pt, fill: c-main-d)[重要术语]
  #v(0.35em)
  #grid(columns: (1fr, 1fr), column-gutter: 0.7em, row-gutter: 0.26em,
    ..items.pos().map(it => ([#text(fill: c-accent)[▪] #it])).flatten())
]

#let quiz-box(prompt: none, body) = block(
  width: 100%, breakable: false, above: 0.9em, below: 0.9em,
  fill: c-amber-l, stroke: (left: 2.4pt + c-amber),
  inset: (left: 11pt, right: 10pt, top: 7pt, bottom: 8pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.6pt)
  #text(weight: "bold", size: 10.1pt, fill: c-amber)[自测题]
  #if prompt != none [
    #v(0.22em)
    #text(size: 9.1pt, fill: luma(85))[#prompt]
  ]
  #v(0.4em)
  #body
]

#let animblock(num, cap, url) = block(
  width: 100%, breakable: false, above: 0.7em, below: 0.75em,
  stroke: (left: 2pt + c-accent), fill: c-accent-l,
  inset: (left: 10pt, right: 8pt, top: 5pt, bottom: 6pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
  #set text(size: 9.2pt)
  #text(weight: "bold", fill: c-main-d)[动画 #num]　#cap
  #if url != "" [
    #h(0.3em)#link(url)[#text(size: 8.8pt)[▶ 在线观看]]
  ]
]

#let video-block(title, url) = block(
  width: 100%, breakable: false, above: 0.8em, below: 0.8em,
  stroke: 0.6pt + c-line, fill: c-soft2, inset: (x: 10pt, y: 7pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
  #set text(size: 9.4pt)
  #text(weight: "bold", fill: c-main-d)[视频讲座]　#title \
  #link(url)[#text(size: 9.0pt)[在 YouTube 上观看本章视频讲座 →]]
]

#let refs-box(..items) = block(
  width: 100%, breakable: false, above: 0.9em, below: 0.9em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  #text(weight: "bold", size: 10.0pt, fill: c-main-d)[参考文献]
  #v(0.35em)
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
    align: (right + top, left + top),
    ..items.pos().enumerate().map(((i, it)) => (
      text(size: 8.8pt)[#(i + 1).], text(size: 9.2pt, it))).flatten())
]

// ---------------- 封面 / 扉页 / 版权 / 目录 ----------------
#let cover-page() = page(margin: 0cm, numbering: none, header: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#f4f7f9"), stroke: none))
  #place(top + left, rect(width: 100%, height: 12.4cm, fill: c-main-d, stroke: none))
  #place(top + left, rect(width: 100%, height: 0.42cm, fill: c-accent, stroke: none))
  // 神经元示意装饰
  #place(top + left, dx: 14.6cm, dy: 2.15cm, box(width: 3.9cm, height: 3.9cm)[
    #import "@preview/cetz:0.5.3": canvas, draw
    #canvas({
      import draw: *
      // 树突分支
      line((-1.45, 0.55), (-0.7, 0.15), stroke: (paint: rgb("#8fc9bd"), thickness: 1.6pt))
      line((-1.35, -0.25), (-0.7, 0.15), stroke: (paint: rgb("#8fc9bd"), thickness: 1.4pt))
      line((-1.35, 1.0), (-0.7, 0.15), stroke: (paint: rgb("#8fc9bd"), thickness: 1.1pt))
      line((-1.1, 0.9), (-1.3, 1.2), stroke: (paint: rgb("#8fc9bd"), thickness: 0.9pt))
      // 胞体
      circle((-0.35, 0.1), radius: 0.42, fill: rgb("#2f8f7f"), stroke: none)
      circle((-0.35, 0.1), radius: 0.15, fill: rgb("#d6e9ee"), stroke: none)
      // 轴突与髓鞘
      line((-0.05, 0.0), (0.35, -0.15), stroke: (paint: rgb("#f2b872"), thickness: 2.2pt))
      line((0.55, -0.22), (1.02, -0.42), stroke: (paint: rgb("#f2b872"), thickness: 2.2pt))
      line((1.22, -0.5), (1.65, -0.68), stroke: (paint: rgb("#8fc9bd"), thickness: 1.5pt))
      // 末梢
      line((1.65, -0.68), (1.9, -0.5), stroke: (paint: rgb("#8fc9bd"), thickness: 1.2pt))
      line((1.65, -0.68), (1.92, -0.85), stroke: (paint: rgb("#8fc9bd"), thickness: 1.2pt))
      // 信号点
      circle((0.25, -0.1), radius: 0.07, fill: rgb("#f2b872"), stroke: none)
      circle((0.8, -0.34), radius: 0.07, fill: rgb("#f2b872"), stroke: none)
    })
  ])
  #place(top + left, dx: 1.85cm, dy: 1.55cm, box(width: 12cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
    #text(size: 8.6pt, fill: rgb("#cfe3e9"), font: "Times New Roman")[
      MICHIGAN STATE UNIVERSITY LIBRARIES　·　OPEN TEXTBOOK
    ]
  ])
  #place(top + left, dx: 1.85cm, dy: 4.15cm, box(width: 14.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 40pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[神经科学基础]
    #v(0.55em)
    #text(size: 16pt, fill: rgb("#d6e9ee"), font: "Times New Roman")[Foundations of Neuroscience]
    #v(0.9em)
    #line(length: 24%, stroke: 1.2pt + rgb("#7fc1b4"))
  ])
  #place(top + left, dx: 1.85cm, dy: 13.7cm, box(width: 15.5cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #text(size: 15pt, weight: "bold", fill: c-main-d)[凯西·亨利　著]
    #v(0.35em)
    #text(size: 10pt, fill: luma(85), font: "Times New Roman")[Casey L. Henley]
    #v(1.15em)
    #text(size: 12.5pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.85cm, dy: -1.75cm, box(width: 16cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 8.6pt, fill: luma(95))[
      密歇根州立大学图书馆（Michigan State University Libraries）2021 年版中文全译本\
      原作以 CC BY-NC-SA 4.0 许可发布；本译本依同一许可发布，署名原作者与译者
    ]
  ])
]

#let title-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.4cm)
  #align(center)[
    #text(size: 25pt, weight: "bold", fill: c-main-d)[神经科学基础]
    #v(0.65em)
    #text(size: 12.5pt, font: "Times New Roman", style: "italic", fill: luma(60))[Foundations of Neuroscience]
    #v(1.6em)
    #text(size: 12pt)[凯西·亨利（Casey L. Henley）　著]
    #v(0.45em)
    #text(size: 11.5pt)[坟头草　译]
  ]
  #v(1.2cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
      #text(size: 9.4pt, fill: luma(60))[
        本书面向初学神经科学的本科生，以短小精悍、聚焦单一概念的章节，系统介绍神经元的结构与功能、离子运动与膜电位、动作电位、突触传递与神经递质、神经系统解剖、感觉系统、运动系统、神经内分泌系统与行为神经科学。全书配有大量插图、动画与章末自测题，并附全书术语表与图像详细替代文本，适合作为神经生物学入门课程的开放教材。
      ]
    ]
  ]
  #v(1.0cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.8pt, fill: luma(72))[
        原作信息：Henley, Casey L. (2021). *Foundations of Neuroscience*. East Lansing: Michigan State University Libraries. \
        在线版本：https://openbooks.lib.msu.edu/neuroscience/ \
        原作许可：Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International（CC BY-NC-SA 4.0）。\
        封面与正文神经元示意由本译本以 CeTZ 绘制；其余插图来自原书。
      ]
    ]
  ]
]

#let copyright-page() = page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #v(1.2cm)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[版权与许可]
  #v(0.5em)
  #text(size: 9.3pt)[
    © Casey Henley, 2021. *Foundations of Neuroscience* 依 Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License（CC BY-NC-SA 4.0）许可发布，另有注明者除外。中文译本 © 坟头草，依同一许可发布。
  ]
  #v(0.55em)
  #text(size: 9.3pt)[
    您可以自由地：*共享*——以任何媒介或格式复制并分发本材料；*改编*——重新混合、转换并基于本材料进行创作。但须遵守以下条款：*署名*——适当署名、提供许可链接并说明是否作出修改；*非商业性使用*——不得将本材料用于主要意图为商业利益或金钱报酬的用途；*相同方式共享*——如对本材料进行重新混合、转换或创作，须以与原作相同的许可分发贡献；*不得增加额外限制*——不得通过法律条款或技术措施限制他人行使许可允许的权利。
  ]
  #v(0.45em)
  #text(size: 8.8pt, fill: luma(70))[许可全文：https://creativecommons.org/licenses/by-nc-sa/4.0/]
  #v(0.8em)
  #text(size: 13pt, weight: "bold", fill: c-main-d)[出版与引用]
  #v(0.45em)
  #text(size: 9.2pt)[
    原作出版者：密歇根州立大学图书馆（Michigan State University Libraries），East Lansing, Michigan。本书为开放教育资源的印刷/PDF 版本，在线版本可免费访问。原作在线第二版在初版基础上增补了胶质细胞、本体感觉、听觉、前庭系统、嗅觉、小脑等章节，并扩充了行为神经科学部分；本译本依据在线第二版译出。
  ]
  #v(0.45em)
  #text(size: 9.2pt)[
    建议引用：Henley, Casey L. (2021). *Foundations of Neuroscience*. East Lansing: Michigan State University Libraries. https://openbooks.lib.msu.edu/neuroscience/ 。中文译本建议引用：亨利，凯西：《神经科学基础》，坟头草译，2026。
  ]
  #v(0.45em)
  #text(size: 9.2pt)[
    插图说明：除正文另有注明外，原书插图由 Casey L. Henley 为本书绘制，依 CC BY-NC-SA 4.0 许可使用；各图英文原始标注保留于位图中。本译本对若干关键示意图以 CeTZ 重绘并译为中文。图像详细替代文本见第八单元。
  ]
  #v(0.45em)
  #text(size: 9.2pt)[
    原作说明：原书在编写过程中使用 AI 工具（ChatGPT、Gemini、Claude）生成图像与视频的替代文本、自测题与反馈及术语表；详情见前置部分“教材信息”。
  ]
  #v(0.45em)
  #text(size: 9.2pt)[
    致谢与土地承认：原书由密歇根州立大学出版。密歇根州立大学位于阿尼什纳比（Anishinaabeg）——奥吉布瓦（Ojibwe）、奥达瓦（Odawa）与波塔瓦托米（Potawatomi）三火同盟——的祖传、传统与当代土地上。更多内容见前置部分“教材信息”。
  ]
]

#let toc-page() = {
  set page(numbering: "i", header: none)
  counter(page).update(1)
  show outline.entry.where(level: 1): set text(size: 11.2pt, weight: "bold", fill: c-main-d)
  show outline.entry.where(level: 2): set text(size: 10.1pt)
  block(above: 0.6cm, below: 1.1em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #text(size: 22pt, weight: "bold", fill: c-main-d)[目　录]
    #v(0.35em)
    #line(length: 100%, stroke: 1.6pt + c-main)
  ]
  outline(title: none, depth: 2)
}
