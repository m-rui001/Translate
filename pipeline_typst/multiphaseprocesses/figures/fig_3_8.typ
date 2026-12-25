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
  draw.content(P(291, 448), text(size: 12pt)[#text(style: "italic")[w]#sub[C12F25]], anchor: "center")

  // 空心圆（一组，逐点由原图像素量取：顶部小组成簇 + 中下部散点）
  let circles-a = (
    (91, 191.5), (96.8, 200.8), (101.8, 217.6), (114.6, 219.8), (132.6, 233.6),
    // 顶部 y≈241 处 5 个重叠空心圆
    (142, 241), (148, 241), (154, 241), (160, 241), (166, 241),
    (192.5, 230.2), (259.6, 210.5), (400.5, 243.8), (356.4, 258.4),
    (289.7, 280.5), (244.1, 294.4), (106.6, 298.4), (216.3, 304.4),
    (183.4, 314.4), (116.1, 315.5), (159.4, 319.1), (133.8, 326.5),
    (419.7, 176.1), (325.3, 199.6), (471.6, 214.6), (95, 255),
  )
  for (x, y) in circles-a { circ(x, y) }
  // 三角形（共 7 个）
  let tris-a = ((113.6, 275.2), (153.5, 269.4), (204.7, 260.3), (259.7, 251.1),
    (320.6, 239.2), (363.6, 230.1), (439.4, 212.3))
  for (x, y) in tris-a { tri(x, y) }
  // 星形（共 4 个）
  let stars-a = ((113.4, 254.2), (131.5, 260.5), (165.1, 254.6), (249.2, 249.6))
  for (x, y) in stars-a { star(x, y) }
  // 方形（共 16 个）
  let squares-a = (
    (94.5, 238.6), (104, 255), (104.5, 324.6), (114.4, 324.6), (131.4, 372.4),
    (193.6, 364.4), (211.5, 355.6), (232.6, 355.6), (256.6, 340.4),
    (281.5, 308.6), (327.4, 277.6), (332.5, 293.6), (351.6, 277.4),
    (436.6, 230.5), (440.6, 246.4), (477.5, 199.5),
  )
  for (x, y) in squares-a { square(x, y) }

  // ================= 面板 (b) =================
  panel-tag(548, 28, "b")
  axis-panel(608, 389, 1012, 68,
    yticks: (69, 109, 149, 189, 229, 269, 309, 349, 389), ylabs: ("350", "340", "330", "320", "310", "300", "290", "280", "270"),
    xticks: (706, 807, 909, 1012), xlabs: ("2", "4", "6", "8"))
  draw.content(P(554, 230), box(width: 18pt, height: 55pt,
    align(center + horizon, rotate(-90deg, origin: center, box(width: 60pt, text(size: 12pt)[T / K])))), anchor: "center")
  draw.content(P(810, 448), text(size: 12pt)[10#super[-4]#text(style: "italic")[w]#sub[水]], anchor: "center")
  for (x, y) in ((635, 342), (637, 324), (645, 355), (661, 268), (664, 305), (673, 286),
    (707, 250), (717, 195), (726, 213), (732, 176), (810, 139), (836, 158), (873, 121), (898, 102)) {
    square(x, y)
  }
})
