// =====================================================================
// 图 14.2 —— 聚焦波束几何：焦点 F、观察点 P、轴向距离 Δz 与波面 S、S₂
// 原图：figures/fig_14.2.png（592×445 px）
//   坐标 x（向上）、z（向左），原点 O；射线 F→S 过 P，直角三角形标 Δz
//   弧线 S 上有三个指向左侧的箭头；左下 S₂ 附近小弧线带两个箭头
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 592
#let H = 445
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 箭头
#let arrow(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.8pt)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let hx = b.at(0) - 12 * ux
  let hy = b.at(1) - 12 * uy
  let nx = -uy * 4.5
  let ny = ux * 4.5
  draw.line(P(hx + nx, hy + ny), P(b.at(0), b.at(1)), P(hx - nx, hy - ny), stroke: 1.8pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(555, 400), P(555, 18), stroke: 1.8pt)
  draw.line(P(555, 18), P(548, 32), stroke: 1.7pt)
  draw.line(P(555, 18), P(562, 32), stroke: 1.7pt)
  draw.content(P(555, 8), text(size: 13pt, weight: "bold")[x], anchor: "center")
  draw.line(P(555, 400), P(20, 400), stroke: 1.8pt)
  draw.line(P(20, 400), P(35, 394), stroke: 1.7pt)
  draw.line(P(20, 400), P(35, 406), stroke: 1.7pt)
  draw.content(P(555, 425), text(size: 13pt, weight: "bold")[O], anchor: "center")
  draw.content(P(20, 425), text(size: 13pt, weight: "bold")[z], anchor: "center")

  // 射线 F→S
  draw.line(P(42, 285), P(522, 65), stroke: 1.8pt)
  draw.content(P(34, 285), text(size: 13pt, weight: "bold")[F], anchor: "east")
  // S 点（在 x 轴上）
  draw.circle(P(522, 60), radius: 3.2 * u, fill: black, stroke: none)
  draw.content(P(505, 48), text(size: 13pt, weight: "bold")[S], anchor: "east")

  // 直角三角形：P 点与垂足
  draw.content(P(245, 108), text(size: 13pt, weight: "bold")[P], anchor: "center")
  draw.line(P(245, 122), P(245, 285), stroke: 1.8pt)
  draw.line(P(42, 285), P(245, 285), stroke: 1.8pt)
  draw.content(P(135, 322), text(size: 13pt, weight: "bold")[Δz], anchor: "center")

  // 波面弧 S（在右侧向原点弯曲的弧）
  let arc1 = ()
  for i in range(0, 81) {
    let t = i / 80
    // 弧从 (430,50) 到 (495,355)，向右凹
    let y = 50 + 305 * t
    let x = 430 + 55 * calc.sin(calc.pi * t) + 10 * t
    arc1.push((x, y))
  }
  draw.line(..arc1.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)
  // 弧上三个指向左侧的箭头
  arrow((498, 180), (420, 180))
  arrow((480, 62), (445, 40))
  arrow((497, 330), (430, 350))

  // 左下：S2 点与小弧
  draw.circle(P(55, 365), radius: 3.2 * u, fill: black, stroke: none)
  draw.content(P(35, 398), text(size: 13pt, weight: "bold")[S#sub[2]], anchor: "center")
  let arc2 = ()
  for i in range(0, 41) {
    let t = i / 40
    let y = 305 + 110 * t
    let x = 190 + 22 * calc.sin(calc.pi * t)
    arc2.push((x, y))
  }
  draw.line(..arc2.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)
  arrow((196, 330), (238, 308))
  arrow((196, 385), (240, 385))
})
