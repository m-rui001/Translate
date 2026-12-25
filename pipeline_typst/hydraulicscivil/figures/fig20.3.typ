// =====================================================================
// 图 20.3 —— 三级泵站输水系统水力坡度线（HGL / EGL）
// 原图：figures/fig20.3.png（1257×428）
// 红线（点划）为能量坡度线，绿线（虚线）为水力坡度线，
// 沿程经三座蓄水池（0.50m、0.80m、3.11m）及水泵①、②、③ 发生水头损失与跌落。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1257
#let H = 428
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, curve, u) = (k.P, k.txt, k.curve, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")
#let green = rgb("#109010")
#let blue = rgb("#1f5fd0")
#let dotline = (1.3pt, 3pt)
#let dashline = (5pt, 4pt)

// 水泵/阀门圆符号
#let pump(cx, cy, r: 19) = {
  draw.circle(P(cx, cy), radius: r * u, stroke: st(ink, 1.5pt))
  draw.line(P(cx - r, cy), P(cx + r, cy), stroke: st(ink, 1.4pt))
  draw.line(P(cx - r, cy), P(cx + r * 0.55, cy - r * 0.75), stroke: st(ink, 1.4pt))
  draw.line(P(cx - r, cy), P(cx + r * 0.55, cy + r * 0.75), stroke: st(ink, 1.4pt))
}
// 带圈编号
#let numlab(x, y, n) = {
  draw.circle(P(x, y), radius: 18 * u, stroke: st(ink, 1.4pt))
  txt(x, y, n, size: 11pt)
}
// 水面三角符号（倒三角，蓝色）
#let wtri(x, y) = {
  draw.line(P(x - 9, y - 8), P(x + 9, y - 8), P(x, y + 3), close: true,
    fill: blue, stroke: st(blue, 0.8pt))
}

// 地形/管道折线
#let terrain = ((152, 348), (185, 372), (212, 376), (240, 362), (265, 336),
  (282, 314), (302, 300), (330, 286), (352, 280), (372, 279), (386, 292),
  (398, 286), (415, 274), (438, 263), (462, 256), (482, 258), (502, 270),
  (522, 286), (542, 297), (565, 298), (585, 292), (605, 296), (630, 308),
  (655, 315), (690, 318), (725, 310), (755, 270), (785, 238), (810, 252),
  (860, 276), (905, 295), (930, 305), (938, 288), (952, 300), (985, 322),
  (1020, 348), (1058, 384))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 地形与管道 ============
  curve(terrain, stroke: st(ink, 2.0pt))

  // 左侧蓄水池 1（开口箱）
  draw.line(P(33, 315), P(33, 390), P(101, 390), P(101, 315), stroke: st(ink, 1.7pt))
    draw.line(P(33, 323), P(101, 323), stroke: st(blue, 1.6pt))
  wtri(56, 323)
  txt(68, 298, [0.50m], size: 12pt)
  // 吸水管到泵①
  draw.line(P(101, 327), P(121, 327), stroke: st(ink, 1.5pt))
  draw.line(P(101, 337), P(121, 337), stroke: st(ink, 1.5pt))
  pump(140, 337, r: 19)

  // 水池 1 水面到泵 1 的红/绿短线
  draw.line(P(101, 323), P(120, 323), stroke: st(red, 1.4pt, dash: (4pt, 3pt)))
  draw.line(P(101, 335), P(120, 345), stroke: st(green, 1.4pt, dash: dashline))

  // 高差 H_P1（带端部斜短线）
  draw.line(P(137, 26), P(137, 330), stroke: st(ink, 1.3pt),
    mark: (start: "bar", end: "bar", scale: 0.7, fill: ink))
  draw.line(P(127, 33), P(147, 20), stroke: st(ink, 1.5pt))
  draw.line(P(127, 336), P(147, 323), stroke: st(ink, 1.5pt))
  txt(175, 175, [H#sub[P1]], size: 14pt)

  // ============ 中间蓄水池 2 与泵 ② ============
  draw.line(P(627, 185), P(627, 252), P(697, 252), P(697, 185), stroke: st(ink, 1.7pt))
  draw.line(P(627, 183), P(697, 183), stroke: st(blue, 1.6pt))
  wtri(651, 183)
  txt(585, 172, [0.80m], size: 12pt)
  draw.line(P(697, 243), P(713, 243), stroke: st(ink, 1.5pt))
  draw.line(P(697, 253), P(713, 253), stroke: st(ink, 1.5pt))
  pump(731, 248, r: 19)
  // H_P2 高差
  draw.line(P(718, 142), P(718, 205), stroke: st(ink, 1.3pt),
    mark: (start: "bar", end: "bar", scale: 0.6, fill: ink))
  draw.line(P(710, 148), P(728, 136), stroke: st(ink, 1.5pt))
  draw.line(P(710, 211), P(728, 199), stroke: st(ink, 1.5pt))
  txt(695, 160, [H#sub[P2]], size: 14pt)
  // 泵 2 出口到节点（虚线）
  draw.line(P(750, 255), P(931, 283), stroke: st(ink, 1.3pt, dash: (4pt, 3pt)))

  // ============ 右侧蓄水池 3 ============
  draw.line(P(1045, 323), P(1045, 390), P(1118, 390), P(1118, 323), stroke: st(ink, 1.7pt))
  draw.line(P(1045, 323), P(1118, 323), stroke: st(blue, 1.6pt))
  wtri(1080, 323)
  txt(1088, 302, [3.11m], size: 12pt)

  // ============ HGL / EGL 线 ============
  // 红色点划线（能量坡度线）
  draw.line(P(137, 27), P(790, 110), stroke: st(red, 1.6pt, dash: (6pt, 3pt, 1pt, 3pt)))
  draw.line(P(790, 110), P(790, 148), stroke: st(red, 1.4pt, dash: (6pt, 3pt, 1pt, 3pt)))
  draw.line(P(790, 148), P(940, 192), stroke: st(red, 1.6pt, dash: (6pt, 3pt, 1pt, 3pt)))
  draw.line(P(940, 192), P(1048, 255), stroke: st(red, 1.6pt, dash: (6pt, 3pt, 1pt, 3pt)))
  draw.line(P(1048, 255), P(1052, 311), stroke: st(red, 1.4pt, dash: (6pt, 3pt, 1pt, 3pt)))
  draw.line(P(1052, 311), P(1052, 325), stroke: st(red, 1.4pt, dash: (6pt, 3pt, 1pt, 3pt)))
  draw.line(P(1052, 325), P(1120, 327), stroke: st(red, 1.4pt, dash: (6pt, 3pt, 1pt, 3pt)))
  // 绿色虚线（水力坡度线）
  draw.line(P(139, 47), P(790, 126), stroke: st(green, 1.6pt, dash: (6pt, 4pt)))
  draw.line(P(790, 126), P(790, 160), stroke: st(green, 1.4pt, dash: (6pt, 4pt)))
  draw.line(P(790, 160), P(815, 199), stroke: st(green, 1.6pt, dash: (6pt, 4pt)))
  draw.line(P(815, 199), P(940, 205), stroke: st(green, 1.6pt, dash: (6pt, 4pt)))
  draw.line(P(940, 205), P(1025, 306), stroke: st(green, 1.6pt, dash: (6pt, 4pt)))
  draw.line(P(1025, 306), P(1025, 323), stroke: st(green, 1.4pt, dash: (6pt, 4pt)))
  draw.line(P(1025, 323), P(1118, 323), stroke: st(green, 1.4pt, dash: (6pt, 4pt)))
  // 竖向虚线（局部损失引线）
  draw.line(P(790, 110), P(790, 199), stroke: st(ink, 0.9pt, dash: dotline))
  draw.line(P(848, 126), P(848, 180), stroke: st(ink, 0.9pt, dash: dotline))
  draw.line(P(1048, 255), P(1048, 330), stroke: st(ink, 0.9pt, dash: dotline))

  // junction 小圆与标注
  draw.circle(P(942, 198), radius: 20 * u, stroke: st(ink, 1.5pt))
  txt(1003, 188, [HGL#sub[junct]], size: 12pt)

  // 损失水头公式标注及引线
  txt(763, 60, [ΣK#sub[j]Q#sub[2]#super[2]/(A#sub[2]#super[2]2g)], size: 12pt)
  draw.line(P(805, 78), P(795, 150), stroke: st(ink, 1.1pt))
  txt(920, 108, [ΣK#sub[i]Q#sub[1]#super[2]/(A#sub[1]#super[2]2g)], size: 12pt)
  txt(1145, 240, [ΣK#sub[k]Q#sub[3]#super[2]/(A#sub[3]#super[2]2g)], size: 12pt)

  // descriptive 标注及两条指示箭头
  txt(820, 362, [示意性], size: 12pt)
  draw.line(P(800, 350), P(790, 300), stroke: st(ink, 1.2pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))
  draw.line(P(885, 352), P(975, 315), stroke: st(ink, 1.2pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))

  // 带圈编号
  numlab(520, 290, [1])
  numlab(838, 288, [2])
  numlab(1000, 368, [3])
})
