// ============================================================
// 练习题图(p717 第 1 题)-- S 交互式数据分析环境界面线框
// 窗口:S - An Interactive Environment for Data Analysis;顶部 HELP /
// NEW TEXT PAGE 按钮;三栏(目录 Table of Contents、Word lookup、Page of text)
// 与底部按钮、查找状态文字;右侧为"Search Completion Time (Min.)"标签。
// 原图:figures/fig_ex_p717_1.png(844×530 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 844
#let H = 530
#let wcm = 15
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let sans = ("Arial", "Liberation Sans", "Noto Sans SC")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#let mono = ("Courier New", "Liberation Mono", "DejaVu Sans Mono")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: sans, lang: "en", size: 5pt)

// 小字文本(默认左对齐)
#let T(x, y, body, size: 5pt, anchor: "west", bold: false, font: sans) = {
  draw.content(P(x, y), anchor: anchor,
    text(font: font, size: size, weight: if bold { "bold" } else { "regular" }, body))
}
// 按钮小框(带居中文字)
#let btn(x0, y0, x1, y1, label, size: 5.6pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center",
    text(size: size, weight: "bold", label))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 窗口外框(灰色底) =================
  draw.rect(P(4, 6), P(636, 524), fill: rgb("#ededed"), stroke: (paint: ink, thickness: 1.6pt))
  // 顶栏与按钮
  btn(112, 38, 158, 52, [HELP], size: 3.4pt)
  btn(238, 38, 330, 52, [NEW TEXT PAGE], size: 3.4pt)
  T(110, 24, [S – An Interactive Environment for Data Analysis], size: 6.8pt, font: mono, bold: true)

  // ================= 三个面板 =================
  // ---- 左:Table of Contents ----
  draw.rect(P(26, 62), P(272, 404), fill: white, stroke: (paint: ink, thickness: 1.1pt))
  T(148, 80, [Table of Contents], size: 4.6pt, anchor: "center", font: mono, bold: true)
  draw.line(P(250, 68), P(250, 252), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(258, 68), P(258, 252), stroke: (paint: ink, thickness: 0.8pt))
  let toc = (
    ("*Preface", 0), ("*Chapter 1 – How to Best the Lottery", 0),
    ("*Chapter 2 – Tutorial: Introduction to S", 0),
    ("*Chapter 3 – Basic Use of S", 0),
    ("3.1 Basic Concepts: Expressions and", 0), ("     Data", 0),
    ("3.2 Getting Started", 0), ("3.3 The Language", 0),
    ("3.4 Using S", 0), ("3.5 The Fundamentals", 0),
    ("3.6 Graphics", 0), ("3.7 A Case Study", 0),
    ("*Chapter 4 – Tutorial: Methods in S", 0),
    ("*Chapter 5 – Advanced Use of S", 0),
    ("*Chapter 6 – The S Macro Processor", 0),
    ("*Chapter 7 – Data Analysis in S", 0),
    ("*Chapter 8 – Presentation: Graphics and", 0), ("     Reports", 0),
    ("*Appendices: Function and Macro", 0), ("     Documentation", 0),
  )
  for (i, (s, _)) in toc.enumerate() {
    T(44, 96 + i * 13.5, s, size: 2.9pt, font: mono, bold: s.starts-with("*"))
  }
  // 目录下方按钮
  btn(28, 410, 78, 424, [Expand], size: 3.2pt)
  btn(84, 410, 134, 424, [Collapse], size: 3.2pt)
  btn(142, 410, 194, 424, [Find word], size: 3.2pt)
  btn(200, 410, 268, 424, [Move focus], size: 3.2pt)
  T(28, 432, [Distribution of word(s) data, structure, expression], size: 3.4pt)

  // ---- 中:Word lookup ----
  draw.rect(P(278, 62), P(398, 404), fill: white, stroke: (paint: ink, thickness: 1.1pt))
  T(338, 80, [Word lookup], size: 4.6pt, anchor: "center", font: mono, bold: true)
  T(288, 96, [data structure], size: 3.4pt, font: mono)
  draw.rect(P(300, 106), P(388, 118), fill: rgb("#dddddd"), stroke: (paint: ink, thickness: 0.8pt))
  T(344, 112, [data structure], size: 3.4pt, anchor: "center", font: mono)
  // 下方空白区(滚动条示意线)
  draw.line(P(288, 126), P(288, 340), stroke: (paint: rgb("#888888"), thickness: 0.7pt))
  draw.line(P(388, 126), P(388, 340), stroke: (paint: rgb("#888888"), thickness: 0.7pt))
  draw.rect(P(384, 150), P(392, 210), fill: rgb("#dddddd"), stroke: (paint: ink, thickness: 0.7pt))
  T(286, 470, [occurrences of: data], size: 3.2pt)
  T(286, 482, [structure, expression], size: 3.2pt)
  btn(300, 438, 366, 452, [Enter word], size: 3.2pt)

  // ---- 右:Page of text ----
  draw.rect(P(402, 62), P(628, 404), fill: white, stroke: (paint: ink, thickness: 1.1pt))
  T(515, 78, [Page of text], size: 4.6pt, anchor: "center", font: mono, bold: true)
  T(428, 92, [Chapter 3 – Basic Use of S], size: 3.4pt, font: mono, bold: true)
  T(428, 102, [3.1 Basic Concepts: Expressions and Data], size: 3.2pt, font: mono)
  // 正文示意(首段 + 加粗词 + 第二段)
  let para1 = (
    "S is an interactive environment for data analysis",
    "and graphics. S is organized into libraries and",
    "supplied as an executable module. The current",
    "S environment... S is a vector. S is a matrix.",
    "S is a list. Most objects can be changed by",
    "giving expressions. S can be used interactively",
    "and as a programming language.",
  )
  for (i, s) in para1.enumerate() {
    T(418, 116 + i * 6.8, s, size: 2.7pt, font: mono)
  }
  let para2 = (
    "S is a vector, that is, a",
    "sequence of data values of any type,",
    "usually numeric. S is a matrix,",
    "an unordered variety of other S objects.",
    "S objects can be built up from vectors.",
    "Fundamental to the philosophy of S is",
    "the uniformity of expressions and",
    "statements. The value of any",
    "expression, however complicated,",
    "is a S object. S includes facilities",
    "for matrices, arrays and time-series.",
    "S also has facilities for statistical",
    "analysis, graphics and data",
    "management. Three of these are",
    "recognized by many functions in S:",
    "for example, matrices, arrays and",
    "time-series.",
    "S is a case sensitive language:",
    "corresponding upper- and lower-case",
    "characters are distinguished, both",
    "in names of functions and datasets.",
    "This uniformity leads to flexible,",
    "general data analysis.",
  )
  for (i, s) in para2.enumerate() {
    T(418, 172 + i * 6.8, s, size: 2.7pt, font: mono)
  }
  // 正文右侧滚动条
  draw.line(P(612, 118), P(612, 380), stroke: (paint: rgb("#888888"), thickness: 0.7pt))
  // 面板底部按钮
  btn(404, 436, 460, 450, [Find word], size: 3.0pt)
  btn(468, 436, 532, 450, [Find section], size: 3.0pt)
  btn(540, 436, 578, 450, [Page], size: 3.0pt)
  btn(586, 436, 622, 450, [Remove], size: 3.0pt)
  T(404, 462, [(Looking for word(s): data, structure, expression], size: 2.4pt, font: mono)
  // 左下说明文字框
  draw.rect(P(18, 444), P(272, 514), fill: white, stroke: (paint: ink, thickness: 1.1pt))
  let note = (
    "Find the section discussing",
    "the basic data types that make up",
    "the simple interpretation... data,",
    "structure, expression: a data structure,",
    "complicated, is a data structure.",
  )
  for (i, s) in note.enumerate() {
    T(26, 456 + i * 8.2, s, size: 2.9pt, font: mono)
  }

  // ================= 右侧大标签 =================
  draw.content(P(742, 150), anchor: "center", text(font: serif, size: 10.5pt)[Search])
  draw.content(P(742, 178), anchor: "center", text(font: serif, size: 10.5pt)[Completion])
  draw.content(P(742, 206), anchor: "center", text(font: serif, size: 10.5pt)[Time])
  draw.content(P(742, 234), anchor: "center", text(font: serif, size: 10.5pt)[(Min.)])
}, length: 1cm)
