// 图 8.11  90° 扇形磁铁：动量 p'>p0、p0、p''<p0 的轨道、偏转半径 ρ0 与 Δρ
// 原图 709×499 px，蓝/黑线稿
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 9.15cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt)
#let W = 709
#let H = 499
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let blue = rgb("#2647b8")

#let arc(cx, cy, r, a0, a1, n: 70) = range(n + 1).map(i => {
  let t = (a0 + (a1 - a0) * i / n) * calc.pi / 180
  P(cx + r * calc.cos(t), cy - r * calc.sin(t))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ox = 372
  let oy = 448
  // 磁铁边界（90° 扇形，径向边与内外弧）
  let re = 445
  let ri = 218
  let aL = 120
  let aR = 60
  // 左右径向边（从内弧端到外弧端）
  draw.line(P(ox + ri * calc.cos(aL * calc.pi / 180), oy - ri * calc.sin(aL * calc.pi / 180)),
    P(ox + re * calc.cos(aL * calc.pi / 180), oy - re * calc.sin(aL * calc.pi / 180)), stroke: 1.5pt)
  draw.line(P(ox + ri * calc.cos(aR * calc.pi / 180), oy - ri * calc.sin(aR * calc.pi / 180)),
    P(ox + re * calc.cos(aR * calc.pi / 180), oy - re * calc.sin(aR * calc.pi / 180)), stroke: 1.5pt)
  // 外弧、内弧
  draw.line(..arc(ox, oy, re, aR, aL), stroke: 1.5pt)
  draw.line(..arc(ox, oy, ri, aR, aL), stroke: 1.5pt)
  // 三条轨迹：p'（半径大、中心在 O 下方）、p0、p''（半径小）
  draw.line(..arc(ox, oy + 36, 446, 8, 172), stroke: (paint: blue, thickness: 1.6pt))
  draw.line(..arc(ox, oy, 410, 8, 172), stroke: (paint: blue, thickness: 1.6pt))
  draw.line(..arc(ox, oy - 40, 330, 8, 172), stroke: (paint: blue, thickness: 1.6pt))
  // O 点与虚线径向延长线
  draw.line(P(ox, oy), P(ox + ri * calc.cos(aL * calc.pi / 180), oy - ri * calc.sin(aL * calc.pi / 180)),
    stroke: (paint: blk, thickness: 0.9pt, dash: "dotted"))
  draw.line(P(ox, oy), P(ox + ri * calc.cos(aR * calc.pi / 180), oy - ri * calc.sin(aR * calc.pi / 180)),
    stroke: (paint: blk, thickness: 0.9pt, dash: "dotted"))
  draw.circle(P(ox, oy), radius: 4 * u, fill: blk, stroke: none)
  draw.content(P(ox, oy + 28), anchor: "center", text(size: 13pt)[$O$])
  // ρ0 箭头（沿中心轴向上）
  let ry0 = oy - 290
  draw.line(P(ox, oy), P(ox, ry0), stroke: 1.3pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(ox + 32, oy - 175), anchor: "west", text(size: 12pt)[$rho_0$])
  // Δρ 标注（顶部中心轴附近）
  draw.line(P(ox + 18, 46), P(ox + 18, 112), stroke: 1.3pt, mark: (start: "stealth", end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(ox + 50, 78), anchor: "west", text(size: 12pt)[$Delta rho$])
  // 角度 θ（左）与 α（右）
  draw.line(..arc(ox, oy, 112, 92, 120), stroke: 1.1pt)
  draw.content(P(ox - 36, oy - 118), anchor: "center", text(size: 11pt)[$theta$])
  draw.line(..arc(ox, oy, 150, 60, 90), stroke: 1.1pt)
  draw.content(P(ox + 36, oy - 132), anchor: "center", text(size: 11pt)[$alpha$])
  // 两侧 90° 角弧
  let exL = (ox + re * calc.cos(aL * calc.pi / 180), oy - re * calc.sin(aL * calc.pi / 180))
  draw.line(..range(0, 12).map(i => {
    let t = (aL - 42 + i * 2.5) * calc.pi / 180
    P(exL.at(0) + 55 * calc.cos(t), exL.at(1) - 55 * calc.sin(t))
  }), stroke: 1.1pt)
  draw.content(P(exL.at(0) + 66, exL.at(1) + 60), anchor: "center", text(size: 11pt)[$90 degree$])
  let exR = (ox + re * calc.cos(aR * calc.pi / 180), oy - re * calc.sin(aR * calc.pi / 180))
  draw.line(..range(0, 12).map(i => {
    let t = (aR - 2.5 + i * 2.5) * calc.pi / 180
    P(exR.at(0) + 55 * calc.cos(t), exR.at(1) - 55 * calc.sin(t))
  }), stroke: 1.1pt)
  draw.content(P(exR.at(0) - 62, exR.at(1) + 56), anchor: "center", text(size: 11pt)[$90 degree$])
  // 动量标签
  draw.content(P(52, 160), anchor: "center", text(size: 12pt)[$p' > p_0$])
  draw.content(P(68, 250), anchor: "center", text(size: 12pt)[$p_0$])
  draw.content(P(88, 352), anchor: "center", text(size: 12pt)[$p'' < p_0$])
  // 外/内弧上的蓝色箭头（逆时针方向）
  let ang = 85 * calc.pi / 180
  draw.line(P(ox + 300 * calc.cos(ang), oy - 300 * calc.sin(ang)), P(ox + 330 * calc.cos(ang), oy - 330 * calc.sin(ang)),
    stroke: (paint: blue, thickness: 1.4pt), mark: (end: "stealth", fill: blue, scale: 0.45))
  draw.line(P(ox + 390 * calc.cos(ang), oy - 390 * calc.sin(ang)), P(ox + 420 * calc.cos(ang), oy - 420 * calc.sin(ang)),
    stroke: (paint: blue, thickness: 1.4pt), mark: (end: "stealth", fill: blue, scale: 0.45))
})
