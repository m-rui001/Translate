// =====================================================================
// 封面图 —— “情绪之钟”中文表盘（阿纳 chron 及艺术史时间主题封面）
// 原图：figures/cover_clock_zh.png（695×680 px）
// 语义：银灰金属表圈 + 浅蓝表盘；12 个方位各有一个三角刻度，并标注
//   12 种中文情绪（顿悟/焦虑/责任/内疚/冷漠/敬畏/疲惫/怀旧/狂喜/
//   恐惧/恐慌/悔恨）；中央深色轴心与三根指针（两黑一红细秒针），
//   底部有钟体投下的灰色阴影。金属/表盘渐变以同心环与色带示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 695
#let H = 680
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), size: 11pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#2b303a")
#let labelc = rgb("#3f4a55")
#let cx = 348
#let cy = 332

#let circ(r, fill: none, stroke: none) = draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: stroke)
#let txt(x, y, body, size: 12pt, anchor: "center", weight: "regular", style: "normal") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Noto Sans SC", "Arial"), size: size, fill: labelc, weight: weight, style: style, body))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#e9e9e9"), stroke: none)

  // ---------- 钟体投影（底部椭圆灰影） ----------
  draw.circle(P(340, 585), radius: (265 * u, 42 * u), fill: rgb("#c9c9c9"), stroke: none)
  draw.circle(P(336, 570), radius: (258 * u, 40 * u), fill: rgb("#b8b8b8"), stroke: none)
  draw.circle(P(336, 548), radius: (262 * u, 48 * u), fill: rgb("#a8a8a8"), stroke: none)

  // ---------- 金属表圈：由外向内多层同心环 ----------
  circ(325, fill: rgb("#a6abb0"))
  circ(319, fill: rgb("#d6d9dc"))
  circ(312, fill: rgb("#8b9197"))
  circ(305, fill: rgb("#eceef0"))
  circ(297, fill: rgb("#b4b9be"))
  circ(290, fill: rgb("#f4f5f6"))
  circ(285, fill: rgb("#c9ced2"))

  // ---------- 表盘：浅蓝径向渐变（同心圆叠色示意） ----------
  circ(280, fill: rgb("#bcd8ea"))
  circ(272, fill: rgb("#c8e2f2"))
  circ(260, fill: rgb("#d3e9f6"))
  circ(240, fill: rgb("#dceff9"))
  circ(210, fill: rgb("#e4f4fb"))
  circ(165, fill: rgb("#ebf7fc"))
  circ(110, fill: rgb("#f1fafd"))

  // ---------- 12 个方位三角刻度 ----------
  for k in range(12) {
    let a = (-90 + k * 30) * 1deg
    let r0 = 244
    let tipr = 260
    // 向外的实心小三角
    let tp = (cx + tipr * calc.cos(a), cy + tipr * calc.sin(a))
    let b1 = (cx + r0 * calc.cos(a - 3.2deg), cy + r0 * calc.sin(a - 3.2deg))
    let b2 = (cx + r0 * calc.cos(a + 3.2deg), cy + r0 * calc.sin(a + 3.2deg))
    draw.line(P(tp.at(0), tp.at(1)), P(b1.at(0), b1.at(1)), P(b2.at(0), b2.at(1)), close: true, fill: ink, stroke: none)
  }

  // ---------- 12 个情绪标签 ----------
  txt(330, 118, [顿悟], size: 12pt)
  txt(416, 146, [焦虑], size: 12pt)
  txt(476, 212, [责任], size: 12pt)
  txt(505, 312, [内疚], size: 12pt)
  txt(425, 402, [冷漠], size: 12pt)
  txt(390, 470, [敬畏], size: 12pt)
  txt(332, 500, [疲惫], size: 12pt)
  txt(368, 502, [e], size: 10pt, style: "italic")
  txt(265, 466, [怀旧], size: 12pt)
  txt(196, 400, [狂喜], size: 12pt)
  txt(120, 312, [恐惧], size: 12pt)
  txt(175, 216, [恐慌], size: 12pt)
  txt(215, 150, [悔恨], size: 12pt)

  // ---------- 中央轴心（深蓝圆盘 + 内圈） ----------
  draw.circle(P(330, 318), radius: 44 * u, fill: rgb("#1c2530"), stroke: (paint: rgb("#0e141c"), thickness: 1.5pt))
  draw.circle(P(330, 318), radius: 36 * u, fill: rgb("#222f3e"), stroke: (paint: rgb("#3a4a5c"), thickness: 1.2pt))
  draw.circle(P(330, 318), radius: 30 * u, fill: none, stroke: (paint: rgb("#0d131a"), thickness: 1.6pt))

  // ---------- 三根指针 ----------
  // 1) 指向左上方（约 11 点方向）的黑色长针：尾部在中心，针尖 (283,172)
  draw.line(P(322, 300), P(300, 240), P(283, 174), stroke: (paint: rgb("#1a222c"), thickness: 5.0pt))
  draw.line(P(322, 300), P(300, 240), P(283, 174), stroke: (paint: rgb("#3a4654"), thickness: 2.0pt))
  // 针尾配重（小椭圆）
  draw.circle(P(288, 192), radius: (7 * u, 10 * u), fill: rgb("#1a222c"), stroke: none)
  draw.circle(P(285, 178), radius: 5 * u, fill: rgb("#2a3440"), stroke: none)
  draw.circle(P(283, 172), radius: 3 * u, fill: rgb("#6a7684"), stroke: none)
  // 2) 指向右方（约 3 点方向）的黑色短针：针尖 (458,304)
  draw.line(P(340, 314), P(400, 306), P(458, 304), stroke: (paint: rgb("#1a222c"), thickness: 6.0pt))
  draw.line(P(340, 314), P(400, 306), P(458, 304), stroke: (paint: rgb("#3a4654"), thickness: 2.2pt))
  draw.circle(P(424, 305), radius: (10 * u, 13 * u), fill: rgb("#1a222c"), stroke: none)
  draw.circle(P(454, 304), radius: 4 * u, fill: rgb("#6a7684"), stroke: none)
  // 3) 细红秒针：左下 (305,352) → 右上 (384,258)
  draw.line(P(305, 352), P(384, 258), stroke: (paint: rgb("#d83a2a"), thickness: 1.8pt))
  draw.circle(P(305, 352), radius: 3 * u, fill: rgb("#d83a2a"), stroke: none)
  // 中心橙红小点
  draw.circle(P(330, 318), radius: 6 * u, fill: rgb("#e07a2a"), stroke: (paint: rgb("#8a3a10"), thickness: 1pt))
})
