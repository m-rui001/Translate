// ============================================================
// 图 3-5：Panini 投影的光线构造
// 像平面（顶部粗线）、红色相机光线（自 Panini 投影中心发出）、
// 蓝色 Panini 投影线（自相机光线原点发出）、虚线圆与像素括号。
// 坐标沿用原图 849×332 像素。
// ============================================================
#set page(width: 849pt, height: 332pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 12pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let red = rgb(205, 50, 70)
#let blue = rgb(70, 110, 190)

#let annot(lx, ly, label, tx, ty, anchor: "center") = {
  draw.content(P(lx, ly), anchor: anchor, text(size: 12pt)[#label])
  draw.line(P(lx, ly), P(tx, ty), stroke: 1.2pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
}

// 采样圆弧
#let arc-pts(cx, cy, r, r2, t0, t1, steps: 40) = {
  let pts = ()
  for i in range(steps + 1) {
    let t = (t0 + (t1 - t0) * i / steps) * calc.pi / 180
    pts += (P(cx + r * calc.cos(t), cy + r2 * calc.sin(t)),)
  }
  pts
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 332), fill: white, stroke: none)
  // 像平面
  draw.line(P(62, 65), P(812, 65), stroke: 3.5pt + black)

  let ox = 432
  let py = 255   // Panini 投影中心（黑点）
  let cy = 190   // 相机光线原点（蓝点）

  // 红色光线：自 Panini 投影中心向像平面
  for x in (100, 155, 210, 260, 310, 360, 405, 435, 465, 510, 560, 610, 665, 720, 770) {
    draw.line(P(ox, py), P(x, 65), stroke: 0.9pt + red)
  }
  // 蓝色光线：自相机光线原点向像平面（更宽的角度）
  for x in (64, 300, 570, 810) {
    draw.line(P(435, cy), P(x, 65), stroke: 1pt + blue)
  }
  // 相机光线原点与投影中心
  draw.circle(P(435, cy), radius: 6.5, fill: blue, stroke: none)
  draw.circle(P(ox, py), radius: 6.5, fill: black, stroke: none)
  // 两点之间的竖直连线
  draw.line(P(ox, cy), P(ox, py), stroke: 1.2pt + black)
  // 虚线圆（Panini 投影半径）
  draw.line(..arc-pts(ox, 238, 78, 82, 0, 360, steps: 64), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  // 像平面上的像素括号
  draw.line(
    ..(P(255, 42), P(255, 50), P(432, 50), P(610, 50), P(610, 42)),
    stroke: 1.5pt + black,
  )
  draw.line(
    ..(P(432, 50), P(432, 38), P(410, 42), P(432, 46), P(454, 42), P(432, 38)),
    stroke: 1.5pt + black,
  )
  draw.content(P(432, 27), anchor: "center", text(size: 12pt)[图像像素])

  // 标注
  annot(105, 52, "像平面", 105, 62)
  annot(145, 270, "相机光线", 310, 200)
  annot(140, 287, "相机光线原点", 428, 196)
  annot(642, 258, "Panini 投射线", 515, 205)
  annot(655, 276, "Panini 距离", 490, 255)
  annot(668, 293, "Panini 投影中心", 445, 265)

  draw.line(P(14, 317), P(833, 317), stroke: 4pt + rgb(0, 71, 49))
})
