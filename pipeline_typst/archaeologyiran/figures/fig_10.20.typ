// =====================================================================
// 图 10.20 —— 原始埃兰（Proto-Elamite）泥板与印纹上的符号序列（A–Z、A′–K′）
// 原图：figures/fig_10.20.jpg（707×1508）
// 说明：整版为各泥板/印纹（以大写字母 A–Z 及 A′–K′ 编号，部分残缺标
//       "(incomplete)"）上的符号串摹本。原图符号为数百个手摹几何符号，
//       此处以简化几何母题（菱形、三角、圆、方、十字、梳形、锯齿、网格等）
//       按原图各行的行数、位置与长度示意重绘，编号与布局与原图一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 707
#let H = 1508
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm  // 1 像素对应的长度

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let soft = rgb("#555555")

// ---------- 几何母题（k 取 0..15 的确定性符号种类） ----------
#let glyph(cx, cy, h, k, col: ink, fill: none) = {
  let w = h * 0.9
  let st = (paint: col, thickness: h * 0.075 * L)
  let mt = calc.rem(k, 16)
  if mt == 0 {
    // 菱形
    draw.line(close: true, P(cx, cy - h / 2), P(cx + w / 2, cy), P(cx, cy + h / 2), P(cx - w / 2, cy),
      fill: fill, stroke: st)
  } else if mt == 1 {
    // 正三角
    draw.line(close: true, P(cx - w / 2, cy + h / 2), P(cx + w / 2, cy + h / 2), P(cx, cy - h / 2),
      fill: fill, stroke: st)
  } else if mt == 2 {
    // 倒三角
    draw.line(close: true, P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy - h / 2), P(cx, cy + h / 2),
      fill: fill, stroke: st)
  } else if mt == 3 {
    // 空心圆
    draw.circle(P(cx, cy), radius: h * 0.3 * L, fill: fill, stroke: st)
  } else if mt == 4 {
    // 实心圆（排线填充）
    draw.circle(P(cx, cy), radius: h * 0.3 * L, fill: rgb("#9a9a9a"), stroke: st)
  } else if mt == 5 {
    // 方框
    draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: fill, stroke: st)
  } else if mt == 6 {
    // 方框 + 十字
    draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: fill, stroke: st)
    draw.line(P(cx - w / 2, cy), P(cx + w / 2, cy), stroke: st)
    draw.line(P(cx, cy - h / 2), P(cx, cy + h / 2), stroke: st)
  } else if mt == 7 {
    // 十字
    draw.line(P(cx - w / 2, cy), P(cx + w / 2, cy), stroke: st)
    draw.line(P(cx, cy - h / 2), P(cx, cy + h / 2), stroke: st)
  } else if mt == 8 {
    // 领结形（双三角）
    draw.line(close: true, P(cx - w / 2, cy - h / 2), P(cx - w / 2, cy + h / 2), P(cx, cy), fill: fill, stroke: st)
    draw.line(close: true, P(cx + w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), P(cx, cy), fill: fill, stroke: st)
  } else if mt == 9 {
    // 梳形（竖线组）
    for i in range(4) {
      let xx = cx - w / 2 + i * w / 3
      draw.line(P(xx, cy - h / 2), P(xx, cy + h / 2), stroke: st)
    }
    draw.line(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy - h / 2), stroke: st)
  } else if mt == 10 {
    // 锯齿
    draw.line(P(cx - w / 2, cy + h / 3), P(cx - w / 4, cy - h / 3), P(cx, cy + h / 3),
      P(cx + w / 4, cy - h / 3), P(cx + w / 2, cy + h / 3), stroke: st)
  } else if mt == 11 {
    // 靶心（圆 + 中心点）
    draw.circle(P(cx, cy), radius: h * 0.32 * L, fill: fill, stroke: st)
    draw.circle(P(cx, cy), radius: h * 0.09 * L, fill: col, stroke: none)
  } else if mt == 12 {
    // 沙漏
    draw.line(close: true, P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy - h / 2),
      P(cx - w / 2, cy + h / 2), P(cx + w / 2, cy + h / 2), fill: fill, stroke: st)
  } else if mt == 13 {
    // 网格（2×2）
    draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: fill, stroke: st)
    draw.line(P(cx, cy - h / 2), P(cx, cy + h / 2), stroke: st)
    draw.line(P(cx - w / 2, cy), P(cx + w / 2, cy), stroke: st)
  } else if mt == 14 {
    // 半圆（上凸）
    draw.line(P(cx - w / 2, cy + h / 4), P(cx - w / 4, cy - h / 4), P(cx, cy - h / 3),
      P(cx + w / 4, cy - h / 4), P(cx + w / 2, cy + h / 4), stroke: st)
  } else {
    // 箭头/楔形
    draw.line(close: true, P(cx - w / 2, cy - h / 3), P(cx + w / 2, cy), P(cx - w / 2, cy + h / 3),
      fill: fill, stroke: st)
  }
}

// ---------- 一行符号：在 [x0,x1] 上均匀排 n 个母题 ----------
#let grow(x0, x1, y, n, seed, h: 15, col: ink) = {
  let sp = (x1 - x0) / (n - 1)
  for i in range(n) {
    let cx = x0 + i * sp
    let k = calc.rem(seed * 5 + i * 7 + calc.rem(i * i, 3) * 2, 16)
    glyph(cx, y, h, k, col: col)
  }
}

// ---------- 斜线阴影矩形（45° 排线，按矩形裁剪） ----------
#let hatch(x0, y0, x1, y1, step: 7, col: rgb("#8a8a8a")) = {
  let w = x1 - x0
  let hh = y1 - y0
  let n = int((w + hh) / step)
  for i in range(n + 1) {
    let t = i * step
    // 斜线参数：x = x0 + t - s, y = y1 - s, s∈[0,hh]
    let s0 = calc.max(0, t - w)
    let s1 = calc.min(hh, t)
    if s1 > s0 {
      draw.line(P(x0 + t - s0, y1 - s0), P(x0 + t - s1, y1 - s1),
        stroke: (paint: col, thickness: 0.35pt))
    }
  }
}

// 简易不规则泥板轮廓（闭合多边形）
#let blob(pts, fill: rgb("#f4f4f4"), stroke: 1.0pt) = {
  draw.line(close: true, ..pts.map(p => P(p.at(0), p.at(1))),
    fill: fill, stroke: (paint: ink, thickness: stroke))
}
// 圆形/椭圆轮廓（参数方程）
#let oval(cx, cy, rx, ry, n: 28, fill: rgb("#f4f4f4"), stroke: 1.0pt, rot: 0deg) = {
  let pts = ()
  for i in range(n) {
    let a = i * 360deg / n
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(close: true, ..pts, fill: fill, stroke: (paint: ink, thickness: stroke))
}
// 编号文字
#let num(x, y, s, sz: 7.0pt, anchor: "center") = {
  draw.content(P(x, y), text(size: sz)[#s], anchor: anchor)
}
// 标签文字（略大）
#let lab(x, y, s, sz: 10.0pt, anchor: "center") = {
  draw.content(P(x, y), text(size: sz)[#s], anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 上排：A, B, C, E ====================
  // ---- A：左上角斜置泥板，4 行 ----
  blob(((58, 10), (176, 14), (174, 68), (188, 82), (80, 88), (47, 78), (52, 62), (54, 14)))
  grow(64, 168, 24, 8, 1)
  grow(62, 170, 43, 8, 2)
  grow(60, 170, 62, 8, 3)
  grow(54, 180, 79, 8, 4)
  lab(184, 97, [A], sz: 10pt)

  // ---- B：横向泥板，3 行 ----
  blob(((222, 16), (352, 18), (356, 50), (340, 60), (226, 56), (219, 42)))
  grow(230, 346, 25, 8, 5)
  grow(228, 344, 39, 8, 6)
  grow(228, 340, 51, 8, 7)
  lab(281, 75, [B], sz: 10pt)

  // ---- C：小泥板 3 行 + 右下小字串 ----
  blob(((380, 12), (468, 14), (470, 62), (462, 68), (380, 64)))
  grow(388, 460, 25, 7, 8)
  grow(386, 458, 41, 7, 9)
  grow(386, 456, 55, 7, 10)
  grow(410, 464, 99, 6, 11, h: 11)
  draw.line(P(474, 16), P(474, 76), stroke: (paint: ink, thickness: 0.7pt))
  lab(408, 84, [C], sz: 10pt)

  // ---- E：右上泥板 4 行 + 下方续 2 行（编号 4–9） ----
  blob(((540, 20), (668, 18), (672, 40), (670, 84), (640, 88), (548, 86), (538, 76)))
  grow(546, 662, 34, 8, 12)
  grow(552, 624, 50, 5, 13)
  grow(548, 628, 64, 6, 14)
  grow(552, 640, 78, 6, 15)
  num(686, 22, [4])
  num(686, 46, [5])
  num(688, 68, [6])
  num(688, 90, [7])
  // E 下方续行 8、9
  grow(548, 670, 121, 9, 16)
  grow(542, 660, 137, 9, 17)
  num(692, 121, [8])
  num(694, 138, [9])

  // ==================== 中排左：D（弧形带 + 横带） ====================
  // 弧形带中心线
  let mid = ((52, 140), (60, 164), (72, 188), (86, 210), (100, 229), (116, 244), (130, 253))
  // 弧带两条边界
  let o1 = ((54, 128), (62, 152), (74, 176), (88, 198), (103, 217), (120, 232), (136, 241))
  let i1 = ((41, 148), (47, 173), (58, 197), (72, 219), (88, 238), (106, 253), (124, 263))
  draw.line(..o1.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(..i1.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 0.7pt))
  // 弧带内沿中线排符号
  for i in range(6) {
    let p = mid.at(i)
    glyph(p.at(0), p.at(1), 9, i * 5 + 2)
  }
  // 弧带下端接横带（两行）
  draw.line(P(50, 266), P(130, 262), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(66, 288), P(254, 284), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(48, 258), P(66, 288), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(130, 248), P(254, 250), stroke: (paint: ink, thickness: 0.7pt))
  grow(76, 246, 262, 10, 18, h: 12)
  grow(76, 248, 276, 10, 19, h: 12)
  lab(46, 264, [D], sz: 10pt)

  // ==================== 中排中：F、G、H ====================
  // ---- F：长方形泥板，3 行，右下阴影 ----
  blob(((273, 126), (534, 130), (534, 200), (528, 206), (273, 204), (270, 140)))
  hatch(300, 166, 530, 202)
  grow(282, 522, 137, 12, 20, h: 14)
  grow(300, 524, 153, 12, 21, h: 14)
  grow(298, 520, 178, 12, 22, h: 14)
  lab(315, 196, [F], sz: 10pt)

  // ---- G：圆角泥板，3 行 ----
  blob(((282, 232), (528, 230), (534, 248), (532, 276), (520, 286), (290, 288), (274, 276), (274, 246)))
  hatch(300, 262, 528, 286)
  grow(286, 520, 242, 12, 23, h: 14)
  grow(288, 522, 256, 12, 24, h: 14)
  grow(286, 520, 270, 12, 25, h: 14)
  lab(308, 262, [G], sz: 10pt)

  // ---- H：带阴影的泥板，4 行 ----
  blob(((270, 306), (530, 304), (532, 360), (524, 380), (276, 382), (266, 366), (267, 316)))
  hatch(276, 352, 530, 380)
  hatch(480, 320, 528, 350)
  grow(282, 518, 318, 12, 26, h: 14)
  grow(280, 520, 332, 12, 27, h: 14)
  grow(280, 520, 344, 12, 28, h: 14)
  grow(280, 500, 358, 11, 29, h: 13)
  lab(288, 358, [H], sz: 10pt)
  // H 右侧虚线框
  draw.line(close: true, P(538, 300), P(608, 302), P(606, 372), P(540, 370),
    stroke: (paint: soft, thickness: 0.6pt, dash: (3pt, 2pt)))

  // ==================== 中排右：J、K、L、M、N ====================
  // ---- J：圆形印纹 ----
  let ovalJ = oval(578, 150, 30, 27, rot: 8deg)
  // 圆内符号（下部弧形排列）与排线
  for i in range(6) {
    let a = 200deg + i * 28deg
    glyph(578 + 18 * calc.cos(a), 150 + 16 * calc.sin(a), 9, i * 3 + 1)
  }
  hatch(556, 130, 600, 146, step: 6)
  lab(548, 178, [J], sz: 10pt)

  // ---- K：右上椭圆印纹（5 行） ----
  blob(((638, 116), (668, 114), (686, 130), (688, 160), (680, 182), (650, 186), (632, 176), (626, 150), (628, 126)))
  grow(634, 682, 128, 6, 30, h: 12)
  grow(634, 682, 143, 6, 31, h: 12)
  grow(636, 680, 158, 6, 32, h: 12)
  grow(636, 680, 171, 6, 33, h: 12)
  grow(640, 676, 181, 5, 34, h: 11)
  lab(622, 120, [K], sz: 10pt)
  // K 下方小残片
  blob(((638, 194), (682, 192), (686, 206), (664, 210), (636, 206)), fill: rgb("#ececec"), stroke: 0.7pt)
  hatch(640, 196, 682, 208, step: 5)

  // ---- L：不规则泥板，3 行 ----
  blob(((560, 192), (588, 188), (608, 198), (612, 230), (604, 248), (566, 250), (552, 240), (554, 210)))
  hatch(574, 226, 606, 246)
  grow(572, 602, 202, 4, 35, h: 11)
  grow(568, 600, 218, 4, 36, h: 11)
  grow(564, 590, 236, 3, 37, h: 11)
  lab(548, 247, [L], sz: 10pt)

  // ---- M：上下两片 ----
  blob(((630, 250), (676, 242), (698, 250), (700, 270), (680, 282), (644, 278), (628, 264)))
  hatch(650, 250, 696, 280)
  grow(660, 696, 258, 4, 38, h: 11)
  grow(638, 692, 269, 5, 39, h: 11)
  blob(((624, 288), (676, 284), (698, 296), (700, 320), (668, 326), (632, 322), (622, 306)))
  grow(642, 692, 300, 5, 40, h: 11)
  grow(636, 694, 316, 5, 41, h: 11)
  lab(620, 308, [M], sz: 10pt)

  // ---- N：虚线轮廓的长形泥板，4 行 ----
  draw.line(close: true, P(552, 272), P(600, 270), P(610, 286), P(608, 330), P(602, 354),
    P(594, 360), P(560, 358), P(546, 340), P(548, 290),
    stroke: (paint: soft, thickness: 0.6pt, dash: (3pt, 2pt)))
  grow(556, 600, 282, 5, 42, h: 12)
  grow(554, 602, 300, 5, 43, h: 12)
  grow(566, 598, 320, 4, 44, h: 12)
  grow(580, 594, 342, 2, 45, h: 11)
  lab(543, 308, [N], sz: 10pt)

  // ==================== 中排左下：I（长行 + 竖列） ====================
  grow(16, 250, 320, 20, 46, h: 12)
  grow(210, 250, 340, 4, 47, h: 10)
  for i in range(4) {
    glyph(241, 320 + i * 12, 9, i * 5 + 1)
  }
  lab(38, 344, [I], sz: 9pt)
  // I 下方与旁边的小竖列（旋转的符号串）
  for i in range(6) {
    glyph(244, 330 + i * 11, 8, i * 3 + 4)
  }

  // ==================== U、P、Q、T、R、S、V ====================
  // ---- U：小碗形残片 ----
  blob(((346, 398), (368, 392), (430, 394), (456, 400), (458, 416), (440, 426), (400, 430), (356, 424), (344, 412)))
  hatch(350, 414, 454, 428)
  grow(360, 444, 404, 6, 48, h: 11)
  grow(360, 440, 416, 6, 49, h: 10)
  lab(352, 408, [U], sz: 10pt)

  // ---- P：横向残片，2 行 ----
  blob(((46, 456), (140, 452), (146, 462), (140, 476), (60, 480), (44, 470)))
  grow(52, 132, 460, 6, 50, h: 12)
  grow(52, 130, 472, 5, 51, h: 11)
  lab(38, 470, [P], sz: 10pt)

  // ---- Q：三条波浪形带状残片 ----
  // 第 1 条（两行）
  draw.line(close: true, P(174, 456), P(220, 452), P(300, 454), P(340, 458), P(336, 486), P(280, 490),
    P(200, 488), P(176, 482), stroke: (paint: ink, thickness: 0.7pt))
  grow(184, 332, 464, 10, 52, h: 12)
  grow(184, 332, 478, 10, 53, h: 12)
  // 第 2 条（两行）
  draw.line(close: true, P(174, 496), P(230, 494), P(338, 496), P(338, 524), P(260, 526), P(174, 522),
    stroke: (paint: ink, thickness: 0.7pt))
  grow(184, 330, 505, 10, 54, h: 12)
  grow(184, 330, 518, 10, 55, h: 12)
  // 第 3 条（两行）
  draw.line(close: true, P(172, 536), P(230, 534), P(338, 536), P(334, 562), P(260, 566), P(172, 560),
    stroke: (paint: ink, thickness: 0.7pt))
  grow(182, 330, 545, 10, 56, h: 12)
  grow(182, 330, 556, 10, 57, h: 12)
  lab(160, 526, [Q], sz: 10pt)

  // ---- T：残片，1 行大符号 + 底部排线 ----
  blob(((50, 508), (144, 504), (150, 528), (142, 544), (52, 548), (46, 524)))
  hatch(54, 532, 140, 548)
  grow(62, 136, 520, 5, 58, h: 16)
  lab(40, 524, [T], sz: 10pt)

  // ---- R：上宽下窄的残片，4 行 ----
  blob(((390, 456), (470, 454), (500, 462), (504, 486), (488, 514), (460, 534), (420, 538), (392, 526), (384, 498)))
  grow(398, 492, 468, 7, 59, h: 12)
  grow(398, 492, 486, 7, 60, h: 12)
  grow(402, 486, 504, 6, 61, h: 11)
  grow(410, 480, 520, 5, 62, h: 11)
  lab(388, 532, [R], sz: 10pt)

  // ---- S：月牙形细长残片，单行 ----
  draw.line(close: true, P(548, 442), P(590, 436), P(650, 444), P(656, 452), P(620, 464), P(560, 462), P(542, 452),
    stroke: (paint: ink, thickness: 0.7pt))
  grow(556, 640, 450, 7, 63, h: 10)
  lab(540, 470, [S], sz: 10pt)

  // ---- V：圆形印纹（外圈符号 + 中央牛形） ----
  let ovalV = oval(584, 532, 44, 42)
  // 外圈上方沿弧排符号
  for i in range(6) {
    let a = 195deg + i * 26deg
    glyph(584 + 32 * calc.cos(a), 532 + 30 * calc.sin(a), 10, i * 4 + 2)
  }
  // 中央牛形（简化侧影：躯干、头、角、四腿、尾）
  draw.line(close: true, P(556, 522), P(590, 516), P(606, 522), P(608, 540), P(594, 548), P(562, 544), P(552, 534),
    stroke: (paint: ink, thickness: 0.8pt))
  // 头与角
  draw.line(close: true, P(606, 522), P(618, 512), P(626, 518), P(622, 530), P(608, 534),
    stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(618, 512), P(614, 502), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(622, 514), P(630, 506), stroke: (paint: ink, thickness: 0.8pt))
  // 腿
  for lx in (562, 576, 590, 600) {
    draw.line(P(lx, 544), P(lx - 2, 558), stroke: (paint: ink, thickness: 0.8pt))
  }
  // 尾
  draw.line(P(554, 526), P(546, 540), stroke: (paint: ink, thickness: 0.8pt))
  lab(550, 526, [V], sz: 10pt)

  // ==================== W：左侧 8 行（残缺） ====================
  for r in range(8) {
    let yy = 656 + r * 18.3
    grow(58, 146, yy, 8, 64 + r, h: 12)
    num(150, yy, str(r + 1))
  }
  lab(75, 636, [W], sz: 10pt)
  num(108, 636, "(残缺)", sz: 6.6pt, anchor: "west")

  // ==================== X：中部 3 行 ====================
  // 第一行较长（含 "?" 与竖划）
  grow(240, 430, 685, 12, 72, h: 12)
  glyph(224, 685, 11, 7)
  num(440, 685, [2], anchor: "west")
  grow(174, 430, 705, 13, 73, h: 12)
  num(440, 705, [3], anchor: "west")
  grow(212, 430, 725, 12, 74, h: 12)
  lab(336, 664, [X], sz: 10pt)

  // ==================== Y：宽行符号串（3 长行 + 第 4 短行） ====================
  grow(66, 664, 852, 28, 80, h: 13)
  grow(70, 668, 878, 28, 81, h: 13)
  grow(126, 654, 900, 24, 82, h: 13)
  grow(290, 410, 924, 7, 83, h: 13)
  num(430, 924, [4], anchor: "west")
  lab(372, 840, [Y], sz: 10pt)

  // ==================== Z：右上大块 9 行 ====================
  let zstarts = (445, 461, 472, 420, 421, 420, 503, 440, 427)
  let zends = (692, 694, 693, 693, 694, 694, 694, 694, 694)
  let zn = (15, 14, 13, 16, 16, 16, 11, 15, 15)
  for r in range(9) {
    let yy = 623 + r * 20.4
    grow(zstarts.at(r), zends.at(r), yy, zn.at(r), 90 + r, h: 13)
    num(704, yy, str(r + 1), anchor: "east")
  }
  lab(500, 602, [Z], sz: 10pt)

  // ==================== F′：两行 ====================
  grow(16, 430, 969, 18, 100, h: 13)
  grow(146, 432, 997, 15, 101, h: 13)
  num(440, 969, [1], anchor: "west")
  num(440, 997, [2], anchor: "west")
  lab(220, 932, [F′], sz: 10pt)

  // ==================== A′ (incomplete)：5 行 ====================
  grow(484, 640, 947, 8, 102, h: 12)
  num(688, 947, [1])
  grow(484, 638, 973, 8, 103, h: 12)
  num(688, 973, [2])
  glyph(468, 973, 12, 7)
  grow(586, 618, 981, 2, 104, h: 10)
  grow(484, 616, 990, 7, 105, h: 12)
  num(688, 990, [3])
  grow(484, 616, 1014, 7, 106, h: 12)
  num(688, 1014, [4])
  grow(498, 522, 1036, 2, 107, h: 10)
  num(688, 1036, [5])
  num(658, 990, "?", sz: 9pt)
  num(658, 1014, "?", sz: 9pt)
  num(660, 1036, "?", sz: 9pt)
  lab(568, 918, [A′], sz: 10pt)
  num(592, 918, "(残缺)", sz: 6.6pt, anchor: "west")

  // ==================== B′、C′、D′ ====================
  // B′
  grow(32, 158, 1067, 8, 108, h: 12)
  lab(78, 1032, [B′], sz: 10pt)
  // C′：一行 + 竖线
  grow(198, 258, 1067, 5, 109, h: 12)
  draw.line(P(236, 1060), P(236, 1100), stroke: (paint: ink, thickness: 0.7pt))
  lab(238, 1032, [C′], sz: 10pt)
  // D′：一行
  grow(310, 456, 1068, 9, 110, h: 12)
  lab(388, 1032, [D′], sz: 10pt)
  // E′：斜置的小片段与下方小符号
  grow(552, 636, 1086, 5, 111, h: 14)
  draw.line(P(548, 1098), P(640, 1094), stroke: (paint: ink, thickness: 0.6pt))
  grow(566, 618, 1124, 4, 112, h: 8)
  num(546, 1080, "?", sz: 9pt)
  num(560, 1130, "?", sz: 9pt)
  num(636, 1128, "?", sz: 9pt)
  lab(608, 1062, [E′], sz: 10pt)
  // G′：短行
  grow(52, 156, 1100, 7, 113, h: 11)
  lab(24, 1098, [G′], sz: 10pt)

  // ==================== H′ (incomplete)：4 行 ====================
  grow(138, 260, 1165, 8, 114, h: 12)
  num(278, 1165, [1])
  glyph(126, 1165, 11, 7)
  grow(96, 260, 1193, 10, 115, h: 12)
  num(278, 1193, [2])
  glyph(88, 1193, 11, 7)
  grow(90, 258, 1224, 10, 116, h: 12)
  num(278, 1224, [3])
  grow(8, 258, 1253, 14, 117, h: 12)
  num(278, 1253, [4])
  lab(112, 1131, [H′], sz: 10pt)
  num(142, 1131, "(残缺)", sz: 6.6pt, anchor: "west")

  // ==================== I′ (incomplete)：3 行 ====================
  grow(348, 686, 1159, 17, 118, h: 12)
  num(704, 1159, [1], anchor: "east")
  glyph(332, 1159, 11, 7)
  grow(330, 686, 1185, 18, 119, h: 12)
  num(704, 1185, [2], anchor: "east")
  glyph(318, 1185, 11, 7)
  grow(464, 686, 1211, 13, 120, h: 12)
  num(704, 1211, [3], anchor: "east")
  lab(504, 1131, [I′], sz: 10pt)
  num(534, 1131, "(残缺)", sz: 6.6pt, anchor: "west")

  // ==================== K′：7 行 ====================
  let kstarts = (440, 410, 378, 427, 449, 510, 356)
  let kends = (650, 651, 650, 651, 651, 651, 651)
  let kn = (11, 13, 14, 11, 11, 8, 15)
  for r in range(7) {
    let yy = 1284 + r * 29.8
    grow(kstarts.at(r), kends.at(r), yy, kn.at(r), 130 + r, h: 13)
    if r == 0 { num(662, yy, [1]) }
  }
  lab(548, 1258, [K′], sz: 10pt)

  // ==================== J′：5 行 + 底部小片 ====================
  let jstarts = (62, 60, 60, 60, 62)
  let jends = (230, 230, 258, 272, 256)
  let jn = (9, 9, 11, 12, 11)
  for r in range(5) {
    let yy = 1324 + r * 30.5
    grow(jstarts.at(r), jends.at(r), yy, jn.at(r), 140 + r, h: 14)
    num(36, yy, str(r + 1))
  }
  grow(198, 220, 1476, 2, 146, h: 13)
  grow(200, 246, 1493, 3, 147, h: 13)
  grow(194, 228, 1500, 2, 148, h: 10)
  lab(162, 1270, [J′], sz: 10pt)
})
