// 图 2.9：理想等温大气密度随高度 z 按玻尔兹曼分布衰减；颗粒数密度 ρ 随高度的示意
// 竖直虚线为零通量/参考高度；浅蓝圆为一般颗粒，深蓝圆为致密颗粒；黑色曲线为 ρ(z)。
// 原图 610 × 742 px
#set page(width: 8.5cm, height: 8.5 * 742 / 610 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 20pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 610
#let H = 742
#let CW = 8.5
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue-l = rgb("#bcd6ed")
#let c-blue = rgb("#6ea6ce")
#let c-blue-d = rgb("#1b5d8e")

// 实心三角箭头（屏幕坐标）：tip 为箭尖，dir 为单位方向，len 为箭长，half 为半宽
#let _head(tip, dir, len, half, col) = {
  let (tx, ty) = tip
  let (dx, dy) = dir
  let bx = tx - dx * len
  let by = ty - dy * len
  let nx = -dy
  let ny = dx
  draw.line(
    P(bx + nx * half, by + ny * half), P(tx, ty), P(bx - nx * half, by - ny * half),
    close: true, fill: col, stroke: none,
  )
}

// 圆形颗粒：半径 20 px，浅蓝或深蓝两种样式
#let _grain(cx, cy, dark: false) = {
  let fill = if dark { c-blue } else { c-blue-l }
  let edge = if dark { c-blue-d } else { c-blue }
  draw.circle(P(cx, cy), radius: 20 * u, fill: fill, stroke: 1.1pt + edge)
}

// 曲线采样点（自原图黑色曲线逐行量取中心）
#let rho-pts = (
  (169, 59), (171, 70), (172, 90), (173, 110), (174, 130), (175, 150),
  (177, 170), (179, 190), (182, 210), (184, 230), (187, 250), (190, 270),
  (194, 290), (198, 310), (202, 330), (206, 350), (211, 370), (216, 390),
  (222, 410), (228, 430), (234, 450), (242, 470), (251, 490), (263, 510),
  (278, 530), (297, 550), (321, 570), (352, 590), (359, 594), (367, 598),
  (375, 602), (384, 606), (393.5, 610), (404, 614), (415.5, 618),
  (428.5, 622), (441, 626), (456, 630), (475.5, 634), (498.5, 638),
  (529, 642), (551, 643.5),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 蓝色基线（底部 ρ→0 的渐近线）=====================
  draw.line(P(184, 645.5), P(W, 645.5), stroke: 2pt + c-blue)

  // ===================== 坐标轴 =====================
  // 纵轴
  draw.line(P(85, 645.5), P(85, 390), stroke: 1.6pt + c-ink)
  _head((85, 372), (0, -1), 18, 5.5, c-ink)
  // 横轴
  draw.line(P(85, 645.5), P(189, 645.5), stroke: 1.6pt + c-ink)
  _head((203, 645.5), (1, 0), 14, 8, c-ink)

  // ===================== 竖直虚线（x = 85.5，6 段，段长 29、间隔 20）=====================
  for i in range(6) {
    let y0 = 78 + i * 49
    draw.line(P(85.5, y0), P(85.5, y0 + 29), stroke: 1.3pt + c-ink)
  }

  // ===================== 颗粒分布（按原图遮挡顺序绘制）=====================
  // 先画会被遮挡的颗粒
  _grain(374, 386)
  _grain(300, 436)
  _grain(384, 486)
  _grain(356, 562, dark: true)
  _grain(420, 620)
  // 其余浅蓝颗粒
  for (cx, cy) in (
    (310, 44), (394, 94), (346, 142), (366, 218), (336, 288), (278, 312),
    (422, 334), (364, 356), (316, 402), (498, 440), (396, 466), (336, 486),
    (452, 488), (402, 536), (336, 536), (472, 568), (288, 600), (356, 614),
    (224, 616),
  ) {
    _grain(cx, cy)
  }
  // 深蓝颗粒（部分覆盖浅蓝颗粒之上）
  for (cx, cy) in ((416, 390), (364, 436), (444, 610), (522, 616)) {
    _grain(cx, cy, dark: true)
  }

  // ===================== 密度曲线 ρ(z)（黑色，覆盖在颗粒之上）=====================
  draw.line(..rho-pts.map(((x, y)) => P(x, y)), stroke: 1.8pt + c-ink)

  // ===================== 文字 =====================
  draw.content(P(49, 340), text(size: 20pt)[$z$], anchor: "center")
  draw.content(P(225, 157), text(size: 20pt)[$rho$], anchor: "center")
  draw.content(P(548, 704), text(size: 20pt)[$rho_0$], anchor: "center")
})
