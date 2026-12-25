// =====================================================================
// 图 27.2 —— 共同演化为 wicked 问题的三种复杂性
// 原图：fig27.2.png（930×782 px）
// 三个圆角菱形/花瓣状区域：上部 MEDICAL COMPLEXITY、左下 SITUATIONAL
// COMPLEXITY、右下 SYSTEM COMPLEXITY；重叠区颜色加深；三个方向标注
// “Increasing wickedness”箭头指向中心。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let PW = 930
#let PH = 782
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9.4pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-light = rgb("#cfe7f6")
#let c-mid = rgb("#7fc0e6")
#let c-dark = rgb("#3aa0d5")
#let c-brown = rgb("#6b5545")

// 三个花瓣的边界点（由超椭圆采样得到，坐标对应原图像素位置）
#let p-top = ((650, 285), (646, 304), (633, 338), (614, 379), (589, 423), (560, 465), (530, 502), (501, 531), (478, 549), (465, 555), (452, 549), (429, 531), (400, 502), (370, 465), (341, 423), (316, 379), (297, 338), (284, 304), (280, 285), (284, 266), (297, 232), (316, 191), (341, 147), (370, 105), (400, 68), (429, 39), (452, 21), (465, 15), (478, 21), (501, 39), (530, 68), (560, 105), (589, 147), (614, 191), (633, 232), (646, 266)) 
#let p-left = ((173, 300), (191, 294), (227, 288), (272, 284), (323, 284), (374, 288), (421, 295), (460, 306), (487, 317), (499, 325), (500, 339), (496, 369), (485, 407), (468, 452), (446, 498), (421, 542), (395, 579), (372, 607), (357, 620), (339, 626), (303, 632), (258, 636), (207, 636), (156, 632), (109, 625), (70, 614), (43, 603), (31, 595), (30, 581), (34, 551), (45, 513), (62, 468), (84, 422), (109, 378), (135, 341), (158, 313)) 
#let p-right = ((572, 620), (558, 607), (535, 579), (509, 542), (484, 498), (462, 452), (445, 407), (434, 369), (430, 339), (431, 325), (443, 317), (470, 306), (509, 295), (556, 288), (607, 284), (658, 284), (703, 288), (739, 294), (758, 300), (772, 313), (795, 341), (821, 378), (846, 422), (868, 468), (885, 513), (896, 551), (900, 581), (899, 595), (887, 603), (860, 614), (821, 625), (774, 632), (723, 636), (672, 636), (627, 632), (591, 626)) 

// 填充多边形
#let poly(pts, fill: none, stroke: none) = {
  let path = ()
  for p in pts { path.push(P(p.at(0), p.at(1))) }
  draw.line(..path, close: true, fill: fill, stroke: stroke)
}
// 粗黑箭头（指向箭头端点 b）
#let arrow(a, b) = {
  let ax = a.at(0); let ay = a.at(1)
  let bx = b.at(0); let by = b.at(1)
  let dx = bx - ax; let dy = by - ay
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d; let uy = dy / d
  let nx = -uy; let ny = ux
  draw.line(P(ax, ay), P(bx, by), stroke: (paint: black, thickness: 1.1pt))
  let h = 16
  draw.line(P(bx, by), P(bx - ux * h + nx * h * 0.42, by - uy * h + ny * h * 0.42),
    P(bx - ux * h - nx * h * 0.42, by - uy * h - ny * h * 0.42),
    fill: black, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 三个基础花瓣（浅蓝） ----------
  poly(p-top, fill: c-light)
  poly(p-left, fill: c-light)
  poly(p-right, fill: c-light)

  // ---------- 两两重叠（中蓝） ----------
  draw.clip({ poly(p-top, fill: white) }, { poly(p-left, fill: c-mid) }, mode: "inside")
  draw.clip({ poly(p-top, fill: white) }, { poly(p-right, fill: c-mid) }, mode: "inside")
  // 左右重叠（深蓝，覆盖中心）
  draw.clip({ poly(p-left, fill: white) }, { poly(p-right, fill: c-dark) }, mode: "inside")
  // 白色边界弧线（分隔各重叠区域）
  poly(p-top, fill: none, stroke: (paint: white, thickness: 1.8pt))
  poly(p-left, fill: none, stroke: (paint: white, thickness: 1.8pt))
  poly(p-right, fill: none, stroke: (paint: white, thickness: 1.8pt))

  // ---------- 文字 ----------
  draw.content(P(462, 222), text(fill: c-brown, size: 8.8pt)[MEDICAL], anchor: "center")
  draw.content(P(462, 250), text(fill: c-brown, size: 8.8pt)[COMPLEXITY], anchor: "center")
  draw.content(P(282, 462), text(fill: c-brown, size: 8.8pt)[SITUATIONAL], anchor: "center")
  draw.content(P(282, 490), text(fill: c-brown, size: 8.8pt)[COMPLEXITY], anchor: "center")
  draw.content(P(652, 468), text(fill: c-brown, size: 8.8pt)[SYSTEM], anchor: "center")
  draw.content(P(652, 496), text(fill: c-brown, size: 8.8pt)[COMPLEXITY], anchor: "center")

  draw.content(P(130, 188), text(fill: c-brown, size: 8.5pt)[Increasing wickedness], anchor: "center")
  draw.content(P(802, 186), text(fill: c-brown, size: 8.5pt)[Increasing wickedness], anchor: "center")
  draw.content(P(455, 742), text(fill: c-brown, size: 8.5pt)[Increasing wickedness], anchor: "center")

  // ---------- 三个指向中心的箭头 ----------
  arrow((202, 216), (364, 382))
  arrow((722, 216), (554, 380))
  arrow((460, 730), (460, 512))
})
