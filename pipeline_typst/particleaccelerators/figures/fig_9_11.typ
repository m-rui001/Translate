// 图 9.11（正文内小图）四极磁铁场：左 Bx=Gy, By=Gx；右 Bx=Gx, By=-Gy
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 3.33cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1245
#let H = 296
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
// 单个极面：圆心在距原点 d 处、半径 r、朝原点凹的圆弧；返回标签位置
#let pole(ang, d: 78, r: 52, span: 38deg) = {
  let cx = d * calc.cos(ang)
  let cy = d * calc.sin(ang)
  let pts = ()
  for k in range(13) {
    let t = ang + 180deg + (k / 12 - 0.5) * 2 * span
    pts.push(P(cx + r * calc.cos(t), cy + r * calc.sin(t)))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 0.9pt))
  return (cx * 0.58, cy * 0.58)
}
// 画一幅四极场图
#let quad(ox, oy, base, labels) = {
  // 直角坐标轴
  draw.line(P(ox - 150, oy), P(ox + 120, oy), stroke: (paint: black, thickness: 0.6pt), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(ox, oy + 150), P(ox, oy - 105), stroke: (paint: black, thickness: 0.6pt), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(ox + 128, oy + 10), anchor: "south", text(7pt)[$x$])
  draw.content(P(ox + 10, oy - 108), anchor: "west", text(7pt)[$y$])
  // 交叉的虚线双曲线渐近线（45°与 135°）
  draw.line(P(ox - 150, oy + 150), P(ox + 150, oy - 150), stroke: (paint: black, thickness: 0.55pt, dash: "dashed"))
  draw.line(P(ox - 150, oy - 150), P(ox + 150, oy + 150), stroke: (paint: black, thickness: 0.55pt, dash: "dashed"))
  // 四个极面与 N/S 标签
  for i in range(4) {
    let ang = base + i * 90deg
    let pp = pole(ang); let lx = pp.at(0); let ly = pp.at(1)
    draw.content(P(ox + lx * 1.5, oy + ly * 1.5), anchor: "center", text(8pt, weight: "bold")[#labels.at(i)])
  }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ======== 左：Bx=Gy, By=Gx ========
  draw.content(P(16, 68), anchor: "west", text(11pt)[$B_x = frac(partial V, partial x) = G y$])
  draw.content(P(16, 176), anchor: "west", text(11pt)[$B_y = frac(partial V, partial y) = G x$])
  quad(376, 148, 45deg, ([S], [N], [N], [S]))
  // 左图 S 在左上、N 在右上、N 在左下、S 在右下
  // ======== 右：Bx=Gx, By=-Gy ========
  draw.content(P(1028, 84), anchor: "west", text(11pt)[$B_x = G x$])
  draw.content(P(1028, 172), anchor: "west", text(11pt)[$B_y = -G y$])
  quad(810, 148, 0deg, ([S], [N], [S], [N]))
})
