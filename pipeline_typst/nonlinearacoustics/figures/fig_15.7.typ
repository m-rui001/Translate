// =====================================================================
// 图 15.7 —— 归一化强度 Intensity/Intensity_linear 随线性去额定焦域强度的变化
// 原图：figures/fig_15.7.png（674×477 px）
//   纵轴 0–1.3，横轴 Linearly Derated Focal Intensity (W cm⁻²)（0.01–10⁵，对数）
//   Water 实线（先升后降）、Liver 点线、Fat 短虚线
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 674
#let H = 477
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)
#let pl(pts, stroke: 1.7pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.6pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

// 框：log x∈[-2,5] → px 145..650；y∈[0,1.3] → px 385..18
#let X(x) = 145 + (650 - 145) * (calc.log(x, base: 10) + 2) / 7
#let Y(v) = 385 - (385 - 18) * v / 1.3

// 三条曲线模型
#let water(x) = {
  let lg = calc.log(x, base: 10)
  let base = 1.1 / (1 + calc.pow(x / 1000, 0.9))
  let bump = 0.30 * calc.exp(-calc.pow((lg - 2.52) / 0.30, 2))
  if x < 8 { 1.0 } else { base + bump }
}
#let liver(x) = if x < 1 { 1.0 } else { 1 / (1 + calc.pow(x / 260, 0.72)) }
#let fat(x) = if x < 4 { 1.0 } else { 1 / (1 + calc.pow(x / 1300, 0.95)) }

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(P(145, 18), P(145, 385), stroke: 1.4pt)
  draw.line(P(145, 385), P(655, 385), stroke: 1.4pt)

  // 纵轴刻度
  for (lab, v) in (("1.2", 1.2), ("1", 1.0), ("0.8", 0.8), ("0.6", 0.6), ("0.4", 0.4), ("0.2", 0.2), ("0", 0.0)) {
    draw.line(P(145, Y(v)), P(133, Y(v)), stroke: 1.1pt)
    draw.content(P(126, Y(v)), text(size: 10.5pt, weight: "bold")[#lab], anchor: "east")
  }
  draw.content(P(30, 200), rotate(-90deg, reflow: true, text(size: 11pt, weight: "bold")[Intensity/Intensity#sub[linear]]), anchor: "center")
  // 横轴刻度 0.01, 0.1, 1, 10, 100, 1000, 10^4, 10^5
  for (lab, x) in (("0.01", 0.01), ("0.1", 0.1), ("1", 1), ("10", 10), ("100", 100), ("1000", 1000), ("10#super[4]", 10000), ("10#super[5]", 100000)) {
    draw.line(P(X(x), 385), P(X(x), 372), stroke: 1.1pt)
    draw.content(P(X(x), 408), text(size: 10pt, weight: "bold")[#lab], anchor: "center")
  }
  draw.content(P(398, 458), text(size: 11.5pt, weight: "bold")[Linearly Derated Focal Intensity (W cm#super[-2])], anchor: "center")

  // 曲线
  for (f, dsh) in ((water, ()), (liver, (2.2pt, 3.5pt)), (fat, (7pt, 4pt))) {
    let pts = ()
    for i in range(0, 281) {
      let x = 0.06 * calc.pow(calc.pow(10, 6), i / 280)
      if x > 25000 { break }
      pts.push((X(x), Y(f(x))))
    }
    pl(pts, stroke: 1.7pt, dash: dsh)
  }

  // 图例框
  draw.rect(P(175, 212), P(385, 322), stroke: 1.4pt)
  draw.line(P(190, 238), P(245, 238), stroke: (paint: black, thickness: 1.5pt, dash: (2.2pt, 3.5pt)))
  draw.content(P(258, 238), text(size: 12pt, weight: "bold")[肝], anchor: "west")
  draw.line(P(190, 268), P(245, 268), stroke: 1.7pt)
  draw.content(P(258, 268), text(size: 12pt, weight: "bold")[水], anchor: "west")
  draw.line(P(190, 298), P(245, 298), stroke: (paint: black, thickness: 1.5pt, dash: (7pt, 4pt)))
  draw.content(P(258, 298), text(size: 12pt, weight: "bold")[脂肪], anchor: "west")
})
