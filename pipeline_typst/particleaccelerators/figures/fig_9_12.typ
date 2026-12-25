// 图 9.12（正文内小图）六极磁铁场：左 Bx=2Hxy, By=H(x²-y²)；右 Bx=H(x²-y²), By=-2Hxy
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 3.53cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1296
#let H = 327
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let pole(ang, d: 92, r: 58, span: 28deg) = {
  let cx = d * calc.cos(ang)
  let cy = d * calc.sin(ang)
  let pts = ()
  for k in range(13) {
    let t = ang + 180deg + (k / 12 - 0.5) * 2 * span
    pts.push(P(cx + r * calc.cos(t), cy + r * calc.sin(t)))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 0.9pt))
  return (cx * 0.62, cy * 0.62)
}
#let sext(ox, oy, base, labels) = {
  // 坐标轴
  draw.line(P(ox - 150, oy), P(ox + 120, oy), stroke: (paint: black, thickness: 0.6pt), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(ox, oy + 160), P(ox, oy - 120), stroke: (paint: black, thickness: 0.6pt), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(ox + 128, oy + 10), anchor: "south", text(7pt)[$x$])
  draw.content(P(ox + 10, oy - 122), anchor: "west", text(7pt)[$y$])
  draw.content(P(ox - 16, oy + 16), anchor: "east", text(6pt)[$0$])
  // 三条虚线渐近线（相隔 60°）
  for k in range(3) {
    let a = base + k * 60deg + 30deg
    draw.line(P(ox - 160 * calc.cos(a), oy - 160 * calc.sin(a)), P(ox + 160 * calc.cos(a), oy + 160 * calc.sin(a)),
      stroke: (paint: black, thickness: 0.55pt, dash: "dashed"))
  }
  for i in range(6) {
    let ang = base + i * 60deg
    let pp = pole(ang); let lx = pp.at(0); let ly = pp.at(1)
    draw.content(P(ox + lx, oy + ly), anchor: "center", text(8pt, weight: "bold")[#labels.at(i)])
  }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ======== 左 ========
  draw.content(P(18, 120), anchor: "west", text(11pt)[$B_x = 2 H x y$])
  draw.content(P(18, 215), anchor: "west", text(11pt)[$B_y = H (x^2 - y^2)$])
  sext(405, 182, 30deg, ([N], [S], [S], [N], [S], [N]))
  // 左图：左上 N、右上 N、左下 S、右下 S、上/下 S·N（六极交替）
  // ======== 右 ========
  draw.content(P(1010, 120), anchor: "west", text(11pt)[$B_x = H (x^2 - y^2)$])
  draw.content(P(1010, 215), anchor: "west", text(11pt)[$B_y = -2 H x y$])
  sext(838, 182, 0deg, ([S], [N], [N], [S], [N], [S]))
})
