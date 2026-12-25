// 图 4.8  两幅不变曲线/相空间等值线（黄、橙、紫同心闭合曲线）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 6.02cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 326
#let H = 151
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let yellow = rgb("#d8b020")
#let orange = rgb("#d07020")
#let purple = rgb("#5a2d9c")
#let panel(ox) = {
  draw.rect(P(ox, 16), P(ox + 148, 134), stroke: 0.4pt, fill: none)
  let cx = ox + 74
  let cy = 75
  for k in range(1, 7) {
    let rx = k * 9.5
    let ry = k * 8
    let pts = ()
    for j in range(37) {
      let a = j / 36 * 2 * calc.pi
      let r2 = 1 + 0.08 * calc.sin(2 * a + 2.0)
      pts.push(P(cx + rx * r2 * calc.cos(a), cy + ry * r2 * calc.sin(a)))
    }
    let col = if k >= 5 { yellow } else if k >= 3 { orange } else { purple }
    draw.line(..pts, stroke: (paint: col, thickness: 0.6pt))
  }
  draw.line(P(cx, 20), P(cx, 130), stroke: (paint: black, thickness: 0.3pt, dash: "dotted"))
  draw.line(P(ox + 4, cy), P(ox + 144, cy), stroke: (paint: black, thickness: 0.3pt, dash: "dotted"))
  draw.content(P(ox + 74, 144), anchor: "center", text(4pt)[$X_("Lab")$ [m]])
  draw.content(P(ox + 6, cy - 30), anchor: "center", text(4pt)[$Y_("Lab")$])
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(8)
  panel(172)
})
