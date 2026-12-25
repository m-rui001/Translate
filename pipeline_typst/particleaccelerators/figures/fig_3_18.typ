// 图 3.18  场图网格：(a)(b) 直角网格单元 (ΔX, ΔY)；(c) 极坐标扇形网格 (ΔR, Δθ)
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 10.55cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let W = 327
#let H = 287
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ========== (a) 直角网格 ==========
  for k in range(7) {
    draw.line(P(12 + k * 22, 20), P(12 + k * 22, 118), stroke: (paint: black, thickness: 0.5pt))
  }
  for k in range(5) {
    draw.line(P(12, 36 + k * 18), P(144, 36 + k * 18), stroke: (paint: black, thickness: 0.5pt))
  }
  // 网格节点（中心列黑点）
  for k in range(5) {
    draw.circle(P(78, 36 + k * 18), radius: 1.1 * u, fill: black, stroke: none)
    draw.circle(P(100, 36 + k * 18), radius: 1.1 * u, fill: black, stroke: none)
  }
  // 坐标轴 X、Y 与 ΔX、ΔY
  draw.line(P(100, 72), P(144, 72), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(136, 80), anchor: "center", text(8pt)[$X$])
  draw.line(P(60, 72), P(60, 34), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(52, 36), anchor: "center", text(8pt)[$Y$])
  draw.line(P(88, 22), P(108, 22), stroke: 0.4pt)
  draw.content(P(98, 12), anchor: "center", text(7pt)[$Delta X$])
  draw.line(P(154, 44), P(154, 62), stroke: 0.4pt)
  draw.content(P(164, 54), anchor: "west", text(7pt)[$Delta Y$])
  draw.content(P(56, 88), anchor: "center", text(6pt)[$Y_("O2") = Delta Y / 2$])
  draw.content(P(80, 120), anchor: "center", text(7pt)[(a)])
  // ========== (b) 错位网格 ==========
  for k in range(7) {
    draw.line(P(176 + k * 22, 20), P(176 + k * 22, 118), stroke: (paint: black, thickness: 0.5pt))
  }
  for k in range(5) {
    draw.line(P(176, 36 + k * 18), P(308, 36 + k * 18), stroke: (paint: black, thickness: 0.5pt))
  }
  for k in range(4) {
    draw.circle(P(242, 45 + k * 18), radius: 1.1 * u, fill: black, stroke: none)
    draw.circle(P(264, 45 + k * 18), radius: 1.1 * u, fill: black, stroke: none)
  }
  draw.line(P(264, 72), P(308, 72), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(300, 80), anchor: "center", text(8pt)[$X$])
  draw.line(P(224, 72), P(224, 34), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(216, 36), anchor: "center", text(8pt)[$Y$])
  draw.line(P(252, 22), P(272, 22), stroke: 0.4pt)
  draw.content(P(262, 12), anchor: "center", text(7pt)[$Delta X$])
  draw.line(P(318, 44), P(318, 62), stroke: 0.4pt)
  draw.content(P(324, 54), anchor: "west", text(7pt)[$Delta Y$])
  draw.content(P(244, 120), anchor: "center", text(7pt)[(b)])
  // ========== (c) 极坐标扇形网格 ==========
  let cx = 60
  let cy = 262
  // 同心弧（用多段线）
  for k in range(4) {
    let r = 44 + k * 26
    let pts = ()
    for j in range(21) {
      let a = (32 + j * 3.5) * calc.pi / 180
      pts.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: black, thickness: 0.5pt))
  }
  // 径向扇形边界
  for k in range(9) {
    let a = (32 + k * 8.75) * calc.pi / 180
    draw.line(P(cx + 30 * calc.cos(a), cy - 30 * calc.sin(a)), P(cx + 150 * calc.cos(a), cy - 150 * calc.sin(a)),
      stroke: (paint: black, thickness: 0.5pt))
  }
  // 坐标轴
  draw.line(P(cx, cy), P(cx, 160), stroke: (paint: black, thickness: 0.8pt), mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(cx - 8, 152), anchor: "center", text(8pt)[$Y$])
  draw.line(P(cx, cy), P(162, 236), stroke: (paint: black, thickness: 0.8pt), mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(168, 232), anchor: "west", text(8pt)[$X$])
  // 标注点与 ΔR、Δθ、R0
  draw.circle(P(84, 172), radius: 1.1 * u, fill: black, stroke: none)
  draw.circle(P(112, 170), radius: 1.1 * u, fill: black, stroke: none)
  draw.line(P(122, 172), P(142, 172), stroke: 0.4pt)
  draw.content(P(148, 168), anchor: "west", text(7pt)[$X$])
  draw.line(P(126, 176), P(134, 194), stroke: 0.4pt)
  draw.content(P(146, 196), anchor: "west", text(7pt)[$Delta theta$])
  draw.line(P(112, 186), P(130, 196), stroke: 0.4pt)
  draw.content(P(138, 208), anchor: "west", text(7pt)[$Delta R$])
  draw.content(P(84, 180), anchor: "center", text(7pt)[$R_0$])
  draw.content(P(76, 190), anchor: "center", text(6pt)[$Y_("O2")$])
  draw.content(P(24, 226), anchor: "center", text(8pt)[$R = R M$])
  draw.content(P(60, 280), anchor: "center", text(7pt)[(c)])
})
