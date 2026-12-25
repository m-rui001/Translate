// =====================================================================
// 图 5.6 —— 弱色散/弛豫介质的相速度 c₁(ω)/c₀ 与衰减系数 c₀α₁(ω)/ω₀
// 原图：figures/fig_5.6.png（1036×371 px）
//   (a) 纵轴 c₁(ω)/c₀（0–6）；(b) 纵轴 c₀α₁(ω)/ω₀（0–3）
//   两幅横轴均为 ω/ω₀（0–3）；实线为含耗散曲线，虚线为理想/共振极限
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似函数采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1036
#let H = 371
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.7pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.5pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

// 面板 (a) 框：x∈[0,3] → px 75..490；y∈[0,6] → px 330..25
#let AX(x) = 75 + (490 - 75) * x / 3
#let AY(v) = 330 - (330 - 25) * v / 6
// 面板 (b) 框：x∈[0,3] → px 575..1005；y∈[0,3] → px 330..25
#let BX(x) = 575 + (1005 - 575) * x / 3
#let BY(v) = 330 - (330 - 25) * v / 3

// 相速度曲线
#let c1(x) = {
  if x < 1.0 { 0.75 - 0.35 * x * x }
  else if x < 1.37 { 0.4 + 4.65 * calc.exp(-calc.pow((1.37 - x) / 0.19, 2)) }
  else { 1.05 + 4.0 * calc.exp(-calc.pow((x - 1.37) / 0.14, 2)) }
}
// 衰减曲线
#let a1(x) = {
  if x < 0.88 { 0.001 + 0.015 * calc.exp(-calc.pow((0.88 - x) / 0.18, 2)) }
  else if x < 1.05 { 0.02 + 2.38 * calc.exp(-calc.pow((1.05 - x) / 0.085, 2)) }
  else { 2.4 / (1 + calc.pow((x - 1.05) / 0.18, 2)) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  draw.rect(P(75, 25), P(490, 330), stroke: 1.2pt)
  for i in range(0, 7) {
    let xv = i * 0.5
    let xp = AX(xv)
    draw.line(P(xp, 330), P(xp, 338), stroke: 1pt)
    draw.content(P(xp, 356), text(size: 10pt)[#(if i == 0 {0} else if i == 6 {3} else {xv})], anchor: "center")
  }
  for i in range(0, 7) {
    let yp = AY(i)
    draw.line(P(75, yp), P(66, yp), stroke: 1pt)
    draw.content(P(59, yp), text(size: 10pt)[#i], anchor: "east")
  }
  draw.content(P(282, 388), text(size: 11pt)[ω/ω#sub[0]], anchor: "center")
  draw.content(P(30, 175), rotate(-90deg, reflow: true, text(size: 10.5pt, weight: "bold")[$c_1 (omega) slash c_0$]), anchor: "center")
  draw.content(P(104, 55), text(size: 11pt)[(a)], anchor: "center")

  let pa = ()
  for i in range(0, 301) {
    let x = 3 * i / 300
    pa.push((AX(x), AY(c1(x))))
  }
  pline(pa, stroke: 1.8pt)
  // 虚线：x=1 处从 0 竖直上升；x=1.5 处从 2.4 竖直下落
  draw.line(P(AX(0.98), AY(0.38)), P(AX(1.0), AY(6)), stroke: (paint: black, thickness: 1.4pt, dash: (7pt, 5pt)))
  draw.line(P(AX(1.37), AY(6)), P(AX(1.5), AY(2.4)), stroke: 1.4pt + luma(0))
  draw.line(P(AX(1.5), AY(2.3)), P(AX(1.52), AY(0)), stroke: (paint: black, thickness: 1.4pt, dash: (7pt, 5pt)))

  // ================= (b) =================
  draw.rect(P(575, 25), P(1005, 330), stroke: 1.2pt)
  for i in range(0, 7) {
    let xv = i * 0.5
    let xp = BX(xv)
    draw.line(P(xp, 330), P(xp, 338), stroke: 1pt)
    draw.content(P(xp, 356), text(size: 10pt)[#(if i == 0 {0} else if i == 6 {3} else {xv})], anchor: "center")
  }
  for i in range(0, 7) {
    let v = i * 0.5
    let yp = BY(v)
    draw.line(P(575, yp), P(566, yp), stroke: 1pt)
    draw.content(P(558, yp), text(size: 10pt)[#v], anchor: "east")
  }
  draw.content(P(790, 388), text(size: 11pt)[ω/ω#sub[0]], anchor: "center")
  draw.content(P(522, 175), rotate(-90deg, reflow: true, text(size: 10.5pt, weight: "bold")[$c_0 alpha_1 (omega) slash omega_0$]), anchor: "center")
  draw.content(P(610, 55), text(size: 11pt)[(b)], anchor: "center")

  let pb = ()
  for i in range(0, 301) {
    let x = 3 * i / 300
    pb.push((BX(x), BY(a1(x))))
  }
  pline(pb, stroke: 1.8pt)
  // 虚线参考线：x≈1.02 竖直上升；x=1.42 竖直下降
  draw.line(P(BX(1.0), AY(1.2) / 6 * 3), P(BX(1.02), BY(3)), stroke: (paint: black, thickness: 1.4pt, dash: (7pt, 5pt)))
  draw.line(P(BX(1.42), BY(0.15)), P(BX(1.44), BY(0)), stroke: (paint: black, thickness: 1.4pt, dash: (7pt, 5pt)))
})
