// =====================================================================
// 图 7.13 —— 印章纹样类型图例：斜线填充组与多元素组合组
// 原图：figures/fig_7.13.jpg（844×757）
// 说明：左栏 TYPICAL HATCHED GROUP IMAGES：斜线填充带、波、三角、杂式、
//       菱形、拱廊、动物与斜线元素、斜线圆；右栏 TYPICAL MULTIPLE
//       ELEMENT GROUP IMAGES：双叶、四叶、多叶、环抱多叶、同心圆、
//       特异元素、十字与树、动物配 1/3/4 元素、动物配 3 元素（蝎）。
//       每个图例下附名称及组合编号（如 13:1、18:10）。线条均为手绘线描。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 844
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let ink = rgb("#151515")
#let ln = (paint: ink, thickness: 0.8pt)
#let thin = (paint: ink, thickness: 0.5pt)
#let bold = (paint: ink, thickness: 1.6pt)

// 名称与编号
#let cap(x, y, s) = draw.content(P(x, y), text(size: 7pt)[#s], anchor: "center")
#let cap2(x, y, s1, s2) = {
  draw.content(P(x, y), text(size: 7pt)[#s1], anchor: "center")
  draw.content(P(x, y + 10), text(size: 7pt)[#s2], anchor: "center")
}

// 在矩形区域内画竖向平行线（阴影带）
#let vlines(x0, y0, x1, y1, n: 8, th: 0.8pt) = {
  for k in range(n) {
    let x = x0 + (x1 - x0) * (k + 0.5) / n
    draw.line(P(x, y0), P(x, y1), stroke: (paint: ink, thickness: th))
  }
}
// 折线波带（多条平行折线）
#let ziglines(pts, n: 4, gap: 5) = {
  for j in range(n) {
    let off = j * gap
    let p2 = pts.map(p => (p.at(0), p.at(1) + off))
    draw.line(..p2.map(p => P(p.at(0), p.at(1))), stroke: thin)
  }
}
// 花形（n 瓣）
#let rosette(cx, cy, r, n: 6, hatched: false) = {
  // 外层花瓣
  for k in range(n) {
    let a = k * 360deg / n
    let a1 = a - 180deg / n
    let a2 = a + 180deg / n
    let px = cx + r * calc.cos(a)
    let py = cy + r * calc.sin(a)
    draw.line(P(cx + r * 0.35 * calc.cos(a1), cy + r * 0.35 * calc.sin(a1)),
      P(px, py), P(cx + r * 0.35 * calc.cos(a2), cy + r * 0.35 * calc.sin(a2)), stroke: ln)
    if hatched {
      draw.line(P(cx + r * 0.5 * calc.cos(a), cy + r * 0.5 * calc.sin(a)), P(px, py), stroke: thin)
    }
  }
  draw.circle(P(cx, cy), radius: r * 0.3 * u, fill: white, stroke: ln)
}
// 山羊（侧视，长弯角）
#let ibex(cx, cy, s: 1, flip: 1, hatched: false) = {
  draw.line(P(cx - 20 * s * flip, cy - 4 * s), P(cx - 2 * s * flip, cy - 12 * s), P(cx + 18 * s * flip, cy - 6 * s),
    P(cx + 24 * s * flip, cy + 2 * s), P(cx + 12 * s * flip, cy + 8 * s), P(cx - 14 * s * flip, cy + 8 * s),
    close: true, fill: white, stroke: ln)
  for dx in (-14, -4, 8, 16) {
    draw.line(P(cx + dx * s * flip, cy + 8 * s), P(cx + (dx - 3) * s * flip, cy + 24 * s), stroke: ln)
  }
  draw.line(P(cx + 22 * s * flip, cy + 2 * s), P(cx + 34 * s * flip, cy - 8 * s), stroke: ln)
  // 长弯角
  draw.hobby(P(cx + 30 * s * flip, cy - 12 * s), P(cx + 24 * s * flip, cy - 32 * s),
    P(cx + 4 * s * flip, cy - 36 * s), P(cx - 10 * s * flip, cy - 26 * s), stroke: (paint: ink, thickness: 1.2pt))
  draw.circle(P(cx + 28 * s * flip, cy - 8 * s), radius: 1.5 * s * u, fill: ink, stroke: none)
  if hatched {
    for k in range(3) { draw.line(P(cx - 10 * s + k * 7 * s, cy - 4 * s), P(cx - 6 * s + k * 7 * s, cy + 5 * s), stroke: thin) }
  }
}
// 树/十字形符号
#let treemotif(cx, cy, h: 46) = {
  draw.line(P(cx - 12, cy), P(cx + 12, cy), P(cx + 12, cy - 6), P(cx - 12, cy - 6), close: true, stroke: ln)
  draw.line(P(cx - 8, cy - 6), P(cx - 2, cy - h), P(cx + 2, cy - h), P(cx + 8, cy - 6), close: true, stroke: ln)
  for k in range(4) { draw.line(P(cx - 2, cy - 14 - k * 7), P(cx + 2, cy - 14 - k * 7), stroke: thin) }
}
// 蝎
#let scorpion(cx, cy, s: 1) = {
  draw.line(P(cx - 8 * s, cy), P(cx, cy - 6 * s), P(cx + 10 * s, cy), P(cx + 8 * s, cy + 8 * s),
    P(cx - 6 * s, cy + 8 * s), close: true, fill: white, stroke: ln)
  // 螯
  draw.line(P(cx + 8 * s, cy + 2 * s), P(cx + 18 * s, cy - 2 * s), P(cx + 22 * s, cy - 10 * s), stroke: ln)
  draw.line(P(cx + 18 * s, cy - 2 * s), P(cx + 26 * s, cy - 2 * s), stroke: ln)
  // 尾（弯向背）
  draw.hobby(P(cx - 8 * s, cy + 2 * s), P(cx - 18 * s, cy - 6 * s), P(cx - 16 * s, cy - 20 * s),
    P(cx - 4 * s, cy - 22 * s), P(cx + 4 * s, cy - 16 * s), stroke: (paint: ink, thickness: 1.4pt))
  // 足
  for k in range(3) { draw.line(P(cx - 4 * s + k * 5 * s, cy + 8 * s), P(cx - 6 * s + k * 6 * s, cy + 18 * s), stroke: thin) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左栏标题 =================
  cap(140, 16, "典型 排线 组合图像")

  // ---------- Hatched band ----------
  // 三层条带：竖纹带 + 两条波线带
  draw.rect(P(24, 42), P(36, 88), fill: white, stroke: ln)
  vlines(26, 44, 34, 86, n: 3, th: 0.8pt)
  for r in range(2) {
    for c in range(2) {
      let x = 44 + c * 28
      let y = 44 + r * 22
      draw.rect(P(x, y), P(x + 22, y + 16), fill: white, stroke: ln)
      // 内部折线
      let p = ()
      for k in range(5) { p.push((x + 2 + k * 4.5, y + (if calc.even(k) { 3 } else { 12 }))) }
      draw.line(..p.map(q => P(q.at(0), q.at(1))), stroke: thin)
    }
  }
  cap(60, 102, "排线 带")

  // ---------- Hatched wave ----------
  ziglines(((190, 134), (222, 60), (244, 128), (266, 54), (288, 126)), n: 5, gap: 5)
  cap(240, 150, "排线 wave")

  // ---------- Hatched triangle ----------
  // 三行嵌套 V 纹与折线带
  for r in range(3) {
    let y = 170 + r * 28
    let pts = ()
    for k in range(7) { pts.push((32 + k * 14, y + (if calc.even(k) { 20 } else { 0 }))) }
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: ln)
    // 平行内线
    let pts2 = pts.map(q => (q.at(0) + 4, q.at(1) + 6))
    draw.line(..pts2.map(q => P(q.at(0), q.at(1))), stroke: thin)
  }
  // 底边平行带
  for k in range(3) { draw.line(P(30, 248 + k * 5), P(124, 248 + k * 5), stroke: thin) }
  cap(72, 272, "排线 三角形")

  // ---------- Miscellaneous hatched ----------
  // 左：竖条纹弧形柱（马蹄形）
  for k in range(7) { draw.line(P(188 + k * 5, 186), P(188 + k * 5, 248), stroke: (paint: ink, thickness: 1.4pt)) }
  draw.line(P(182, 186), P(222, 186), stroke: ln)
  // 中：大嵌套三角
  for k in range(4) {
    let off = k * 6
    draw.line(P(236 + off, 256), P(262, 190 + off), P(288 - off, 256), stroke: ln)
  }
  // 右：三角 + 竖纹块
  draw.line(P(296, 190), P(320, 190), P(308, 236), close: true, stroke: ln)
  vlines(296, 244, 318, 286, n: 4, th: 0.8pt)
  // 下方：斜线带 + 椭圆纹
  for k in range(5) { draw.line(P(180 + k * 4, 292), P(220 + k * 4, 276), stroke: thin) }
  for k in range(4) { draw.line(P(182 + k * 6, 300), P(182 + k * 6, 330), stroke: ln) }
  // 底部右：小三角列与点
  for k in range(3) { draw.line(P(240 + k * 22, 300), P(252 + k * 22, 324), P(264 + k * 22, 300), stroke: ln) }
  for k in range(3) { draw.circle(P(246 + k * 22, 332), radius: 3 * u, fill: ink, stroke: none) }
  cap(240, 346, "杂项 排线")

  // ---------- Hatched rhomb ----------
  // 两个菱形，内填斜线
  for (cx, cy, r) in ((62, 360, 40), (124, 380, 36)) {
    draw.line(P(cx, cy - r), P(cx + r, cy), P(cx, cy + r), P(cx - r, cy), close: true, fill: white, stroke: bold)
    // 内部菱格斜线
    for k in range(5) {
      let t = (k + 1) / 6
      draw.line(P(cx - r * t, cy - r * t), P(cx + r * t, cy - r * t), stroke: thin)
      draw.line(P(cx - r * t, cy + r * t), P(cx + r * t, cy + r * t), stroke: thin)
    }
  }
  draw.line(P(26, 344), P(158, 340), stroke: ln)
  draw.line(P(26, 418), P(158, 414), stroke: ln)
  cap(92, 430, "排线 菱形")

  // ---------- Hatched arcade ----------
  // 大拱形（双层）与下方三角带
  for k in range(2) {
    let off = k * 8
    draw.hobby(P(40 + off, 500), P(88, 456 + off), P(140 - off, 494), stroke: (paint: ink, thickness: 1.4pt))
  }
  vlines(54, 486, 112, 504, n: 6, th: 0.8pt)
  for k in range(2) { draw.line(P(32, 512 + k * 6), P(146, 512 + k * 6), stroke: ln) }
  for k in range(5) { draw.line(P(44 + k * 20, 508), P(54 + k * 20, 526), stroke: thin) }
  cap(84, 540, "排线 arcade")

  // ---------- Animal and hatched elements ----------
  // 左侧三角形+点，右侧山羊+斜线三角/点带
  draw.line(P(172, 486), P(200, 486), P(186, 512), close: true, stroke: ln)
  vlines(174, 488, 198, 508, n: 4, th: 0.7pt)
  for k in range(3) { draw.circle(P(188 + k * 14, 476), radius: 2.6 * u, fill: ink, stroke: none) }
  ibex(220, 512, s: 0.95, flip: 1)
  // 断尾/斜线带
  for k in range(4) { draw.line(P(236 + k * 10, 540), P(244 + k * 10, 556), stroke: thin) }
  for k in range(3) { draw.line(P(266 + k * 8, 520), P(262 + k * 8, 552), stroke: (paint: ink, thickness: 1.2pt)) }
  cap(242, 574, "动物 与 排线 元素")

  // ---------- Hatched circle ----------
  // 同心圆环（多圈）+ 花瓣 + 右侧两片叶
  for r in (46, 38, 30, 22, 13) {
    draw.circle(P(84, 648), radius: r * u, fill: white, stroke: ln)
  }
  rosette(84, 648, 24, n: 8)
  // 外圈放射短线
  for k in range(38) {
    let a = k * 360deg / 38
    draw.line(P(84 + 39 * calc.cos(a), 648 + 39 * calc.sin(a)), P(84 + 46 * calc.cos(a), 648 + 46 * calc.sin(a)), stroke: thin)
  }
  // 右侧两片叶/鳍
  draw.hobby(P(132, 600), P(162, 590), P(170, 640), P(150, 664), P(132, 650), stroke: bold)
  draw.hobby(P(136, 660), P(170, 668), P(186, 700), P(160, 716), P(138, 692), stroke: bold)
  vlines(140, 610, 160, 650, n: 4, th: 0.7pt)
  cap(88, 740, "排线 圆")

  // ================= 右栏标题 =================
  cap(610, 16, "典型多元素组合图像")

  // ---------- Bilobe (13:1) ----------
  // 两片尖叶（相对）
  for (bx, by, dir) in ((476, 66, 1), (504, 60, -1)) {
    draw.line(P(bx, by - 24), P(bx + dir * 16, by), P(bx, by + 24), P(bx - dir * 6, by), close: true,
      fill: white, stroke: ln)
    for k in range(4) { draw.line(P(bx - 2, by - 14 + k * 8), P(bx + dir * 10, by - 12 + k * 8), stroke: thin) }
  }
  cap2(478, 102, "Bilobe", "13:1")

  // ---------- Quadrilobe (13:11) ----------
  // 方框 + 四瓣花
  draw.rect(P(446, 140), P(474, 190), fill: white, stroke: ln)
  vlines(448, 142, 472, 188, n: 4, th: 0.7pt)
  rosette(504, 164, 26, n: 4)
  cap2(460, 206, "Quadrilobe", "13:11")

  // ---------- Multilobe (14:1) ----------
  // 放射多瓣花 + 外圈三角/点
  rosette(486, 286, 38, n: 10, hatched: true)
  for k in range(8) {
    let a = k * 45deg
    let x = 486 + 48 * calc.cos(a)
    let y = 286 + 48 * calc.sin(a)
    draw.circle(P(x, y), radius: 4 * u, fill: ink, stroke: none)
    draw.line(P(x + 6, y - 4), P(x + 14, y - 6), P(x + 14, y + 4), close: true, stroke: thin)
  }
  cap2(460, 330, "Multilobe", "14:1")

  // ---------- Encircled multilobe (15:8) ----------
  // 圆形花 + 两侧卷涡 + 底部三层斜线带
  draw.circle(P(480, 380), radius: 28 * u, fill: white, stroke: bold)
  rosette(480, 380, 22, n: 8)
  // 两侧卷涡/耳
  draw.hobby(P(446, 366), P(424, 376), P(428, 398), P(448, 396), stroke: ln)
  draw.hobby(P(514, 366), P(536, 376), P(532, 398), P(512, 396), stroke: ln)
  // 底部带
  for k in range(3) {
    draw.line(P(420, 410 + k * 9), P(540, 410 + k * 9), stroke: ln)
  }
  for k in range(16) { draw.line(P(424 + k * 7, 412), P(420 + k * 7, 434), stroke: thin) }
  cap2(464, 444, "Encircled multilobe", "15:8")

  // ---------- Concentric circle (16:7) ----------
  // 三个圆角矩形/同心圈带（方圆相套）
  for k in range(3) {
    let x0 = 406 + k * 48
    draw.rect(P(x0, 484), P(x0 + 42, 556), fill: white, stroke: ln)
    for j in range(3) {
      draw.rect(P(x0 + 7 + j * 6, 491 + j * 8), P(x0 + 35 - j * 6, 549 - j * 8), fill: none, stroke: thin)
    }
  }
  // 连接线（水平多层）
  for k in range(5) { draw.line(P(404, 480 + k * 17), P(544, 480 + k * 17), stroke: thin) }
  cap2(456, 570, "Concentric 圆", "16:7")

  // ---------- Unusual elements (17:21) ----------
  // 倾斜的平行斜带、网格与碎块组合
  for k in range(4) {
    let y = 600 + k * 10
    draw.line(P(420, y), P(470, y - 16), P(516, y + 4), P(556, y - 14), stroke: ln)
  }
  for k in range(8) { draw.line(P(430 + k * 16, 596), P(424 + k * 16, 648), stroke: thin) }
  // 左侧斜线柱
  for k in range(6) { draw.line(P(402 + k * 3, 604 + k * 2), P(418 + k * 3, 604 + k * 2), stroke: thin) }
  cap2(460, 678, "特殊元素", "17:21")

  // ---------- Cross and tree (18:10) ----------
  // 一排树/十字形 + 三角叶，立于长台座上
  for k in range(4) { treemotif(644 + k * 40, 98, h: 52) }
  for k in range(3) {
    let x = 670 + k * 40
    draw.line(P(x - 12, 64), P(x, 40), P(x + 12, 64), stroke: ln)
  }
  // 台座
  for k in range(3) { draw.line(P(622, 104 + k * 5), P(800, 104 + k * 5), stroke: ln) }
  for k in range(3) { draw.line(P(626, 118 + k * 5), P(798, 118 + k * 5), stroke: thin) }
  cap2(668, 132, "十字 与 树", "18:10")

  // ---------- Animal and 1 element (21:11) ----------
  ibex(650, 188, s: 1.05, flip: 1)
  ibex(736, 180, s: 1.05, flip: 1)
  // 1 个元素：弧形/叶形符号
  draw.hobby(P(692, 156), P(700, 146), P(712, 156), P(704, 168), stroke: ln)
  draw.line(P(700, 146), P(704, 168), stroke: thin)
  cap2(652, 222, "动物 与 1 元素", "21:11")

  // ---------- Animal and 3 elements (23:18) ----------
  ibex(690, 292, s: 1.1, flip: 1)
  // 3 个花/星元素
  for (ex, ey, n) in ((648, 268, 6), (730, 264, 8), (762, 310, 8)) {
    rosette(ex, ey, 22, n: n, hatched: true)
  }
  cap2(664, 336, "动物 与 3 元素", "23:18")

  // ---------- Animal and 4 elements (23:23) ----------
  // 牛/羊 + 两 "工"形/矩形符号 + 圆点列 + 卷涡
  ibex(696, 404, s: 1.1, flip: 1, hatched: true)
  draw.rect(P(594, 388), P(618, 420), fill: white, stroke: ln)
  vlines(596, 390, 616, 418, n: 3, th: 0.8pt)
  for k in range(4) { draw.line(P(742 + k * 7, 368 + k * 10), P(756 + k * 7, 368 + k * 10), stroke: (paint: ink, thickness: 1.6pt)) }
  // 圆点列（上下）
  for k in range(5) { draw.circle(P(602 + k * 42, 356), radius: 4 * u, fill: ink, stroke: none) }
  for k in range(5) { draw.circle(P(602 + k * 42, 434), radius: 4 * u, fill: ink, stroke: none) }
  // 右侧卷涡
  let sp = ()
  for k in range(40) {
    let a = k * 0.4
    let r = 4 + k * 0.7
    sp.push(P(816 + r * calc.cos(a), 404 + r * calc.sin(a) * 0.8))
  }
  draw.line(..sp, stroke: (paint: ink, thickness: 1.4pt))
  cap2(668, 448, "动物 与 4 元素", "23:23")

  // ---------- Animal and 3 elements（蝎）(24:1) ----------
  scorpion(712, 520, s: 1.5)
  // 两侧 "工"形/矩形符号
  for bx in (652, 764) {
    draw.rect(P(bx, 504), P(bx + 22, 540), fill: white, stroke: ln)
    vlines(bx + 2, 506, bx + 20, 538, n: 3, th: 0.7pt)
  }
  cap2(668, 570, "动物 与 3 元素", "24:1")
})
