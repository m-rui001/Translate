// =====================================================================
// 图 15.9 —— 水、肝、脂肪中的压力幅值随源强（Source Intensity）的变化（双对数）
// 原图：figures/fig_15.9.png（700×452 px）
//   纵轴 Pressure (MPa)（0.01–10），横轴 Source Intensity (W cm⁻²)（0.01–200）
//   每组含 Fundamental（实线）与 Negative（虚线）；Water/Liver/Fat 自上而下
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 700
#let H = 452
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)
#let pl(pts, stroke: 1.6pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.4pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

// 框：log x∈[-2,2.3] → px 120..620；log y∈[-2,1] → px 385..22
#let X(x) = 120 + (620 - 120) * (calc.log(x, base: 10) + 2) / 4.3
#let Y(v) = 385 - (385 - 22) * (calc.log(v, base: 10) + 2) / 3

// 饱和曲线
#let pres(x, a, p, sat, s0, q) = a * calc.pow(x, p) / (1 + calc.pow(x / s0, q))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(P(120, 22), P(120, 385), stroke: 1.4pt)
  draw.line(P(120, 385), P(625, 385), stroke: 1.4pt)

  for (lab, v) in (("10", 10), ("1", 1), ("0.1", 0.1), ("0.01", 0.01)) {
    draw.line(P(120, Y(v)), P(108, Y(v)), stroke: 1.2pt)
    draw.content(P(101, Y(v)), text(size: 10.5pt, weight: "bold")[#lab], anchor: "east")
  }
  draw.content(P(28, 200), rotate(-90deg, reflow: true, text(size: 11.5pt, weight: "bold")[声压（MPa）]), anchor: "center")
  for (lab, x) in (("0.01", 0.01), ("0.1", 0.1), ("1", 1), ("10", 10), ("100", 100)) {
    draw.line(P(X(x), 385), P(X(x), 372), stroke: 1.1pt)
    draw.content(P(X(x), 408), text(size: 10.5pt, weight: "bold")[#lab], anchor: "center")
  }
  draw.content(P(370, 442), text(size: 11.5pt, weight: "bold")[Source Intensity (W cm#super[-2])], anchor: "center")

  // 三组曲线（Water、Liver、Fat）；每组实线 + 虚线（略低）
  for (a, p, s0, q) in ((1.25, 0.46, 55, 0.72), (0.78, 0.45, 70, 0.72), (0.38, 0.50, 95, 0.78)) {
    let solid = ()
    let dashed = ()
    for i in range(0, 261) {
      let x = 0.01 * calc.pow(20000, i / 260)
      if x > 200 { break }
      solid.push((X(x), Y(pres(x, a, p, 1, s0, q))))
      dashed.push((X(x), Y(pres(x, a * 0.93, p, 1, s0 * 0.95, q))))
    }
    pl(solid, stroke: 1.8pt)
    pl(dashed, stroke: 1.5pt, dash: (5pt, 4pt))
  }

  // 右侧名称
  draw.content(P(630, 70), text(size: 11.5pt, weight: "bold")[水], anchor: "west")
  draw.content(P(630, 112), text(size: 11.5pt, weight: "bold")[肝], anchor: "west")
  draw.content(P(630, 185), text(size: 11.5pt, weight: "bold")[脂肪], anchor: "west")

  // 图例
  draw.rect(P(390, 250), P(595, 325), stroke: 1.4pt)
  draw.line(P(405, 272), P(455, 272), stroke: 1.8pt)
  draw.content(P(468, 272), text(size: 11.5pt, weight: "bold")[基波], anchor: "west")
  draw.line(P(405, 302), P(455, 302), stroke: (paint: black, thickness: 1.5pt, dash: (5pt, 4pt)))
  draw.content(P(468, 302), text(size: 11.5pt, weight: "bold")[负压], anchor: "west")
})
