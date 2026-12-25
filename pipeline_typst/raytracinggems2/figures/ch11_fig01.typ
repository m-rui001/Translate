// ============================================================
// 图 11-1：能量穿过参与介质时的四类事件
// 四栏：Absorption / Out-Scattering / Emission / In-Scattering。
// 蓝箭头为光线，绿色球为介质粒子，波浪线为吸收/发射能量。
// 坐标沿用原图 849×200 像素。
// ============================================================
#set page(width: 849pt, height: 200pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(40, 140, 205)
#let green = rgb(150, 200, 40)

// 波浪线（吸收/发射）
#let wavy(x0, y0, x1, y1, n: 30) = {
  let pts = ()
  for i in range(n + 1) {
    let t = i / n
    let x = x0 + (x1 - x0) * t
    let y = y0 + (y1 - y0) * t + 3.5 * calc.sin(t * 4 * calc.pi)
    pts += (P(x, y),)
  }
  pts
}
#let particle(cx, cy) = {
  draw.circle(P(cx, cy), radius: 16, fill: green, stroke: 1.2pt + rgb(90, 130, 20))
  // 原图球心带交叉线标记
  draw.line(P(cx - 8, cy - 8), P(cx + 8, cy + 8), stroke: 1.2pt + rgb(60, 90, 15))
  draw.line(P(cx - 8, cy + 8), P(cx + 8, cy - 8), stroke: 1.2pt + rgb(60, 90, 15))
}
#let arrow(x0, y0, x1, y1, col: blue, w: 3pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: w + col, mark: (end: "stealth", scale: 0.65, fill: col))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 200), fill: white, stroke: none)
  let cy = 62

  // ---- 1) Absorption ----
  arrow(28, cy, 102, cy)
  particle(124, cy)
  draw.line(..wavy(130, cy - 20, 168, 12), stroke: 1.5pt + blue)
  draw.line(..wavy(142, cy - 20, 188, 16), stroke: 1.5pt + blue)
  arrow(148, cy, 205, cy)
  draw.content(P(200, cy - 6), anchor: "west", text(size: 13pt)[$d$])
  draw.content(P(120, 132), anchor: "center", text(size: 16pt)[Absorption])

  // ---- 2) Out-Scattering ----
  arrow(232, cy, 308, cy)
  particle(330, cy)
  for ang in (-90, -55, -25, 25, 55, 90) {
    let a = ang * calc.pi / 180
    draw.line(P(330 + 18 * calc.cos(a), cy + 18 * calc.sin(a)), P(330 + 46 * calc.cos(a), cy + 46 * calc.sin(a)), stroke: 1.5pt + blue)
  }
  arrow(358, cy, 418, cy)
  draw.content(P(412, cy - 6), anchor: "west", text(size: 13pt)[$d$])
  draw.content(P(330, 132), anchor: "center", text(size: 16pt)[Out-Scattering])

  // ---- 3) Emission ----
  arrow(442, cy, 516, cy)
  particle(538, cy)
  arrow(560, cy, 626, cy)
  draw.content(P(620, cy - 6), anchor: "west", text(size: 13pt)[$d$])
  draw.content(P(538, 132), anchor: "center", text(size: 16pt)[Emission])

  // ---- 4) In-Scattering ----
  particle(742, cy)
  for ang in (-90, -50, -20, 20, 50, 90, 140) {
    let a = ang * calc.pi / 180
    draw.line(P(742 + 46 * calc.cos(a), cy + 46 * calc.sin(a)), P(742 + 19 * calc.cos(a), cy + 19 * calc.sin(a)), stroke: 1.5pt + blue,
      mark: (end: "stealth", scale: 0.45, fill: blue))
  }
  arrow(766, cy, 826, cy)
  draw.content(P(820, cy - 6), anchor: "west", text(size: 13pt)[$d$])
  draw.content(P(742, 132), anchor: "center", text(size: 16pt)[In-Scattering])

  draw.line(P(14, 186), P(836, 186), stroke: 4pt + rgb(0, 71, 49))
})
