// =====================================================================
// 图 3.9 —— LCOH（€/kg）等值线及不确定性带
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-09.png（682×554 px）
// 画面：横轴 涡轮机面积 / 帆面积（0–0.1），纵轴 船体长度（m，0–100）；
// 图中一族 LCOH 等值线（15–20），粗实线边界之间为 ±ε 不确定性带，
// 三角形标记为设计点。等值线为示意重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 682
#set page(width: 14cm, height: 554 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

#canvas({
  draw.rect(P(0, 0), P(682, 554), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(110, 460), P(610, 460), stroke: 1.1pt + ink)
  draw.line(P(110, 460), P(110, 60), stroke: 1.1pt + ink)
  // 刻度
  for (i, t) in ("0", "0.02", "0.04", "0.06", "0.08", "0.10").enumerate() {
    draw.line(P(110 + i * 100, 460), P(110 + i * 100, 453), stroke: 0.9pt + ink)
    draw.content(P(110 + i * 100, 478), text(size: 8pt)[#t], anchor: "center")
  }
  for i in range(6) {
    draw.line(P(110, 460 - i * 80), P(117, 460 - i * 80), stroke: 0.9pt + ink)
    draw.content(P(92, 460 - i * 80), text(size: 8pt)[#(i * 20)], anchor: "center")
  }
  draw.content(P(360, 505), text(size: 8.5pt)[涡轮机面积 / 帆面积], anchor: "center")
  draw.content(P(55, 260), text(size: 8.5pt, rotate(-90deg, reflow: true)[船体长度 (m)]), anchor: "center")

  // 等值线族（沿 x 方向从左下到右上弯曲）
  let vals = (20, 19, 18, 17, 16, 15)
  for (k, v) in vals.enumerate() {
    let pts = ()
    let off = k * 34
    for i in range(0, 25) {
      let t = i / 24
      let x = 130 + t * 460
      let y = 420 - off - 180 * t + 60 * (t - 0.5) * (t - 0.5) * 4 - 40 * calc.sin(t * 3.14)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: 0.9pt + ink)
    // 数值标注置于曲线左端
    draw.content(P(148, 402 - off), text(size: 8pt)[#v], anchor: "center")
  }

  // 不确定性带：两条粗曲线
  let band = ((150, 360), (250, 250), (360, 180), (520, 120))
  draw.line(..band.map(p => P(p.at(0), p.at(1))), stroke: 2.2pt + ink)
  let band2 = ((150, 395), (250, 285), (360, 215), (520, 155))
  draw.line(..band2.map(p => P(p.at(0), p.at(1))), stroke: 2.2pt + ink)
  draw.content(P(575, 60), text(size: 8pt)[LCOH + $epsilon$], anchor: "center")
  draw.content(P(575, 130), text(size: 8pt)[LCOH - $epsilon$], anchor: "center")

  // 设计点三角
  draw.line(P(180, 305), P(191, 325), P(169, 325), close: true, fill: ink, stroke: none)

  // 等值线标签
  draw.content(P(300, 60), text(size: 8.5pt)[LCOH (€/kg)], anchor: "center")
})
