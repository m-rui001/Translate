// 图 2.19 三张曲线：PPF、IRC 与 ISC 上最优点的选择
// 原图 1022×664；按像素坐标绘制三个小图与最高收益/利润/最低成本标记。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 664
#let wcm = 15.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let bar = rgb("#7a7a7a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部说明 ----
  txt(22, 16, [每条曲线表示其他条件不变时的生产选项。 \ 每条线的斜率由相对价格固定。生产者会沿曲线 \ 移动到其价格线最有利的水平。], size: fs(24), anchor: "north-west")

  // ================= 左图：PPF =================
  txt(85, 190, [生产可能性 \ 边界（PPF）], size: fs(25), anchor: "north-west")
  ln((52, 290), (52, 595), col: ink, t: 2.6pt)
  ln((52, 595), (342, 595), col: ink, t: 2.6pt)
  txt(20, 238, [Q#sub[o2]], size: fs(26))
  txt(282, 612, [Q#sub[o1]], size: fs(26))
  // PPF 曲线
  curve(((65, 285), (68, 330), (100, 360), (150, 370), (200, 385), (230, 430), (245, 480), (252, 540), (255, 592)), col: ink, t: 2.8pt)
  // 价格线与平行虚线
  ln((65, 285), (278, 448), col: ink, t: 2.6pt)
  ln((98, 300), (286, 432), col: soft, t: 2.4pt, dash: (9pt, 6pt))
  ln((62, 392), (300, 470), col: soft, t: 2.0pt, dash: (2pt, 4pt))
  ln((52, 392), (205, 392), col: ink, t: 2.2pt)
  ln((205, 392), (205, 595), col: ink, t: 2.2pt)
  dot(205, 392, r: 10, fill: ink, stroke: (paint: rgb("#555555"), thickness: 2pt))
  txt(232, 348, [最高 \ 收入], size: fs(25), fill: soft, anchor: "north-west")
  arr((282, 508), (282, 435), col: bar, t: 7pt, scale: 1.3)
  // 箭头尾部三条横纹
  for k in range(3) { ln((270, 505 + k * 6), (294, 505 + k * 6), col: ink, t: 2pt) }

  // ================= 中图：IRC =================
  txt(413, 190, [投入反应 \ 曲线（IRC）], size: fs(25), anchor: "north-west")
  ln((390, 300), (390, 595), col: ink, t: 2.6pt)
  ln((390, 595), (662, 595), col: ink, t: 2.6pt)
  txt(352, 248, [$Q_o$], size: fs(26))
  txt(628, 608, [$Q_i$], size: fs(26))
  curve(((398, 585), (430, 540), (465, 480), (500, 425), (520, 390), (548, 360), (575, 350), (605, 345)), col: ink, t: 2.8pt)
  ln((398, 500), (590, 330), col: ink, t: 2.6pt)
  ln((425, 540), (565, 410), col: soft, t: 2.4pt, dash: (9pt, 6pt))
  ln((402, 560), (545, 410), col: soft, t: 2.0pt, dash: (2pt, 4pt))
  ln((390, 390), (520, 390), col: ink, t: 2.2pt)
  ln((520, 390), (520, 595), col: ink, t: 2.2pt)
  dot(520, 390, r: 10, fill: ink, stroke: (paint: rgb("#555555"), thickness: 2pt))
  txt(500, 272, [最高 \ 利润], size: fs(25), fill: soft, anchor: "north-west")
  arr((610, 432), (610, 335), col: bar, t: 7pt, scale: 1.3)
  for k in range(3) { ln((598, 424 + k * 6), (622, 424 + k * 6), col: ink, t: 2pt) }

  // ================= 右图：ISC =================
  txt(733, 190, [投入替代 \ 曲线（ISC）], size: fs(25), anchor: "north-west")
  ln((690, 300), (690, 595), col: ink, t: 2.6pt)
  ln((690, 595), (990, 595), col: ink, t: 2.6pt)
  txt(662, 245, [Q#sub[i2]], size: fs(26))
  txt(928, 612, [Q#sub[i1]], size: fs(26))
  curve(((695, 355), (710, 380), (720, 420), (735, 460), (745, 470), (765, 495), (795, 525), (835, 542), (880, 545), (930, 560), (962, 580), (985, 592)), col: ink, t: 2.8pt)
  ln((695, 380), (850, 595), col: ink, t: 2.6pt)
  ln((735, 340), (835, 560), col: soft, t: 2.4pt, dash: (9pt, 6pt))
  ln((760, 360), (820, 560), col: soft, t: 2.0pt, dash: (2pt, 4pt))
  ln((690, 462), (740, 462), col: ink, t: 2.2pt)
  ln((740, 462), (740, 595), col: ink, t: 2.2pt)
  dot(740, 462, r: 10, fill: ink, stroke: (paint: rgb("#555555"), thickness: 2pt))
  txt(752, 318, [最低 \ 成本], size: fs(25), fill: soft, anchor: "north-west")
  arr((800, 375), (800, 478), col: bar, t: 7pt, scale: 1.3)
  for k in range(3) { ln((788, 362 + k * 6), (812, 362 + k * 6), col: ink, t: 2pt) }
})
