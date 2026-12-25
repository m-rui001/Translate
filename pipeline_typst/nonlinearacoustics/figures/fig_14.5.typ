// =====================================================================
// 图 14.5 —— 颗粒密度 n 随 z 的分布（与图 14.4 同一内容）
// 原图：figures/fig_14.5.png（724×908 px，与 14.4 相同扫描）
//   (a) p₀=1000/2000 Pa；(b) p₀=100/500 Pa；Epstein 虚线、Boltzmann 实线
// 坐标沿用原图像素（左上原点，y 向下）；曲线按高斯/周期势近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 724
#let H = 908
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)
#let pl(pts, stroke: 1.5pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.4pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

#let AX(z) = 85 + (480 - 85) * (z + 0.18) / 0.38
#let AY(n) = 365 - (365 - 45) * n / 80
#let BX(z) = 85 + (480 - 85) * (z + 1) / 2
#let BY(n) = 835 - (835 - 490) * n / 20

#let a2k(z) = 64 * calc.exp(-calc.pow(z / 0.035, 2))
#let a1k(z) = 32 * calc.exp(-calc.pow(z / 0.045, 2))
#let a2ke(z) = 60 * calc.exp(-calc.pow(z / 0.050, 2))
#let a1ke(z) = 30 * calc.exp(-calc.pow(z / 0.060, 2))
#let b500(z) = 16 * (calc.exp(-calc.pow(z / 0.14, 2)) + calc.exp(-calc.pow((calc.abs(z) - 1.0) / 0.14, 2)))
#let b100(z) = 1.1 + 1.7 * calc.pow(calc.abs(calc.cos(calc.pi * z)), 3.0)
#let b100e(z) = 1.05 + 1.75 * calc.pow(calc.abs(calc.cos(calc.pi * z)), 1.0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  draw.content(P(58, 48), text(size: 13pt, weight: "bold")[(a)], anchor: "west")
  draw.rect(P(85, 45), P(480, 365), stroke: 1.3pt)
  for (lab, z) in (("−0.15", -0.15), ("−0.1", -0.1), ("−0.05", -0.05), ("0", 0), ("0.05", 0.05), ("0.1", 0.1), ("0.15", 0.15), ("0.2", 0.2)) {
    draw.line(P(AX(z), 365), P(AX(z), 376), stroke: 1pt)
    draw.content(P(AX(z), 394), text(size: 10pt, weight: "bold")[#lab], anchor: "center")
  }
  draw.content(P(282, 425), text(size: 12pt, weight: "bold")[z (mm)], anchor: "center")
  for n in range(0, 9) {
    let nv = n * 10
    draw.line(P(85, AY(nv)), P(74, AY(nv)), stroke: 1pt)
    draw.content(P(66, AY(nv)), text(size: 10pt, weight: "bold")[#nv], anchor: "east")
  }
  draw.content(P(30, 205), rotate(-90deg, reflow: true, text(size: 12pt, weight: "bold")[Particle Density n (10#super[10] m#super[-3])]), anchor: "center")
  let a2 = ()
  let a2e = ()
  let a1 = ()
  let a1e = ()
  for i in range(0, 301) {
    let z = -0.18 + 0.38 * i / 300
    a2.push((AX(z), AY(a2k(z))))
    a2e.push((AX(z), AY(a2ke(z))))
    a1.push((AX(z), AY(a1k(z))))
    a1e.push((AX(z), AY(a1ke(z))))
  }
  pl(a2e, stroke: 1.4pt, dash: (8pt, 5pt))
  pl(a1e, stroke: 1.4pt, dash: (8pt, 5pt))
  pl(a2, stroke: 1.6pt)
  pl(a1, stroke: 1.6pt)
  draw.line(P(320, 75), P(365, 75), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 5pt)))
  draw.content(P(375, 75), text(size: 11pt, weight: "bold")[Epstein], anchor: "west")
  draw.line(P(320, 100), P(365, 100), stroke: 1.6pt)
  draw.content(P(375, 100), text(size: 11pt, weight: "bold")[Boltzmann], anchor: "west")
  draw.content(P(360, 160), text(size: 11pt, weight: "bold")[p#sub[0]=2000 Pa], anchor: "west")
  draw.content(P(360, 240), text(size: 11pt, weight: "bold")[p#sub[0]=1000 Pa], anchor: "west")

  // ================= (b) =================
  draw.content(P(58, 480), text(size: 13pt, weight: "bold")[(b)], anchor: "west")
  draw.rect(P(85, 490), P(480, 835), stroke: 1.3pt)
  for (lab, z) in (("−1", -1), ("−0.75", -0.75), ("−0.5", -0.5), ("−0.25", -0.25), ("0", 0), ("0.25", 0.25), ("0.5", 0.5), ("0.75", 0.75), ("1", 1)) {
    draw.line(P(BX(z), 835), P(BX(z), 846), stroke: 1pt)
    draw.content(P(BX(z), 864), text(size: 10pt, weight: "bold")[#lab], anchor: "center")
  }
  draw.content(P(282, 895), text(size: 12pt, weight: "bold")[z (mm)], anchor: "center")
  for (lab, n) in (("0", 0), ("2.5", 2.5), ("5", 5), ("7.5", 7.5), ("10", 10), ("12.5", 12.5), ("15", 15), ("17.5", 17.5), ("20", 20)) {
    draw.line(P(85, BY(n)), P(74, BY(n)), stroke: 1pt)
    draw.content(P(66, BY(n)), text(size: 10pt, weight: "bold")[#lab], anchor: "east")
  }
  draw.content(P(30, 660), rotate(-90deg, reflow: true, text(size: 12pt, weight: "bold")[Particle Density n (10#super[10] m#super[-3])]), anchor: "center")
  let b5 = ()
  let b5e = ()
  let b1 = ()
  let b1e = ()
  for i in range(0, 401) {
    let z = -1 + 2 * i / 400
    b5.push((BX(z), BY(calc.min(b500(z), 20))))
    b5e.push((BX(z), BY(calc.min(b500(z) * 0.96 + 0.2, 20))))
    b1.push((BX(z), BY(b100(z))))
    b1e.push((BX(z), BY(b100e(z))))
  }
  pl(b5, stroke: 1.6pt)
  pl(b5e, stroke: 1.4pt, dash: (8pt, 5pt))
  pl(b1, stroke: 1.6pt)
  pl(b1e, stroke: 1.4pt, dash: (8pt, 5pt))
  draw.line(P(320, 520), P(365, 520), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 5pt)))
  draw.content(P(375, 520), text(size: 11pt, weight: "bold")[Epstein], anchor: "west")
  draw.line(P(320, 545), P(365, 545), stroke: 1.6pt)
  draw.content(P(375, 545), text(size: 11pt, weight: "bold")[Boltzmann], anchor: "west")
  draw.content(P(360, 625), text(size: 11pt, weight: "bold")[p#sub[0]=500 Pa], anchor: "west")
  draw.content(P(360, 740), text(size: 11pt, weight: "bold")[p#sub[0]=100 Pa], anchor: "west")
})
