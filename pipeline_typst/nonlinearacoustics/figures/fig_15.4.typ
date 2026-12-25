// =====================================================================
// 图 15.4 —— 不同深度 z 处的加热速率随源强（Source Intensity）的变化
// 原图：figures/fig_15.4.png（658×460 px）
//   纵轴 Heating Rate (Watts/cm³)（1–100，对数），
//   横轴 Source Intensity (Watts/cm²)（1–1000，对数）
//   曲线 z=4.5 cm（峰 48）、z=9 cm（平台 7）、z=13.5 cm（平台 1.7）
//   "Linear Rate" 虚线（右下）
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 658
#let H = 460
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)
#let pl(pts, stroke: 1.6pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 框：log s∈[log1,log1000] → px 108..600；log H∈[log1,log100] → px 385..22
#let X(s) = 108 + (600 - 108) * calc.log(s, base: 10) / 3
#let Y(v) = 385 - (385 - 22) * calc.log(v, base: 10) / 2

#let heat(s, s0, plateau, rise) = {
  if s < s0 { 1 } else { 1 + (plateau - 1) * (1 - calc.exp(-(s - s0) / rise)) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(P(108, 22), P(108, 385), stroke: 1.4pt)
  draw.line(P(108, 385), P(600, 385), stroke: 1.4pt)

  // 纵轴刻度
  for (lab, v) in (("100", 100), ("50", 50), ("20", 20), ("10", 10), ("5", 5), ("2", 2), ("1.0", 1)) {
    draw.line(P(108, Y(v)), P(96, Y(v)), stroke: 1.2pt)
    draw.content(P(88, Y(v)), text(size: 10.5pt)[#lab], anchor: "east")
  }
  draw.content(P(24, 210), rotate(-90deg, reflow: true, text(size: 11.5pt, weight: "bold")[Heating Rate (Watts/cm#super[3])]), anchor: "center")
  // 横轴刻度
  for (lab, s) in (("1.0", 1), ("5", 5), ("10", 10), ("20", 20), ("50", 50), ("100", 100), ("200", 200), ("500", 500), ("1000", 1000)) {
    draw.line(P(X(s), 385), P(X(s), 372), stroke: 1.1pt)
    draw.content(P(X(s), 408), text(size: 10.5pt)[#lab], anchor: "center")
  }
  draw.content(P(350, 448), text(size: 11.5pt, weight: "bold")[Source Intensity (Watts/cm#super[2])], anchor: "center")

  // 曲线
  for (s0, plateau, rise) in ((9, 48, 35), (9, 7.2, 120), (22, 1.7, 150)) {
    let pts = ()
    for i in range(0, 241) {
      let s = calc.pow(10, 3 * i / 240)
      pts.push((X(s), Y(heat(s, s0, plateau, rise))))
    }
    pl(pts, stroke: 1.8pt)
  }
  // Linear Rate 虚线
  draw.line(P(X(420), Y(1.35)), P(X(1000), Y(2.0)), stroke: (paint: black, thickness: 1.5pt, dash: (7pt, 5pt)))

  // 标注
  draw.content(P(537, 68), text(size: 11pt, weight: "bold")[z = 4.5 cm], anchor: "center")
  draw.content(P(537, 192), text(size: 11pt, weight: "bold")[z = 9 cm], anchor: "center")
  draw.content(P(520, 268), text(size: 11pt, weight: "bold")[z = 13.5 cm], anchor: "center")
  draw.content(P(520, 313), text(size: 11pt, weight: "bold")[线性速率], anchor: "center")
})
