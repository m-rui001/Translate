// =====================================================================
// 图 7.9 —— 原始楔形文字与原始埃兰文字符号对照表
// 原图：figures/fig_7.9.jpg（637×757）
// 左栏 PROTO-CUNEIFORM（六十进制），右栏 PROTO-ELAMITE（十进制），
// 按 animals / low-status humans / high-status humans? / containers / varia
// 分类列出符号与编号（UDU、MAS、GEME2、KUR、SAL、TUR、DUG、APIN、
// M346、M362、M5、M388、M370b+M388、M72、M370b+M72、M56 等）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 637
#let H = 757
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let thin = (paint: ink, thickness: 1.0pt)
#let lw = (paint: ink, thickness: 1.7pt)

#let lab(x, y, s, sz: 8.0pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
#let cap(x, y, s) = draw.content(P(x, y), text(size: 6.4pt)[#s], anchor: "center")
#let circ(x, y, r, fill: white) = draw.circle(P(x, y), radius: r * u, fill: fill, stroke: thin)

// 通用器形/符号
#let vessel(x, y, w, h, kind: "锥形") = {
  if kind == "锥形" {
    draw.line(P(x, y - h * 0.5), P(x - w * 0.12, y - h * 0.38), P(x - w * 0.45, y + h * 0.35), P(x - w * 0.25, y + h * 0.5), P(x + w * 0.25, y + h * 0.5), P(x + w * 0.45, y + h * 0.35), P(x + w * 0.12, y - h * 0.38), close: true, stroke: thin)
  } else if kind == "碗" {
    draw.line(P(x - w * 0.5, y - h * 0.2), P(x - w * 0.4, y + h * 0.25), P(x - w * 0.2, y + h * 0.5), P(x + w * 0.2, y + h * 0.5), P(x + w * 0.4, y + h * 0.25), P(x + w * 0.5, y - h * 0.2), close: true, stroke: thin)
  } else {
    draw.line(P(x - w * 0.28, y - h * 0.5), P(x - w * 0.45, y - h * 0.2), P(x - w * 0.45, y + h * 0.25), P(x - w * 0.25, y + h * 0.5), P(x + w * 0.25, y + h * 0.5), P(x + w * 0.45, y + h * 0.25), P(x + w * 0.45, y - h * 0.2), P(x + w * 0.28, y - h * 0.5), close: true, stroke: thin)
    draw.line(P(x - w * 0.28, y - h * 0.5), P(x - w * 0.18, y - h * 0.6), P(x + w * 0.18, y - h * 0.6), P(x + w * 0.28, y - h * 0.5), stroke: thin)
  }
}
// 四格圆（UDU）
#let gridcircle(x, y, r) = {
  circ(x, y, r)
  draw.line(P(x - r, y), P(x + r, y), stroke: thin)
  draw.line(P(x, y - r), P(x, y + r), stroke: thin)
  circ(x - r * 0.5, y - r * 0.5, r * 0.45); circ(x + r * 0.5, y - r * 0.5, r * 0.45)
  circ(x - r * 0.5, y + r * 0.5, r * 0.45); circ(x + r * 0.5, y + r * 0.5, r * 0.45)
}
// 十字/星形
#let star(x, y, r) = {
  for a in (0, 60, 120) {
    let ang = a * 1deg
    draw.line(P(x - r * calc.cos(ang), y - r * calc.sin(ang)), P(x + r * calc.cos(ang), y + r * calc.sin(ang)), stroke: thin)
  }
}
// 埃兰符号：圆+三叉（M346/M362 类）
#let e_circle(x, y, r, legs: 4) = {
  circ(x, y, r)
  for i in range(legs) {
    let a = (90 + i * 90) * 1deg
    draw.line(P(x + r * calc.cos(a), y + r * calc.sin(a)), P(x + (r + 9) * calc.cos(a), y + (r + 9) * calc.sin(a)), stroke: thin)
  }
}
// 折线/锯齿（Mxxx）
#let zig(x, y, n: 4, h: 30) = {
  let pts = ()
  for i in range(n) { pts.push((x, y + i * h / n)); pts.push((x + (if calc.even(i) { 10 } else { -6 }), y + (i + 0.5) * h / n)) }
  draw.line(..pts.map(((px, py)) => P(px, py + h / n * 0.5)), stroke: thin)
}
// 小方框内的人面/几何纹
#let icon(x, y, kind: 1) = {
  let s = 13
  draw.rect(P(x - s, y - s), P(x + s, y + s), stroke: lw)
  if kind == 1 { draw.line(P(x - 8, y - 6), P(x + 8, y - 6), stroke: thin); circ(x - 4, y, 2); circ(x + 4, y, 2); draw.line(P(x - 4, y + 6), P(x + 4, y + 6), stroke: thin) }
  else if kind == 2 { draw.line(P(x - 8, y + 8), P(x - 8, y - 4), P(x, y + 4), P(x + 8, y - 6), P(x + 8, y + 8), stroke: thin) }
  else { circ(x, y, 6); draw.line(P(x - 8, y), P(x + 8, y), stroke: thin) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 标题 =================
  draw.content(P(110, 20), text(size: 10.5pt)[原始楔形文字], anchor: "center")
  draw.content(P(500, 20), text(size: 10.5pt)[原埃兰], anchor: "center")
  draw.content(P(10, 42), text(size: 7.8pt)[采用 含  六十进制 记数系统], anchor: "west")
  draw.content(P(370, 42), text(size: 7.8pt)[采用 含  十进制 记数系统], anchor: "west")

  // ================= 左栏：原始楔形文字 =================
  // --- 第一组：动物/容器 ---
  gridcircle(42, 78, 15)
  gridcircle(86, 80, 14)
  // 梯形象
  draw.rect(P(118, 64), P(142, 96), stroke: thin); draw.line(P(122, 70), P(138, 70), stroke: thin); draw.line(P(122, 78), P(138, 78), stroke: thin); draw.line(P(122, 86), P(138, 86), stroke: thin); draw.line(P(127, 96), P(127, 110), stroke: thin); draw.line(P(135, 96), P(135, 110), stroke: thin)
  // 四足兽（简化）
  draw.line(P(168, 84), P(180, 72), P(200, 70), P(208, 78), P(200, 86), P(184, 90), P(172, 90), close: true, stroke: thin)
  draw.line(P(178, 90), P(176, 100), stroke: thin); draw.line(P(196, 88), P(198, 100), stroke: thin); draw.line(P(200, 74), P(208, 64), stroke: thin)
  cap(42, 106, "UDU"); cap(128, 120, "MAS")
  // 网格圆 + 漏斗
  gridcircle(62, 152, 15); draw.line(P(62, 167), P(52, 196), P(72, 196), close: true, stroke: thin)
  // 十字圆 + 竖杆
  draw.circle(P(104, 152), radius: 14 * u, stroke: thin); draw.line(P(90, 152), P(118, 152), stroke: thin); draw.line(P(104, 138), P(104, 190), stroke: thin)
  // 四叶圆
  draw.circle(P(58, 220), radius: 16 * u, stroke: thin); draw.circle(P(58, 220), radius: 7 * u, stroke: thin)
  // 十字
  draw.line(P(104, 218), P(104, 244), stroke: thin); draw.line(P(92, 230), P(116, 230), stroke: thin)
  // 高脚杯（GEME2）
  draw.line(P(24, 244), P(46, 244), P(50, 262), P(42, 280), P(28, 280), P(20, 262), close: true, stroke: thin); draw.line(P(35, 280), P(35, 300), stroke: thin); draw.line(P(20, 304), P(50, 304), stroke: thin)
  cap(35, 314, "GEME2")
  // KUR 山形
  draw.line(P(58, 262), P(70, 246), P(80, 256), P(88, 246), P(100, 262), P(88, 276), P(70, 276), close: true, stroke: thin)
  draw.circle(P(76, 262), radius: 4 * u, stroke: thin)
  cap(78, 288, "KUR")
  // 椭圆
  draw.circle(P(118, 238), radius: (16 * u, 9 * u), stroke: thin)
  // 器座/平底
  draw.line(P(160, 226), P(192, 226), P(204, 240), P(196, 252), P(180, 248), P(168, 244), P(156, 238), close: true, stroke: thin)
  draw.circle(P(182, 238), radius: 4 * u, stroke: thin); draw.line(P(176, 248), P(180, 254), stroke: thin)
  // SAL 倒三角
  draw.line(P(30, 342), P(52, 342), P(42, 364), close: true, stroke: thin)
  cap(42, 376, "SAL")
  // TUR 双耳形
  draw.line(P(58, 344), P(66, 338), P(78, 338), P(86, 344), P(86, 356), P(78, 362), P(66, 362), P(58, 356), close: true, stroke: thin)
  cap(72, 374, "TUR")
  // 复合罐
  draw.line(P(106, 328), P(120, 336), P(126, 356), P(120, 374), P(106, 382), P(96, 372), P(92, 352), P(96, 336), close: true, stroke: thin); draw.line(P(100, 348), P(118, 348), stroke: thin)

  // --- 第二组：高等级人类？ ---
  draw.content(P(290, 300), text(size: 9.0pt)[高-status humans?], anchor: "center")
  // 左栏无，右栏有

  // --- 第三组：容器 ---
  draw.content(P(130, 392), text(size: 8.4pt)[容器], anchor: "center")
  // DUG 锥形瓶
  vessel(46, 432, 38, 62, kind: "锥形"); cap(46, 470, "DUG")
  // 带网纹瓶
  vessel(96, 430, 42, 62, kind: "瓶"); for i in range(3) { draw.line(P(84 + i * 8, 420), P(92 + i * 8, 440), stroke: thin); draw.line(P(92 + i * 8, 420), P(84 + i * 8, 440), stroke: thin) }
  // 圆腹瓶
  draw.line(P(144, 408), P(156, 412), P(156, 420), P(168, 438), P(168, 458), P(156, 472), P(140, 472), P(130, 458), P(130, 438), P(140, 420), close: true, stroke: thin)
  // 下排三件
  vessel(42, 500, 34, 46, kind: "锥形"); draw.line(P(34, 486), P(42, 496), P(50, 486), stroke: thin)
  vessel(92, 500, 40, 46, kind: "瓶"); draw.line(P(78, 480), P(106, 480), stroke: thin)
  vessel(144, 500, 36, 46, kind: "碗"); draw.line(P(132, 486), P(156, 486), stroke: thin)
  // maybe second row DUG
  vessel(58, 548, 36, 42, kind: "锥形"); vessel(110, 548, 38, 42, kind: "瓶")
  // --- 第四组：varia ---
  draw.content(P(132, 576), text(size: 8.4pt)[杂项], anchor: "center")
  // APIN 犁形
  draw.line(P(30, 592), P(80, 592), P(80, 602), P(40, 602), close: true, stroke: thin); draw.line(P(80, 594), P(96, 584), stroke: thin); draw.line(P(44, 602), P(40, 614), stroke: thin); draw.line(P(55, 602), P(58, 614), stroke: thin)
  cap(56, 624, "APIN")
  // 树/箭形
  draw.line(P(118, 588), P(118, 624), stroke: thin); draw.line(P(104, 602), P(132, 602), stroke: thin); draw.line(P(108, 596), P(118, 584), P(128, 596), stroke: thin)
  // 底部小符号
  draw.line(P(44, 648), P(74, 648), stroke: thin); draw.line(P(54, 648), P(54, 664), stroke: thin); draw.line(P(66, 648), P(66, 664), stroke: thin)

  // ================= 右栏：原始埃兰文字 =================
  // --- 上：十进制组 ---
  // M346
  draw.line(P(450, 94), P(450, 66), stroke: thin); draw.line(P(438, 74), P(462, 74), stroke: thin); draw.line(P(438, 82), P(462, 82), stroke: thin); draw.line(P(440, 94), P(460, 94), stroke: thin)
  cap(452, 110, "M346")
  // M362 双圆
  e_circle(500, 78, 13, legs: 4); e_circle(500, 106, 12, legs: 4)
  cap(500, 126, "M362")
  // 竖长符号（两件）
  for (x, y) in ((540, 66), (562, 66)) {
    draw.line(P(x - 5, y + 30), P(x, y), P(x + 5, y + 30), close: true, stroke: thin); draw.line(P(x - 3, y + 28), P(x + 3, y + 28), stroke: thin)
  }
  // 鸟头/兽头符号
  draw.line(P(590, 60), P(606, 60), P(612, 72), P(606, 86), P(594, 92), P(590, 102), stroke: thin); draw.line(P(590, 66), P(582, 58), stroke: thin)
  cap(600, 110, "")
  // M5 十字圆
  draw.circle(P(530, 164), radius: 12 * u, stroke: thin); draw.line(P(530, 140), P(530, 188), stroke: thin); draw.line(P(518, 164), P(542, 164), stroke: thin)
  draw.line(P(554, 154), P(560, 176), P(566, 154), stroke: thin)
  cap(544, 196, "M5")
  // M388/M370b+M388：小方框面具
  icon(450, 204, kind: 1); cap(450, 228, "M388")
  icon(486, 204, kind: 2); cap(486, 228, "M370b+M388")
  zig(520, 190, n: 5, h: 50)
  // M72/M370b+M72
  draw.line(P(450, 270), P(460, 250), P(470, 270), stroke: thin); draw.line(P(450, 262), P(470, 262), stroke: thin); cap(458, 286, "M72")
  icon(492, 260, kind: 3); cap(492, 284, "M370b+M72")
  star(530, 270, 14)

  // --- 下：六十进制组 ---
  draw.content(P(370, 336), text(size: 7.8pt)[采用 含  六十进制 记数系统], anchor: "west")
  // 第一排四个符号
  draw.line(P(424, 364), P(440, 364), P(436, 392), P(428, 392), close: true, stroke: thin); draw.line(P(432, 356), P(432, 392), stroke: thin)
  draw.line(P(482, 356), P(482, 388), P(492, 392), stroke: thin); draw.line(P(472, 364), P(482, 370), stroke: thin)
  zig(530, 356, n: 4, h: 44)
  draw.line(P(584, 360), P(584, 388), stroke: thin); draw.circle(P(574, 360), radius: 5 * u, fill: ink, stroke: none); draw.circle(P(594, 360), radius: 5 * u, fill: ink, stroke: none)
  // 第二排
  draw.line(P(446, 418), P(446, 448), P(452, 448), stroke: thin)
  draw.line(P(486, 406), P(494, 420), P(486, 440), P(498, 448), stroke: thin)
  draw.rect(P(526, 414), P(542, 440), stroke: thin); draw.circle(P(534, 428), radius: 4 * u, stroke: thin)
  // containers 右栏
  draw.content(P(410, 488), text(size: 8.4pt)[容器], anchor: "center")
  // 三排四列：菱形/双三角/圆点/箭头
  let kinds = (
    (0, 500, "dia"), (1, 540, "dia2"), (2, 580, "箭"), (3, 620, "三角形"),
    (0, 580, "dia3"), (1, 620, "dia4"), (2, 660, "dia5"), (3, 700, "tri2"),
  )
  for (ci, y, k) in ((0, 512, "dia"), (1, 512, "dia2"), (2, 512, "箭"), (3, 512, "三角形"), (0, 562, "dia3"), (1, 562, "dia4"), (2, 562, "dia5"), (3, 562, "tri2"), (0, 612, "dia6"), (1, 612, "dia7"), (2, 612, "dia8"), (3, 612, "tri3")) {
    let x = 420 + ci * 42
    if k == "dia" { draw.line(P(x, y - 18), P(x + 16, y), P(x, y + 18), P(x - 16, y), close: true, stroke: thin); draw.line(P(x - 8, y - 4), P(x, y + 4), P(x + 8, y - 4), stroke: thin) }
    else if k == "dia2" { draw.line(P(x - 14, y - 18), P(x + 14, y - 18), P(x, y + 18), close: true, stroke: thin); draw.line(P(x - 8, y - 8), P(x + 8, y - 8), stroke: thin); draw.line(P(x, y - 18), P(x, y + 18), stroke: thin) }
    else if k == "箭" { draw.line(P(x, y - 20), P(x + 14, y), P(x + 4, y), P(x + 4, y + 18), P(x - 4, y + 18), P(x - 4, y), P(x - 14, y), close: true, stroke: thin); draw.circle(P(x, y), radius: 4 * u, fill: ink, stroke: none) }
    else if k == "三角形" { draw.line(P(x - 18, y - 6), P(x + 18, y - 12), P(x + 4, y + 14), P(x - 10, y + 6), close: true, stroke: thin) }
    else if k == "dia3" { draw.line(P(x, y - 18), P(x + 16, y), P(x, y + 18), P(x - 16, y), close: true, stroke: thin); for i in range(3) { draw.line(P(x - 8 + i * 5, y - 4), P(x - 4 + i * 5, y + 8), stroke: thin) } }
    else if k == "dia4" { draw.line(P(x - 14, y - 16), P(x + 14, y - 16), P(x, y + 18), close: true, stroke: thin); for i in range(3) { draw.line(P(x - 6 + i * 6, y - 12), P(x - 2 + i * 6, y + 4), stroke: thin) } }
    else if k == "dia5" { draw.line(P(x, y - 18), P(x + 16, y), P(x, y + 18), P(x - 16, y), close: true, stroke: thin); draw.circle(P(x, y), radius: 5 * u, stroke: thin) }
    else if k == "tri2" { draw.line(P(x - 14, y - 10), P(x + 14, y - 14), P(x, y + 16), close: true, stroke: thin); draw.line(P(x - 6, y), P(x + 6, y - 4), stroke: thin) }
    else if k == "dia6" { draw.line(P(x, y - 18), P(x + 16, y), P(x, y + 18), P(x - 16, y), close: true, stroke: thin); draw.line(P(x - 10, y + 6), P(x - 8, y - 6), stroke: thin) }
    else if k == "dia7" { draw.line(P(x - 14, y - 16), P(x + 14, y - 16), P(x, y + 18), close: true, stroke: thin); draw.line(P(x - 8, y + 2), P(x + 8, y - 4), stroke: thin) }
    else if k == "dia8" { draw.line(P(x, y - 18), P(x + 16, y), P(x, y + 18), P(x - 16, y), close: true, stroke: thin); draw.circle(P(x, y), radius: 4 * u, fill: ink, stroke: none) }
    else if k == "tri3" { draw.line(P(x - 14, y - 10), P(x + 14, y - 14), P(x, y + 16), close: true, stroke: thin); draw.line(P(x - 6, y - 2), P(x + 4, y + 6), stroke: thin) }
  }

  // varia 右栏
  draw.content(P(410, 666), text(size: 8.4pt)[杂项], anchor: "center")
  // M56 枝状/人形
  draw.line(P(430, 700), P(442, 684), P(452, 688), P(456, 716), stroke: thin); draw.line(P(436, 690), P(426, 682), stroke: thin); draw.line(P(444, 700), P(436, 716), stroke: thin)
  cap(428, 730, "M56")
  // 箭/树枝
  draw.line(P(492, 682), P(492, 730), stroke: thin); draw.line(P(492, 690), P(480, 698), stroke: thin); draw.line(P(492, 702), P(504, 694), stroke: thin); draw.line(P(492, 712), P(480, 720), stroke: thin)
  // 三条竖线
  for i in range(3) { draw.line(P(550 + i * 6, 684), P(550 + i * 6, 720), stroke: thin) }
  // 底部小符号
  for i in range(3) { draw.line(P(546 + i * 6, 738), P(546 + i * 6, 758), stroke: thin) }
  // 菱形/瓶形
  draw.line(P(430, 752), P(440, 740), P(448, 752), P(440, 764), close: true, stroke: thin)
})