// ── 图 8.5  微颈吸虫诱导 C. volutator 死亡期间底栖群落的即时变化（丹麦瓦登海，1990）──
// 原图 1671×1512：四个面板。(a) 端足类密度；(b) 微藻叶绿素 a 浓度；
// (c) 三种大型无脊椎动物密度；(d) 大型底栖动物多样性及若干物种的出现/消失。
// 红色柱 = 1990 年 5 月，蓝色柱 = 1990 年 6 月；缺失柱以横线表示未检出。
// 坐标沿用原图像素（左上原点、y 向下）。
#set page(width: 14.6cm, height: 13.266cm, margin: 0.3cm)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1671
#let H = 1512
#let u = 14.0cm / W
#let P(x, y) = (x * u, -(y * u))

// 原图配色
#let cRed = rgb("#eb6e6c")
#let cBlue = rgb("#42618d")

#let T(x, y, body, size: 9pt, weight: "regular", style: "normal", ang: 0deg) = draw.content(
  P(x, y),
  text(size: size, weight: weight, style: style, rotate(ang, reflow: true, body)),
  anchor: "center",
)

// 柱：顶 y、底 y、左右 x，统一黑描边
#let bar(x0, x1, ytop, ybase, fill) = draw.rect(P(x0, ytop), P(x1, ybase), fill: fill, stroke: (paint: black, thickness: 1.0pt))

// 未检出横线（短粗横线）
#let nodata(x0, x1, y) = draw.line(P(x0, y), P(x1, y), stroke: (paint: black, thickness: 1.4pt))

// 坐标轴框架（左纵轴 + 横轴）
#let axes(xaxis, x0, x1, ytop, ybase) = {
  draw.line(P(xaxis, ytop), P(xaxis, ybase), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(x0, ybase), P(x1, ybase), stroke: (paint: black, thickness: 1.2pt))
}

// 纵轴刻度与数值
#let ytick(xaxis, y, label, ticklen: 38) = {
  draw.line(P(xaxis - ticklen, y), P(xaxis, y), stroke: (paint: black, thickness: 1.2pt))
  T(xaxis - 46, y, label, size: 9pt, weight: "bold")
}

#context canvas({
  draw.rect((0pt, 0pt), (14.0cm, -12.666cm), fill: white, stroke: none)

  // ══════════════════ 面板 (a)：端足类密度 ══════════════════
  T(130, 28, [a], size: 14pt, weight: "bold")
  axes(137.5, 116, 547, 93, 493.5)
  let ya = ((94.5, "25"), (174.5, "20"), (254.5, "15"), (334, "10"), (413.5, "5"), (493.5, "0"))
  for t in ya { ytick(137.5, t.at(0), t.at(1)) }
  T(24, 297, [密度（m#super[-2] ×1000）], size: 11pt, weight: "bold", ang: -90deg)
  // C. volutator：6 月蓝色柱；5 月未检出
  bar(169, 238, 269, 493.5, cBlue)
  nodata(260, 275, 471.5)
  // H. ulvae：6 月蓝色柱 + 5 月红色柱
  bar(327, 397, 110, 493.5, cBlue)
  bar(397, 466, 269, 493.5, cRed)
  T(232.5, 626, [C. volutator], size: 9.5pt, style: "italic", ang: -90deg)
  T(395.5, 593, [H. ulvae], size: 9.5pt, style: "italic", ang: -90deg)

  // ══════════════════ 面板 (b)：叶绿素 a ══════════════════
  T(130, 839, [b], size: 14pt, weight: "bold")
  axes(137.5, 116, 547, 926, 1421.5)
  let yb = ((1051.5, "60"), (1175.5, "40"), (1298.5, "20"), (1421.5, "0"))
  for t in yb { ytick(137.5, t.at(0), t.at(1)) }
  T(21, 1165, [叶绿素 a（µg/cm#super[2]）], size: 11pt, weight: "bold", ang: -90deg)
  // 微藻底栖：5 月红柱 + 6 月蓝柱
  bar(206, 333, 1146, 1421.5, cRed)
  bar(333, 461, 985, 1421.5, cBlue)
  T(345, 1448, [微型], size: 10.2pt, weight: "bold")
  T(345, 1500, [底栖藻类], size: 10.2pt, weight: "bold")

  // ══════════════════ 面板 (c)：大型无脊椎动物密度 ══════════════════
  T(735, 28, [c], size: 14pt, weight: "bold")
  axes(738.5, 717, 1225, 85, 493.5)
  let yc = ((130.5, "600"), (251.5, "400"), (372.5, "200"))
  for t in yc { ytick(738.5, t.at(0), t.at(1)) }
  // C. arenarium：5 月红柱，6 月未检出
  bar(829, 898, 377, 493.5, cRed)
  nodata(791, 805, 471.5)
  // L. ruber：6 月蓝柱，5 月未检出
  bar(928, 997, 325, 493.5, cBlue)
  nodata(1018, 1033, 471.5)
  // H. diversicolor：6 月蓝柱 + 5 月红柱
  bar(1087, 1156, 139, 493.5, cBlue)
  bar(1156, 1224, 323, 493.5, cRed)
  T(825, 635.5, [C. arenarium], size: 9.5pt, style: "italic", ang: -90deg)
  T(990.5, 595.5, [L. ruber], size: 9.5pt, style: "italic", ang: -90deg)
  T(1154.5, 643, [H. diversicolor], size: 9.5pt, style: "italic", ang: -90deg)

  // ══════════════════ 面板 (d)：多样性及物种清单 ══════════════════
  T(729, 839, [d], size: 14pt, weight: "bold")
  axes(738.5, 717, 1149, 947, 1421.5)
  let yd = ((949, "4"), (1067.5, "3"), (1185.5, "2"), (1303.5, "1"))
  for t in yd { ytick(738.5, t.at(0), t.at(1)) }
  T(638, 1150, [多样性], size: 11pt, weight: "bold", ang: -90deg)
  // 大型底栖动物：5 月红柱 + 6 月蓝柱
  bar(804, 932, 1220, 1421.5, cRed)
  bar(932, 1059, 1041, 1421.5, cBlue)
  T(941, 1448, [大型], size: 10.2pt, weight: "bold")
  T(941, 1500, [底栖动物], size: 10.2pt, weight: "bold")

  // 右侧物种清单：方括号分组 + 0 / + 标记
  draw.line(
    P(1260, 882), P(1238.5, 882), P(1238.5, 1175), P(1260, 1175),
    stroke: (paint: black, thickness: 1.1pt),
  )
  T(1212, 1028, [0], size: 11pt, weight: "bold")
  let list0 = (
    (904, [Tubificoides benedeni (O)]),
    (965, [Etone longa (P)]),
    (1026, [Heteromastus filiformis (P)]),
    (1087, [Retusa obtusa (G)]),
    (1148, [Mya arenaria (B)]),
  )
  for it in list0 {
    draw.content(P(1284, it.at(0)), text(size: 8.5pt, style: "italic", it.at(1)), anchor: "west")
  }
  draw.line(
    P(1260, 1266), P(1238.5, 1266), P(1238.5, 1350), P(1260, 1350),
    stroke: (paint: black, thickness: 1.1pt),
  )
  T(1213, 1313, [+], size: 11pt, weight: "bold")
  let listp = (
    (1277, [Pygospio elegans (P)]),
    (1332, [Macoma balthica (B)]),
  )
  for it in listp {
    draw.content(P(1284, it.at(0)), text(size: 8.5pt, style: "italic", it.at(1)), anchor: "west")
  }

  // ══════════════════ 图例（右上角）══════════════════
  draw.rect(P(1282, 23), P(1335, 75), fill: cRed, stroke: (paint: black, thickness: 1.1pt))
  T(1450, 55, [1990年5月], size: 10.5pt)
  draw.rect(P(1282, 106), P(1335, 158), fill: cBlue, stroke: (paint: black, thickness: 1.1pt))
  T(1453, 134, [1990年6月], size: 10.5pt)
})
