// =====================================================================
// 图 8.21 —— PlaneWave 谐振器模型树编辑界面（0 BEGIN … 4 HARDEND，39 行）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_21.png（1120×1202 px）
// 说明：逐行重排的等宽文本界面，保留所有参数、单位、右侧目标/结果列与高亮条。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1120
#let Hp = 1202
#let Wc = 15
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Courier New", "Consolas"), size: 7.6pt, lang: "en")

#let ink = luma(15)
#let purple = rgb("#8d8dc4")
#let blue = rgb("#1a2a9a")
#let red = rgb("#c02020")

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  let lh = 30
  let y(i) = 26 + i * lh   // i 从 0 开始（第 1 行）

  // 紫色标题高亮条
  for i in (1, 11, 18, 25, 32) {
    draw.rect(P(55, y(i) - 16), P(1112, y(i) + 14), fill: purple, stroke: none)
  }
  // 行号 1..39 与树状小方框标记
  for n in range(1, 40) {
    draw.content(P(20, y(n - 1)), text(size: 6.5pt, fill: luma(90))[#n], anchor: "east")
  }
  // 小方框（可展开节点）
  for n in (2, 12, 19, 26, 33) {
    draw.rect(P(34, y(n - 1) - 6), P(46, y(n - 1) + 7), stroke: 0.6pt + ink, fill: white)
    draw.line(P(37, y(n - 1)), P(43, y(n - 1)), stroke: 0.6pt + ink)
  }

  // 左侧主文本
  let cols = (
    (0, 95, "PlaneWave(1)  平面波共振器"),
    (1, 55, "0 BEGIN       平面波共振器"),
    (2, 145, "1.0000E+5  a 平均声压  Pa"),
    (3, 170, "100.00  b 频率   Hz"),
    (4, 170, "300.00  c 起始温度   K"),
    (5, 165, "1000.0   d |p|    Pa"),
    (6, 172, "0.0000 e Ph(p)  deg"),
    (7, 148, "1.0000E-2  f |U|    m^3/s"),
    (8, 170, "0.0000 g Ph(U)  deg"),
    (9, 55, "可选参数"),
    (10, 55, "氦              气体类型"),
    (11, 55, "1 SURFACE     活塞面"),
    (12, 145, "1.0000E-2  a 面积   m^2"),
    (13, 0, ""),
    (14, 0, ""),
    (15, 0, ""),
    (16, 0, ""),
    (17, 55, "理想           固体类型"),
    (18, 55, "2 DUCT        共振器主体"),
    (19, 120, "Same  la  1.0000E-2 a 面积   m^2"),
    (20, 168, "0.35449 b 周长  m"),
    (21, 168, "5.0000 c 长度 m"),
    (22, 55, "主从链接"),
    (23, 55, "可选参数"),
    (24, 55, "理想           固体类型"),
    (25, 55, "3 SURFACE     端盖"),
    (26, 120, "Same  2a  1.0000E-2 a 面积   m^2"),
    (27, 0, ""),
    (28, 0, ""),
    (29, 0, ""),
    (30, 0, ""),
    (31, 55, "理想           固体类型"),
    (32, 55, "4 HARDEND     刚性端接"),
    (33, 120, "0.0000 a R(1/z)"),
    (34, 120, "0.0000 b I(1/z)"),
    (35, 0, ""),
    (36, 0, ""),
    (37, 55, "可能的目标"),
    (38, 0, ""),
  )
  // 特殊词（Guess/Targ）黄色高亮与红色数值
  draw.rect(P(58, y(5) - 14), P(130, y(5) + 13), fill: rgb("#ffff5a"), stroke: none)
  draw.rect(P(58, y(6) - 14), P(130, y(6) + 13), fill: rgb("#ffff5a"), stroke: none)
  draw.rect(P(58, y(33) - 14), P(130, y(33) + 13), fill: rgb("#ffff5a"), stroke: none)
  draw.rect(P(58, y(34) - 14), P(130, y(34) + 13), fill: rgb("#ffff5a"), stroke: none)
  draw.content(P(66, y(5)), text(size: 7.4pt, fill: red)[猜想], anchor: "west")
  draw.content(P(66, y(6)), text(size: 7.4pt, fill: red)[猜想], anchor: "west")
  draw.content(P(66, y(33)), text(size: 7.4pt, fill: red)[目标], anchor: "west")
  draw.content(P(66, y(34)), text(size: 7.4pt, fill: red)[目标], anchor: "west")

  for (i, x, txt) in cols {
    if txt != "" {
      let c = if i == 0 { blue } else { ink }
      draw.content(P(x, y(i)), text(size: 7.6pt, fill: c)[#txt], anchor: "west")
    }
  }
  // 蓝色参数行重绘关键数值（按原图蓝/红配色）
  for (i, x, txt, col) in (
    (2, 145, "1.0000E+5  a 平均声压  Pa", rgb("#1a2a9a")),
    (3, 170, "100.00  b 频率   Hz", rgb("#1a2a9a")),
    (4, 170, "300.00  c 起始温度   K", rgb("#1a2a9a")),
    (5, 165, "1000.0   d |p|    Pa", rgb("#c02020")),
    (6, 172, "0.0000 e Ph(p)  deg", rgb("#c02020")),
    (7, 148, "1.0000E-2  f |U|    m^3/s", rgb("#1a2a9a")),
    (8, 170, "0.0000 g Ph(U)  deg", rgb("#1a2a9a")),
    (12, 145, "1.0000E-2  a 面积   m^2", rgb("#1a2a9a")),
    (19, 120, "Same  la  1.0000E-2 a 面积   m^2", rgb("#1a2a9a")),
    (20, 168, "0.35449 b 周长  m", rgb("#1a2a9a")),
    (21, 168, "5.0000 c 长度 m", rgb("#1a2a9a")),
    (26, 120, "Same  2a  1.0000E-2 a 面积   m^2", rgb("#1a2a9a")),
  ) {
    draw.content(P(x, y(i)), text(size: 7.6pt, fill: col)[#txt], anchor: "west")
  }
  // 右侧蓝色目标值标签（Mstr / 2a 小紫块）
  draw.rect(P(596, y(19) - 14), P(670, y(19) + 12), fill: purple, stroke: none)
  draw.content(P(604, y(19)), text(size: 7.4pt)[Mstr], anchor: "west")
  draw.rect(P(596, y(20) - 14), P(648, y(20) + 12), fill: purple, stroke: none)
  draw.content(P(604, y(20)), text(size: 7.4pt)[2a], anchor: "west")

  // 右侧结果列（A..F 共 6 行 × 4 段）
  let right = (
    "0.0000  A |p|     Pa",
    "0.0000  B Ph(p)  deg",
    "0.0000  C |U|    m^3/s",
    "0.0000  D Ph(U)  deg",
    "0.0000  E Htot   W",
    "0.0000  F Edot   W",
  )
  for base in (12, 19, 26, 33) {
    for k in range(0, 6) {
      let idx = base + k
      if idx < 39 {
        draw.content(P(838, y(idx)), text(size: 7.4pt, fill: red)[#right.at(k)], anchor: "west")
      }
    }
  }
})
