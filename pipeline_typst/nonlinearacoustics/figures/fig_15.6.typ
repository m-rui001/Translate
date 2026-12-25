// =====================================================================
// 图 15.6 —— 水、肝、脂肪中焦域强度随源强峰值的变化（双对数）
// 原图：figures/fig_15.6.png（637×443 px）
//   纵轴 Focal Intensity (W cm⁻²)（0.01–10⁴），
//   横轴 Temporal Peak Source Intensity (W cm⁻²)（0.01–100）
//   三条实线：Water、Liver、Fat；点线为线性外推
// 坐标沿用原图像素（左上原点，y 向下）；曲线按饱和幂律近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 655
#let H = 453
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

// 左侧/底部留白，避免轴标题被裁切
#let P(x, y) = ((x + 18) * u, -(y + 8) * u)

// 框：log s∈[-2,2.3] → px 105..600；log I∈[-2,4.4] → px 380..22
#let X(s) = 105 + (600 - 105) * (calc.log(s, base: 10) + 2) / 4.3
#let Y(v) = 380 - (380 - 22) * (calc.log(v, base: 10) + 2) / 6.4

#let sat(s, ysat, ssat, p) = ysat * (1 - calc.exp(-calc.pow(s / ssat, p)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(P(105, 22), P(105, 380), stroke: 1.4pt)
  draw.line(P(105, 380), P(605, 380), stroke: 1.4pt)

  // 纵轴刻度
  for (lab, v) in (("10⁴", 1e4), ("1000", 1000), ("100", 100), ("10", 10), ("1", 1), ("0.1", 0.1), ("0.01", 0.01)) {
    draw.line(P(105, Y(v)), P(93, Y(v)), stroke: 1.2pt)
    draw.content(P(86, Y(v)), text(size: 10pt, weight: "bold")[#lab], anchor: "east")
  }
  draw.content(P(14, 200), rotate(-90deg, reflow: true, text(size: 11pt, weight: "bold")[焦域强度（W cm#super[-2]）]), anchor: "center")
  // 横轴刻度 0.01, 0.1, 1, 10, 100
  for (lab, s) in (("0.01", 0.01), ("0.1", 0.1), ("1", 1), ("10", 10), ("100", 100)) {
    draw.line(P(X(s), 380), P(X(s), 367), stroke: 1.2pt)
    draw.content(P(X(s), 405), text(size: 10pt, weight: "bold")[#lab], anchor: "center")
  }
  draw.content(P(355, 440), text(size: 11pt, weight: "bold")[源时域峰值强度（W cm#super[-2]）], anchor: "center")

  // 三条曲线
  for (ysat, ssat, p) in ((1300, 14, 1.15), (650, 35, 1.15), (85, 120, 1.15)) {
    let pts = ()
    for i in range(0, 241) {
      let s = 0.045 * calc.pow(4500, i / 240)
      if s > 250 { break }
      pts.push((X(s), Y(sat(s, ysat, ssat, p))))
    }
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: 1.8pt)
  }

  // 点线外推
  draw.line(P(X(0.55), Y(35)), P(X(80), Y(16000)), stroke: (paint: black, thickness: 1.4pt, dash: (2pt, 3.5pt)))
  draw.line(P(X(0.09), Y(0.45)), P(X(12), Y(48)), stroke: (paint: black, thickness: 1.4pt, dash: (2pt, 3.5pt)))
  draw.line(P(X(25), Y(14)), P(X(250), Y(400)), stroke: (paint: black, thickness: 1.4pt, dash: (2pt, 3.5pt)))

  // 标注
  draw.content(P(215, 200), text(size: 11.5pt, weight: "bold")[水], anchor: "center")
  draw.content(P(215, 268), text(size: 11.5pt, weight: "bold")[肝], anchor: "center")
  draw.content(P(215, 337), text(size: 11.5pt, weight: "bold")[脂肪], anchor: "center")
})
