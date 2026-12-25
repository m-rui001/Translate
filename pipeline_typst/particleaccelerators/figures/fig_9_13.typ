// 图 9.13（正文内小图）八极磁铁场：左 Bx=O(3x²y-y³), By=O(x³-3xy²)；右 Bx=O(x³-3xy²), By=-O(3x²y-y³)
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 3.34cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1276
#let H = 304
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let pole(ang, d: 88, r: 52, span: 20deg) = {
  let cx = d * calc.cos(ang)
  let cy = d * calc.sin(ang)
  let pts = ()
  for k in range(11) {
    let t = ang + 180deg + (k / 10 - 0.5) * 2 * span
    pts.push(P(cx + r * calc.cos(t), cy + r * calc.sin(t)))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 0.85pt))
  return (cx * 0.74, cy * 0.74)
}
#let octup(ox, oy, base, labels) = {
  draw.line(P(ox - 150, oy), P(ox + 120, oy), stroke: (paint: black, thickness: 0.6pt), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(ox, oy + 150), P(ox, oy - 120), stroke: (paint: black, thickness: 0.6pt), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(ox + 128, oy + 10), anchor: "south", text(7pt)[$x$])
  draw.content(P(ox + 10, oy - 122), anchor: "west", text(7pt)[$y$])
  // 四条虚线渐近线（相隔 45°）
  for k in range(4) {
    let a = base + k * 45deg + 22.5deg
    draw.line(P(ox - 155 * calc.cos(a), oy - 155 * calc.sin(a)), P(ox + 155 * calc.cos(a), oy + 155 * calc.sin(a)),
      stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
  }
  for i in range(8) {
    let ang = base + i * 45deg
    let pp = pole(ang); let lx = pp.at(0); let ly = pp.at(1)
    draw.content(P(ox + lx, oy + ly), anchor: "center", text(7.5pt, weight: "bold")[#labels.at(i)])
  }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ======== 左：Bx=O(3x²y-y³), By=O(x³-3xy²) ========
  draw.content(P(14, 128), anchor: "west", text(10.5pt)[$B_x = O (3 x^2 y - y^3)$])
  draw.content(P(14, 206), anchor: "west", text(10.5pt)[$B_y = O (x^3 - 3 x y^2)$])
  octup(392, 160, 0deg, ([N], [S], [S], [N], [N], [S], [S], [N]))
  // ======== 右：Bx=O(x³-3xy²), By=-O(3x²y-y³) ========
  draw.content(P(1000, 128), anchor: "west", text(10.5pt)[$B_x = O (x^3 - 3 x y^2)$])
  draw.content(P(1000, 206), anchor: "west", text(10.5pt)[$B_y = -O (3 x^2 y - y^3)$])
  octup(822, 160, 22.5deg, ([N], [S], [S], [N], [N], [S], [S], [N]))
})
