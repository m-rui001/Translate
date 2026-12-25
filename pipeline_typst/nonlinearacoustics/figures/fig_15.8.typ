// =====================================================================
// 图 15.8 —— 加热速率随声源功率（Source Acoustic Power）的变化（双对数）
// 原图：figures/fig_15.8.png（639×454 px）
//   纵轴 Heating Rate (W cm⁻³)（0.001–1000），横轴 Source Acoustic Power (Watts)（0.001–100）
//   Water 实线、Liver 细实线、Fat 点线；显示阈值效应与饱和
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 639
#let H = 454
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 框：log x∈[-3,2.1] → px 120..610；log y∈[-3,3] → px 385..22
#let X(x) = 120 + (610 - 120) * (calc.log(x, base: 10) + 3) / 5.1
#let Y(v) = 385 - (385 - 22) * (calc.log(v, base: 10) + 3) / 6

// 曲线模型
#let water(x) = 2.4 * calc.pow(x, 0.95) * (1 + 2.5 * calc.exp(-calc.pow((calc.log(x, base: 10) - 1.1) / 0.55, 2)))
#let liver(x) = 0.07 * calc.pow(x, 1.0) * (1 + 2.0 * calc.exp(-calc.pow((calc.log(x, base: 10) - 1.3) / 0.4, 2)))
#let fat(x) = 0.085 * calc.pow(x, 0.95)
#let liver2(x) = 0.28 * calc.pow(x, 0.98) * (1 + 1.6 * calc.exp(-calc.pow((calc.log(x, base: 10) - 1.4) / 0.45, 2)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(P(120, 22), P(120, 385), stroke: 1.4pt)
  draw.line(P(120, 385), P(615, 385), stroke: 1.4pt)

  for (lab, v) in (("1000", 1000), ("100", 100), ("10", 10), ("1", 1), ("0.1", 0.1), ("0.01", 0.01), ("0.001", 0.001)) {
    draw.line(P(120, Y(v)), P(108, Y(v)), stroke: 1.2pt)
    draw.content(P(101, Y(v)), text(size: 10.5pt, weight: "bold")[#lab], anchor: "east")
  }
  draw.content(P(30, 205), rotate(-90deg, reflow: true, text(size: 11pt, weight: "bold")[Heating Rate (W cm#super[-3])]), anchor: "center")
  for (lab, x) in (("0.001", 0.001), ("0.01", 0.01), ("0.1", 0.1), ("1", 1), ("10", 10), ("100", 100)) {
    draw.line(P(X(x), 385), P(X(x), 372), stroke: 1.1pt)
    draw.content(P(X(x), 408), text(size: 10.5pt, weight: "bold")[#lab], anchor: "center")
  }
  draw.content(P(368, 442), text(size: 11.5pt, weight: "bold")[源声功率（W）], anchor: "center")

  // 曲线：Water 上（含陡升段），Liver 中下（细实线），Fat 点线
  let w = ()
  let l = ()
  let f = ()
  for i in range(0, 241) {
    let x = 0.03 * calc.pow(3000, i / 240)
    if x > 100 { break }
    w.push((X(x), Y(water(x))))
    l.push((X(x), Y(liver(x))))
    f.push((X(x), Y(fat(x))))
  }
  draw.line(..w.map(p => P(p.at(0), p.at(1))), stroke: 1.9pt)
  draw.line(..l.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt)
  draw.line(..f.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.5pt, dash: (2pt, 3.5pt)))

  // 图例
  draw.rect(P(440, 190), P(600, 280), stroke: 1.4pt)
  draw.line(P(455, 208), P(500, 208), stroke: 1.8pt)
  draw.content(P(512, 208), text(size: 11.5pt, weight: "bold")[水], anchor: "west")
  draw.line(P(455, 234), P(500, 234), stroke: 1.2pt)
  draw.content(P(512, 234), text(size: 11.5pt, weight: "bold")[肝], anchor: "west")
  draw.line(P(455, 260), P(500, 260), stroke: (paint: black, thickness: 1.5pt, dash: (2pt, 3.5pt)))
  draw.content(P(512, 260), text(size: 11.5pt, weight: "bold")[脂肪], anchor: "west")
})
