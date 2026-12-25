// =====================================================================
// 图 1.2 —— 有限振幅波传播中波形畸变与各特征点移动示意
// 原图：figures/fig_1.2.png（1044×257 px）
//   实线：非线性畸变后的波形；虚线：初始小振幅正弦波（对照）
//   横轴 x；纵轴 v（速度扰动），零点在左端；特征点 C/C'、D、B、L/L'、G、H
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1044
#let H = 257
#let u = 15 / W // 画布宽 15 cm
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.2pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.2pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

// 初始正弦（虚线）：周期约 470 px，振幅 100 px，零点在 x≈22, 257, 492, 727, 962
// 起点向下（先波谷），与 mastership 原图一致
#let base(x) = 125 + 100 * calc.sin(2 * calc.pi * (x - 22) / 470)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(22, 18), P(22, 236), stroke: 1.1pt)
  draw.line(P(22, 125), P(1030, 125), stroke: 1.1pt)

  // 初始波形（虚线）
  let dashed = ()
  for i in range(0, 401) {
    let x = 22 + i * 2.5
    dashed.push((x, base(x)))
  }
  pline(dashed, dash: (5pt, 3pt))

  // 非线性畸变波形（实线）：波峰/波谷相位发生偏移，陡化
  // 参数方程：x(θ) 加二次谐波相位调制，y(θ) 以基波为主并带轻微幅度不对称
  let solid = ()
  for i in range(0, 401) {
    let th = -0.30 + i * 2 * calc.pi * 1.02 / 400
    let x = 22 + 470 * (th + 0.30) / (2 * calc.pi) + 22 * calc.sin(2 * th) - 8 * calc.cos(2 * th) + 8
    let y = 125 + 98 * calc.sin(th) * (1 + 0.07 * calc.cos(th))
    solid.push((x, y))
  }
  pline(solid, stroke: 1.5pt)

  // ---------------- 特征点与竖向虚线 ----------------
  // 波峰处 C'（实线）与 C₁'（虚线）
  draw.line(P(146, 178), P(146, 125), stroke: 0.9pt)
  draw.line(P(160, 178), P(160, 125), stroke: 0.9pt)
  draw.content(P(137, 191), text(size: 9pt, style: "italic")[C'], anchor: "center")
  draw.content(P(170, 191), text(size: 9pt, style: "italic")[C₁'], anchor: "center")

  // 中点 D / B
  draw.content(P(303, 141), text(size: 9pt, style: "italic")[D], anchor: "center")
  draw.content(P(479, 142), text(size: 9pt, style: "italic")[B], anchor: "center")

  // 波谷处 L'（实线）与 L₁'（虚线）
  draw.line(P(655, 187), P(655, 125), stroke: 0.9pt)
  draw.line(P(671, 187), P(671, 125), stroke: 0.9pt)
  draw.content(P(655, 199), text(size: 9pt, style: "italic")[L'], anchor: "center")
  draw.content(P(688, 199), text(size: 9pt, style: "italic")[L₁'], anchor: "center")

  // 第二波峰处 L₁ / L
  draw.line(P(844, 40), P(844, 62), stroke: 0.9pt)
  draw.content(P(812, 27), text(size: 9pt, style: "italic")[L₁], anchor: "center")
  draw.content(P(852, 27), text(size: 9pt, style: "italic")[L], anchor: "center")

  // G / H 零点
  draw.content(P(749, 141), text(size: 9pt, style: "italic")[G], anchor: "center")
  draw.content(P(958, 142), text(size: 9pt, style: "italic")[H], anchor: "center")

  // 第一波峰上方 C / C₁
  draw.content(P(365, 26), text(size: 9pt, style: "italic")[C], anchor: "center")
  draw.content(P(408, 24), text(size: 9pt, style: "italic")[C₁], anchor: "center")

  // 纵轴标注
  draw.content(P(8, 30), text(size: 9pt, style: "italic")[v], anchor: "center")
  draw.content(P(11, 125), text(size: 9pt)[0], anchor: "center")
  draw.content(P(7, 228), text(size: 9pt, style: "italic")[v], anchor: "center")
  draw.content(P(1037, 136), text(size: 9pt, style: "italic")[x], anchor: "center")
})
