// =====================================================================
// 图 3.8 —— 全氟化合物/水体系浊点（或相分离温度）T 随组成的变化
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_8.png（1031×474 px）
//
// 两个并排散点图：
//   (a) T–w(C12F25)（全氟链质量分数 0–0.25）：○ 空心圆、▲ 三角、★ 星形、■ 方形四组数据；
//   (b) T–10^-4 w(water)（水含量 0–8）：■ 方形一组数据，T 随含水量近似线性升高。
// 标记坐标由原图像素逐点量取后直接绘制。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 18 / 1031
#set page(width: 18cm, height: 474 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let lw(px) = px * u * 28.346 * 1pt

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------
#let circ(x, y, r: 4.2, w: 1.4) = draw.circle(P(x, y), radius: r * u,
  fill: none, stroke: stroke(paint: rgb("#111111"), thickness: lw(w)))
#let square(x, y, r: 4.6) = draw.rect(P(x - r, y - r), P(x + r, y + r),
  fill: rgb("#111111"), stroke: none)
#let tri(x, y, r: 6.2) = draw.line(
  P(x, y - r), P(x + r * 0.9, y + r * 0.75), P(x - r * 0.9, y + r * 0.75),
  close: true, fill: rgb("#111111"), stroke: none)
#let star(x, y, r: 6.5) = {
  let pts = ()
  for k in range(0, 10) {
    let a = (-90 + k * 36) * 1deg
    let rr = if calc.even(k) { r } else { r * 0.42 }
    pts.push(P(x + rr * calc.cos(a), y + rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: rgb("#111111"), stroke: none)
}
// 坐标轴与刻度
#let axis-panel(ox, oy, ex, yt, yticks: (), ylabs: (), xticks: (), xlabs: ()) = {
  draw.line(P(ox, oy), P(ex, oy), stroke: stroke(paint: rgb("#111111"), thickness: lw(1.6)))
  draw.line(P(ox, oy), P(ox, yt), stroke: stroke(paint: rgb("#111111"), thickness: lw(1.6)))
  for (i, y) in yticks.enumerate() {
    draw.line(P(ox - 7, y), P(ox, y), stroke: stroke(paint: rgb("#111111"), thickness: lw(1.4)))
    draw.content(P(ox - 12, y), text(size: 11pt, ylabs.at(i)), anchor: "east")
  }
  for (i, x) in xticks.enumerate() {
    draw.line(P(x, oy), P(x, oy + 7), stroke: stroke(paint: rgb("#111111"), thickness: lw(1.4)))
    draw.content(P(x, oy + 22), text(size: 11pt, xlabs.at(i)), anchor: "center")
  }
}
#let panel-tag(x, y, letter) = {
  draw.circle(P(x, y), radius: 14 * u, fill: none, stroke: stroke(paint: rgb("#111111"), thickness: lw(1.5)))
  draw.content(P(x, y), text(size: 13pt, style: "italic", weight: "bold", letter), anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(1031, 474), fill: white, stroke: none)

  // ================= 面板 (a) =================
  panel-tag(27, 28, "a")
  axis-panel(86, 389, 495, 72,
    yticks: (123, 201, 280, 358), ylabs: ("360", "355", "350", "345"),
    xticks: (88, 167, 248, 328, 408, 491), xlabs: ("0.00", "0.05", "0.10", "0.15", "0.20", "0.25"))
  draw.content(P(32, 230), box(width: 18pt, height: 55pt,
    align(center + horizon, rotate(-90deg, origin: center, box(width: 60pt, text(size: 12pt)[T / K])))), anchor: "center")
  draw.content(P(291, 448), text(size: 12pt)[w#sub[C12F25]], anchor: "center")

  // 空心圆（一组）
  let circles-a = ((98, 202), (102, 218), (107, 298), (116, 316), (134, 234), (134, 327),
    (160, 320), (184, 315), (194, 230), (217, 305), (244, 295), (260, 210), (290, 281),
    (326, 200), (357, 259), (401, 244), (420, 176), (472, 215))
  for (x, y) in circles-a { circ(x, y) }
  // 三角形
  let tris-a = ((98, 202), (100, 256), (114, 254), (132, 260), (154, 268), (166, 254),
    (205, 260), (250, 250), (260, 250), (321, 238), (364, 230), (440, 212))
  for (x, y) in tris-a { tri(x, y) }
  // 星形
  let stars-a = ((100, 256), (114, 274), (282, 310), (333, 294), (357, 259))
  for (x, y) in stars-a { star(x, y) }
  // 方形
  let squares-a = ((95, 239), (105, 325), (115, 325), (132, 373), (194, 365), (212, 356),
    (233, 356), (257, 341), (328, 278), (352, 278), (437, 231), (441, 247), (478, 200))
  for (x, y) in squares-a { square(x, y) }

  // ================= 面板 (b) =================
  panel-tag(548, 28, "b")
  axis-panel(608, 389, 1012, 68,
    yticks: (69, 109, 149, 189, 229, 269, 309, 349, 389), ylabs: ("350", "340", "330", "320", "310", "300", "290", "280", "270"),
    xticks: (706, 807, 909, 1012), xlabs: ("2", "4", "6", "8"))
  draw.content(P(554, 230), box(width: 18pt, height: 55pt,
    align(center + horizon, rotate(-90deg, origin: center, box(width: 60pt, text(size: 12pt)[T / K])))), anchor: "center")
  draw.content(P(810, 448), text(size: 12pt)[10#super[-4]w#sub[water]], anchor: "center")
  for (x, y) in ((635, 342), (637, 324), (645, 355), (661, 268), (664, 305), (673, 286),
    (707, 250), (717, 195), (726, 213), (732, 176), (810, 139), (836, 158), (873, 121), (898, 102)) {
    square(x, y)
  }
})
