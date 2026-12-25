// =====================================================================
// 图 8.29 —— 烧瓶颈部有效长度修正模型树界面（Flask Neck Effective Length Correction）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_29.png（1120×934 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1120
#let Hp = 934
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

  // 顶部标题（原图略裁切）
  draw.content(P(60, 8), text(size: 9pt)[Flask-length 500 ml Boiling Flask (Effective Length)], anchor: "west")

  // 行号 1..34（第 21–26 行为折叠隐藏，不占显示位置）
  let visible = (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 27, 28, 29, 30, 31, 32, 33, 34)
  let lh = 27.2
  let ymap = (
    "1": 20, "2": 52, "3": 80, "4": 108, "5": 136, "6": 164, "7": 192, "8": 220, "9": 248,
    "10": 276, "11": 304, "12": 332, "13": 360, "14": 388, "15": 416, "16": 444, "17": 472,
    "18": 500, "19": 528, "20": 556, "27": 600, "28": 628, "29": 656, "30": 684, "31": 712,
    "32": 740, "33": 768, "34": 800,
  )
  let yof(n) = ymap.at(str(n))
  for n in visible {
    draw.content(P(26, yof(n)), text(size: 6.4pt, fill: luma(90))[#n], anchor: "east")
  }
  for n in (2, 12, 20, 27, 34) {
    draw.rect(P(34, yof(n) - 7), P(48, yof(n) + 7), stroke: 0.6pt + ink, fill: white)
    draw.line(P(38, yof(n)), P(44, yof(n)), stroke: 0.6pt + ink)
  }
  // 紫色分区条
  for n in (2, 12, 20, 27, 34) {
    draw.rect(P(54, yof(n) - 14), P(1114, yof(n) + 14), fill: purple, stroke: none)
  }
  // 黄色 Guess 高亮
  for n in (8, 15) {
    draw.rect(P(60, yof(n) - 14), P(126, yof(n) + 12), fill: yellow, stroke: none)
    draw.content(P(68, yof(n)), text(size: 7.2pt, fill: red)[猜想], anchor: "west")
  }

  // 左侧正文
  let rows = (
    (2, 70, "0 BEGIN       起点"),
    (3, 220, "1.0133E+05 a 平均声压 Pa"),
    (4, 272, "213.80 b 频率   Hz"),
    (5, 272, "295.65 c 起始温度   K"),
    (6, 272, "1.0000 d |p|    Pa"),
    (7, 272, "0.0000 e Ph(p)  deg"),
    (8, 250, "4.1866E-04 f |U|    m^3/s"),
    (9, 272, "0.0000 g Ph(U)  deg"),
    (10, 70, "可选参数"),
    (11, 70, "空气           气体类型"),
    (12, 70, "1 DUCT        烧瓶颈有效长度修正"),
    (13, 150, "Same  2a  4.9090E-04 a 面积   m^2"),
    (14, 254, "1.0000E-04 b 周长  m"),
    (15, 242, "1.3539E-02 c 长度 m"),
    (16, 254, "5.0000E-04 d 表面粗糙度"),
    (17, 70, "主从链接"),
    (18, 70, "可选参数"),
    (19, 70, "理想         固体类型"),
    (20, 70, "2 DUCT        颈部"),
    (27, 70, "3 COMPLIANCE 500 ml 球体"),
    (28, 224, "2.9974E-02 a 表面积 m^2"),
    (29, 224, "5.0000E-04 b 体积 m^3"),
    (30, 70, "主从链接"),
    (33, 70, "理想         固体类型"),
    (34, 70, "4 HARDEND     终点"),
  )
  for (n, x, txt) in rows {
    let col = if n in (2, 12, 20, 27, 34) { blue } else { ink }
    draw.content(P(x, yof(n)), text(size: 7.4pt, fill: col)[#txt], anchor: "west")
  }

  // 右侧结果列
  let r1 = (
    "18.539 A |p|     Pa",
    "-86.913 B Ph(p)  deg",
    "4.1808E-04 C |U|   m^3/s",
    "-8.6197E-03 D Ph(U) deg",
    "2.0933E-04 E Htot  W",
    "2.0927E-04 F Edot  W",
  )
  for (i, s) in r1.enumerate() {
    draw.content(P(760, yof(13 + i)), text(size: 7.4pt, fill: blue)[#s], anchor: "west")
  }
  let r2 = (
    "85.759 A |p|     Pa",
    "-89.895 B Ph(p)  deg",
    "0.0000 C |U|   m^3/s",
    "0.0000 D Ph(U) deg",
    "2.0933E-04 E Htot  W",
    "0.0000 F Edot  W",
  )
  for (i, s) in r2.enumerate() {
    draw.content(P(760, yof(28 + i)), text(size: 7.4pt, fill: blue)[#s], anchor: "west")
  }
})
