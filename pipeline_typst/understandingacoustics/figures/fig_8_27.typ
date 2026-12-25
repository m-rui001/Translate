// =====================================================================
// 图 8.27 —— 500 ml 烧瓶（Helmholtz 共振器）模型树详情界面（含 A–F 结果列）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_27.png（1120×1004 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1120
#let Hp = 1004
#let Wc = 15
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Courier New", "Consolas"), size: 7.4pt, lang: "en")

#let ink = luma(15)
#let purple = rgb("#8d8dc4")
#let blue = rgb("#1a2a9a")
#let red = rgb("#c02020")
#let yellow = rgb("#ffff5a")

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  let lh = 32
  let y(n) = 27 + (n - 1) * lh    // n 为 1-based 行号

  // 标题（顶部略被裁切）
  draw.content(P(55, 14), text(size: 8.5pt)[Flask 500 ml Boiling Flask (Helmholtz resonator)], anchor: "west")

  // 行号与小方框标记
  for n in range(1, 31) {
    draw.content(P(26, y(n)), text(size: 6.5pt, fill: luma(90))[#n], anchor: "east")
  }
  for n in (2, 12, 19, 26) {
    draw.rect(P(34, y(n) - 7), P(48, y(n) + 8), stroke: 0.6pt + ink, fill: white)
    draw.line(P(38, y(n)), P(44, y(n)), stroke: 0.6pt + ink)
  }
  // 紫色分区条
  for n in (2, 12, 19, 26) {
    draw.rect(P(54, y(n) - 16), P(1114, y(n) + 15), fill: purple, stroke: none)
  }
  // 黄色 Guess / Targ 高亮
  for n in (4, 8, 27, 28) {
    draw.rect(P(60, y(n) - 15), P(126, y(n) + 13), fill: yellow, stroke: none)
  }
  for n in (4, 8) {
    draw.content(P(68, y(n)), text(size: 7.4pt, fill: red)[猜想], anchor: "west")
  }
  for n in (27, 28) {
    draw.content(P(68, y(n)), text(size: 7.4pt, fill: red)[目标], anchor: "west")
  }

  // 左侧正文（行号与文本）
  let rows = (
    (2, 70, "0 BEGIN       起点"),
    (3, 220, "1.0133E+05 a 平均声压 Pa"),
    (4, 272, "241.73 b 频率   Hz"),
    (5, 272, "295.65 c 起始温度   K"),
    (6, 272, "1.0000 d |p|    Pa"),
    (7, 272, "0.0000 e Ph(p)  deg"),
    (8, 250, "4.0777E-04 f |U|    m^3/s"),
    (9, 272, "0.0000 g Ph(U)  deg"),
    (10, 70, "可选参数"),
    (11, 70, "空气           气体类型"),
    (12, 70, "1 DUCT        颈部"),
    (13, 224, "4.9090E-04 a 面积   m^2"),
    (14, 224, "7.8540E-02 b 周长  m"),
    (15, 224, "4.9200E-02 c 长度 m"),
    (16, 70, "主从链接"),
    (17, 70, "可选参数"),
    (18, 70, "理想         固体类型"),
    (19, 70, "2 COMPLIANCE 500 ml 球体"),
    (20, 224, "2.9974E-02 a 表面积 m^2"),
    (21, 224, "5.0000E-04 b 体积 m^3"),
    (22, 70, "主从链接"),
    (25, 70, "理想         固体类型"),
    (26, 70, "3 HARDEND     终点"),
    (27, 240, "0.0000 a R(1/z)"),
    (28, 240, "0.0000 b I(1/z)"),
  )
  for (n, x, txt) in rows {
    let col = if n in (2, 12, 19, 26) { blue } else { ink }
    draw.content(P(x, y(n)), text(size: 7.4pt, fill: col)[#txt], anchor: "west")
  }

  // 右侧结果列 A–F
  let right = (
    "74.355 A |p|     Pa",
    "-89.898 B Ph(p)  deg",
    "3.9806E-04 C |U|   m^3/s",
    "-1.3686E-02 D Ph(U) deg",
    "2.0388E-04 E Htot  W",
    "2.9919E-05 F Edot  W",
  )
  let right2 = (
    "74.355 A |p|     Pa",
    "-89.898 B Ph(p)  deg",
    "1.0843E-19 C |U|   m^3/s",
    "179.30 D Ph(U) deg",
    "2.0388E-04 E Htot  W",
    "-5.6390E-20 F Edot  W",
  )
  for (i, s) in right.enumerate() {
    draw.content(P(760, y(13 + i)), text(size: 7.4pt, fill: blue)[#s], anchor: "west")
  }
  for (i, s) in right2.enumerate() {
    draw.content(P(760, y(20 + i)), text(size: 7.4pt, fill: blue)[#s], anchor: "west")
  }
  // 第三段（HARDEND）仅显示 A–D
  let right3 = (
    "74.355 A |p|     Pa",
    "-89.898 B Ph(p)  deg",
    "1.0843E-19 C |U|   m^3/s",
    "179.30 D Ph(U) deg",
  )
  for (i, s) in right3.enumerate() {
    draw.content(P(760, y(27 + i)), text(size: 7.4pt, fill: blue)[#s], anchor: "west")
  }
})
