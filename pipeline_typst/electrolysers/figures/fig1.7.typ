// 图 1.7：三种状态下电池内电子电势与电解质电势分布（上排为电池示意，下排为电势曲线）
// 左：平衡态（V_cell = V_eq）；中：电解池（V_cell < V_eq < 0）；右：伽伐尼电池（0 < V_cell < V_eq）。
// 黑色为电解池、灰色为伽伐尼电池，蓝色为电解质电势 φ。原图 1613 × 820 px
#set page(width: 16cm, height: 16 * 820 / 1613 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1613
#let H = 820
#let CW = 16
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue = rgb("#6ea6ce")
#let c-blue-l = rgb("#bcd6ed")
#let c-grey-l = rgb("#eaeaea")
#let c-grey = rgb("#cccccc")
#let c-orange = rgb("#efb18a")

// 实心箭头线段
#let _arrow(a, b, thickness: 1.5pt, scale: 0.7) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

// 在屏幕坐标系（y 向下）生成圆弧采样点：t=0° 向右、90° 向下、180° 向左、270° 向上
#let arc-pts(cx, cy, rx, ry, a0, a1, n: 16) = {
  let out = ()
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    out.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  out
}

// 弯曲箭头：圆弧 + 终点箭头
#let _curved-arrow(cx, cy, rx, ry, a0, a1, thickness: 1.5pt) = {
  let pts = arc-pts(cx, cy, rx, ry, a0, a1)
  draw.line(..pts, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 0.65)))
}

// 像素点列 → CeTZ 坐标
#let pts(list) = list.map(((x, y)) => P(x, y))

// 单个电池示意：x0 为左外沿，cx 为电压表圆心，vlabel 为圆内文字
#let _cell(x0, cx, vlabel) = {
  // 蓝色电解质与灰色电极
  draw.rect(P(x0 + 40, 282), P(x0 + 251, 392), fill: c-blue-l, stroke: none)
  draw.rect(P(x0 + 1, 282), P(x0 + 37, 392), fill: c-grey-l, stroke: 1.0pt + c-ink)
  draw.rect(P(x0 + 254, 282), P(x0 + 290, 392), fill: c-grey-l, stroke: 1.0pt + c-ink)
  draw.line(P(x0, 392), P(x0 + 290, 392), stroke: 1.0pt + c-ink)
  // 外电路导线与电压表圆圈
  draw.line(..pts(((x0, 282), (x0, 195), (cx - 43, 195))), stroke: 1.2pt + c-ink)
  draw.line(..pts(((cx + 43, 195), (x0 + 290, 195), (x0 + 290, 282))), stroke: 1.2pt + c-ink)
  draw.circle(P(cx, 195), radius: 43 * u, fill: white, stroke: 1.2pt + c-ink)
  draw.content(P(cx - 8, 197), text(size: 11pt, vlabel), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 上排：三个电池示意图 =====================
  _cell(182, 328, $V_"eq"$)
  _cell(658, 804, $V_"cell"$)
  _cell(1164, 1310, $V_"cell"$)

  // 上排标题与电压关系
  draw.content(P(317, 38), text(size: 11.5pt)[平衡], anchor: "center")
  draw.content(P(811, 39), text(size: 11.5pt)[电解], anchor: "center")
  draw.content(P(1312, 34), text(size: 11.5pt)[伽伐尼], anchor: "center")
  draw.content(P(316, 91), text(size: 11pt)[$V_"cell" = V_"eq"$], anchor: "center")
  draw.content(P(811, 91), text(size: 11pt)[$V_"cell" < V_"eq" < 0$], anchor: "center")
  draw.content(P(1301, 91), text(size: 11pt)[$0 < V_"cell" < V_"eq"$], anchor: "center")

  // ===================== 下排：电势分布图 =====================
  // 底部能级 E_eq,c（黑色虚线，横贯全图；左段有灰色虚线补在间隙中）
  draw.line(P(121, 635), P(275, 635), stroke: (paint: c-grey, thickness: 1.5pt, dash: (4pt, 4.5pt)))
  draw.line(P(121, 635), P(1510, 635), stroke: (paint: c-ink, thickness: 1.5pt, dash: (4pt, 4.5pt)))
  // 顶部能级 E_a（黑色虚线，横贯全图；左段灰色虚线补在间隙中）
  draw.line(P(370, 466), P(516, 466), stroke: (paint: c-grey, thickness: 1.5pt, dash: (4pt, 4.5pt)))
  draw.line(P(285, 466), P(1510, 466), stroke: (paint: c-ink, thickness: 1.5pt, dash: (4pt, 4.5pt)))
  // 电解质平衡电势 φ_eq（蓝色：左段实线，右侧虚线）
  draw.line(P(173, 550), P(500, 550), stroke: 1.4pt + c-blue)
  draw.line(P(512, 550), P(1510, 550), stroke: (paint: c-blue, thickness: 1.4pt, dash: (4pt, 5pt)))

  // ---------- 左图：平衡态 ----------
  // 黑色曲线（电解池平衡）：高平台—下降—低平台
  draw.line(..pts(((121, 466), (285, 466), (370, 635), (532, 635))), stroke: 1.6pt + c-ink)
  // 灰色曲线（伽伐尼电池平衡）：低平台—上升—高平台
  draw.line(..pts(((275, 636), (370, 466))), stroke: 1.6pt + c-grey)
  // 电极位置竖直虚线
  draw.line(P(285, 210), P(285, 630), stroke: (paint: c-ink, thickness: 1.5pt, dash: (3pt, 4pt)))
  draw.line(P(370.5, 210), P(370.5, 630), stroke: (paint: c-ink, thickness: 1.5pt, dash: (3pt, 4pt)))
  // 过电位箭头：黑色向上（E_a − φ_eq）、灰色向上、黑色向下
  _arrow(P(218.5, 548), P(218.5, 468), thickness: 1.5pt, scale: 0.75)
  draw.line(P(414, 548), P(414, 468), stroke: 1.5pt + c-grey,
    mark: (end: (symbol: "stealth", fill: c-grey, scale: 0.75)))
  _arrow(P(414.5, 553), P(414.5, 631), thickness: 1.5pt, scale: 0.75)
  // 左图文字
  draw.content(P(57, 472), text(size: 13.5pt)[$E_"a"$], anchor: "center")
  draw.content(P(128, 553), text(size: 13.5pt)[$phi.alt_"eq"$], anchor: "center")
  draw.content(P(61, 631), text(size: 13.5pt)[$E_("eq,c")$], anchor: "center")
  draw.content(P(248, 663), text(size: 11.5pt, fill: rgb("#7f7f7f"))[伽伐尼], anchor: "center")
  draw.content(P(478, 665), text(size: 11.5pt)[电解], anchor: "center")

  // ---------- 中图：电解池 ----------
  // 橙色电极位置竖直虚线
  draw.line(P(697, 394), P(697, 624), stroke: (paint: c-orange, thickness: 1.8pt, dash: (3pt, 4.5pt)))
  draw.line(P(911, 394), P(911, 624), stroke: (paint: c-orange, thickness: 1.8pt, dash: (3pt, 4.5pt)))
  // 电解质电势 φ 曲线（蓝色）
  let phi2 = ((655, 566), (665, 568), (675, 571), (685, 576), (696, 588),
    (705, 590), (725, 594), (745, 598), (765, 602), (785, 606),
    (805, 610), (825, 614), (845, 618), (865, 622), (885, 626),
    (905, 630), (917, 634), (929, 643), (941, 652), (953, 658),
    (961, 661))
  draw.line(..pts(phi2), stroke: 1.5pt + c-blue)
  // 黑色电子电势曲线（带左端折箭与右端折角）
  draw.line(..pts(((704, 465), (650, 455), (758, 442), (854, 783), (964, 776))),
    stroke: 1.7pt + c-ink)
  // 两个环形弯曲箭头
  _curved-arrow(647, 457, 19, 20, 55, 265)
  _curved-arrow(977, 772, 19, 19, 125, -135)
  // 过电位箭头与电流方向
  _arrow(P(706, 587), P(706, 552), thickness: 1.5pt, scale: 0.7)
  _arrow(P(904, 571), P(966, 571), thickness: 1.5pt, scale: 0.7)
  _arrow(P(915.5, 638), P(915.5, 687), thickness: 1.4pt, scale: 0.65)
  _arrow(P(915.5, 770), P(915.5, 690), thickness: 1.4pt, scale: 0.65)
  // 中图文字
  draw.content(P(623, 436), text(size: 12pt)[$"e"^-$], anchor: "center")
  draw.content(P(634, 568), text(size: 13pt)[$phi.alt$], anchor: "center")
  draw.content(P(744, 582), text(size: 13pt)[$eta_"a"$], anchor: "center")
  draw.content(P(883, 579), text(size: 12pt)[$j_perp$], anchor: "center")
  draw.content(P(853, 666), text(size: 13pt)[$eta_"c"$], anchor: "center")
  draw.content(P(1026, 719), text(size: 13pt)[$-(E - phi.alt)_"eq"$], anchor: "center")

  // ---------- 右图：伽伐尼电池 ----------
  // 短水平虚线（电子能级参考）
  draw.line(P(1164, 491), P(1233, 491), stroke: (paint: c-ink, thickness: 1.5pt, dash: (4pt, 4.5pt)))
  draw.line(P(1420, 587), P(1465, 587), stroke: (paint: c-ink, thickness: 1.5pt, dash: (4pt, 4.5pt)))
  // 电解质电势 φ 曲线（蓝色）
  let phi3 = ((1166, 515), (1180, 515), (1200, 520), (1217, 528),
    (1240, 533), (1260, 534), (1280, 536), (1300, 539), (1320, 541),
    (1340, 543), (1360, 547), (1380, 549), (1400, 551), (1420, 553),
    (1430, 556), (1440, 561), (1450, 565), (1460, 567), (1473, 571))
  draw.line(..pts(phi3), stroke: 1.5pt + c-blue)
  // 灰色电子电势曲线（折线，两端带箭形折角）
  draw.line(..pts(((1214, 619), (1169, 612), (1275, 598), (1360, 482), (1465, 474))),
    stroke: 1.7pt + c-grey)
  draw.line(P(1410, 465), P(1465, 474), stroke: 1.7pt + c-grey)
  // 两个环形弯曲箭头
  _curved-arrow(1170, 609, 19, 19, 65, 280)
  _curved-arrow(1478, 470, 20, 20, 120, -100)
  // 双向竖直箭头与向下箭头
  draw.line(P(1220, 491), P(1220, 619), stroke: 1.5pt + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: 0.7),
           end: (symbol: "stealth", fill: c-ink, scale: 0.7)))
  _arrow(P(1430, 555), P(1430, 589), thickness: 1.5pt, scale: 0.7)
  // 右图文字
  draw.content(P(1284, 508), text(size: 13pt)[$eta_"a"$], anchor: "center")
  draw.content(P(1389, 571), text(size: 13pt)[$eta_"c"$], anchor: "center")
})
