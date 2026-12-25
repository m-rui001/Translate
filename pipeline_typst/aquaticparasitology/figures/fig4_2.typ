// =====================================================================
// 图 4.2  丝囊霉（Aphanomyces）生活史循环示意图
// 原图 1250 x 1084 px；坐标沿用原图像素（左上原点，y 向下）。
// 中央：患病的鱼（体侧红斑病灶）与螯虾，置于浅蓝水体圆斑内。
// 3：营养菌丝（宿主组织内的无隔菌丝）；4–5：游动孢子囊形成与游动孢子释放；
// 1：游动孢子（具两根鞭毛）；2：宿主皮肤组织切面与侵入的菌丝。
// 红色引线连接鱼体病灶与皮肤切面；青色弯箭头构成生活史循环。
// =====================================================================
#set page(width: 16cm, height: 13.8752cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1084
#let u = 16cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 7pt, fill: black, anchor: "center", ang: 0deg, bold: false) = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" },
    rotate(ang, reflow: true, body)), anchor: anchor)
#let circ(cx, cy, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(cx, cy), radius: r * u, fill: fill,
  stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(cx, cy, rx, ry, fill: none, stroke: none, sw: 1pt, ang: 0deg) = draw.circle(
  P(cx, cy), radius: (rx * u, ry * u), angle: ang, fill: fill,
  stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let smooth(pts, closed: true, n: 10) = {
  let m = pts.len()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  let out = ()
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: none, sw: 1pt, n: 10) = {
  let s = smooth(pts, closed: true, n: n)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), close: true, fill: fill,
    stroke: if stroke == none { none } else { sw + stroke })
}
#let curve(pts, stroke: 1pt, n: 10) = {
  let s = smooth(pts, closed: false, n: n)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: stroke)
}
// 菌丝带：外深内浅的双层粗线
#let hypha(pts, w: 7.3pt, col: rgb("#8d8b85"), core: rgb("#b3b1a9")) = {
  let s = smooth(pts, closed: false, n: 12)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#6f6d68"), thickness: w + 2.5pt), line-cap: "round")
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: w), line-cap: "round")
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: core, thickness: w * 0.38), line-cap: "round")
}
// 细的绿青色菌丝
#let thinHypha(pts, w: 2.2pt, col: rgb("#5e9a8c")) = {
  let s = smooth(pts, closed: false, n: 12)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: w), line-cap: "round")
}
// 粉红组织背景（圆形裁切内铺满纤维纹理）
#let tissue(cx, cy, r, seed: 0) = {
  circ(cx, cy, r, fill: rgb("#f2d2cd"), stroke: none)
  // 用固定伪随机数生成 46 条交错纤维
  for i in range(46) {
    let a = (i * 137.5 + seed * 31) * calc.pi / 180
    let off = (calc.rem(i * 73 + seed * 17, 100) / 100 - 0.5) * r
    let x0 = cx + off * calc.cos(a + 1.57) - r * calc.cos(a)
    let y0 = cy + off * calc.sin(a + 1.57) - r * calc.sin(a)
    let x1 = cx + off * calc.cos(a + 1.57) + r * calc.cos(a)
    let y1 = cy + off * calc.sin(a + 1.57) + r * calc.sin(a)
    let c = if calc.rem(i, 3) == 0 { rgb("#e3aaa4") } else { rgb("#e9b8b1") }
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: c, thickness: if calc.rem(i, 2) == 0 { 1.6pt } else { 1pt }))
  }
}
// 青色周期弯箭头
#let cycArrow(pts) = {
  let s = smooth(pts, closed: false, n: 16)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#5bbdb8"), thickness: 3.2pt), line-cap: "round",
    mark: (end: "stealth", fill: rgb("#5bbdb8"), scale: 1.5))
}
// 游动孢子：球体 + 鞭毛
#let zoospore(cx, cy, r, nflag: 3, ang0: -70deg) = {
  // 鞭毛（从球体一侧伸出）
  for k in range(nflag) {
    let a = (ang0 + k * 14deg)
    let ar = a * calc.pi / 180
    let bx = cx + r * 0.85 * calc.cos(ar)
    let by = cy + r * 0.85 * calc.sin(ar)
    let len = r * 4.6
    curve(((bx, by), (bx + len * 0.35 * calc.cos(ar) - 6, by + len * 0.35 * calc.sin(ar) + 10),
           (bx + len * 0.7 * calc.cos(ar) + 4, by + len * 0.7 * calc.sin(ar) - 8),
           (bx + len * calc.cos(ar) + 10, by + len * calc.sin(ar) + 12)),
          stroke: (paint: rgb("#4e5a3c"), thickness: 2.4pt))
  }
  circ(cx, cy, r, fill: rgb("#8e9a62"), stroke: rgb("#5a6438"), sw: 1.4pt)
  circ(cx - r * 0.22, cy - r * 0.25, r * 0.52, fill: rgb("#a6b078"), stroke: none)
  circ(cx + r * 0.28, cy + r * 0.3, r * 0.45, fill: rgb("#77824e"), stroke: none)
}

#context canvas({
  draw.rect((0pt, 0pt), (W * u, -H * u), fill: white, stroke: none)

  // ------------------------------------------------------------------
  // 中央水体圆斑 + 鱼 + 螯虾
  // ------------------------------------------------------------------
  circ(655, 598, 208, fill: rgb("#b5d3de"), stroke: none)
  // 水体中淡色气泡/波纹
  for p in ((505, 570, 16), (790, 520, 12), (745, 620, 9), (520, 640, 10), (800, 585, 7)) {
    circ(p.at(0), p.at(1), p.at(2), fill: none, stroke: rgb("#c6e0e8"), sw: 1.4pt)
  }

  // ======================= 鱼（头左、尾右） =======================
  // 背鳍（棘状，位于体背上方）
  for i in range(17) {
    let x0 = 486 + i * 16
    let yb = 385 - 6 * calc.sin(i / 16 * calc.pi)
    let yt = 332 + 14 * calc.sin(i / 16 * calc.pi) + 3 * calc.sin(i * 1.9)
    draw.line(P(x0, yb), P(x0 + 6, yt), P(x0 + 15, yb), close: true,
      fill: rgb("#a9a352"), stroke: (paint: rgb("#5e5a26"), thickness: 1pt))
  }
  // 背鳍基膜
  blob(((482, 390), (540, 372), (640, 366), (740, 372), (776, 386), (740, 392), (640, 388), (540, 392)),
       fill: rgb("#8f8a44"), stroke: rgb("#5e5a26"), sw: 1pt)
  // 躯干轮廓
  let fishBody = (
    (378, 456), (386, 438), (404, 420), (430, 406), (468, 392), (515, 382), (570, 376),
    (630, 372), (690, 374), (742, 382), (774, 392), (792, 404), (796, 430), (794, 452),
    (778, 470), (742, 484), (696, 500), (640, 512), (580, 514), (522, 506), (472, 492),
    (432, 478), (400, 470), (382, 464),
  )
  blob(fishBody, fill: rgb("#7f8a48"), stroke: rgb("#4c5428"), sw: 2pt)
  // 背部深色区
  blob(((400, 432), (440, 406), (500, 388), (580, 378), (670, 376), (750, 388), (786, 408),
        (760, 420), (680, 410), (590, 410), (500, 424), (446, 446)), fill: rgb("#6d7a3c"), stroke: none)
  // 腹部/喉部浅黄
  blob(((384, 458), (402, 452), (450, 462), (510, 478), (580, 494), (660, 496), (740, 474),
        (778, 462), (740, 484), (696, 500), (640, 510), (580, 512), (520, 504), (468, 488),
        (424, 472)), fill: rgb("#c9bd68"), stroke: none)
  // 鳃盖弧线
  curve(((452, 414), (474, 438), (478, 468), (460, 490)), stroke: (paint: rgb("#4c5428"), thickness: 2.2pt))
  curve(((466, 424), (486, 446), (488, 470), (474, 488)), stroke: (paint: rgb("#9aa25a"), thickness: 1.4pt))
  // 鳞片（沿体侧排列的弧形）
  for row in range(5) {
    for col in range(11) {
      let sx = 492 + col * 24 + row * 6
      let sy = 424 + row * 14 + 6 * calc.sin(col * 0.7)
      if sx < 742 - row * 6 {
        curve(((sx - 6, sy - 9), (sx + 6, sy - 4), (sx + 6, sy + 4), (sx - 6, sy + 9)), stroke: (paint: rgb("#5f6a32"), thickness: 1.3pt))
      }
    }
  }
  // 侧线
  curve(((470, 448), (560, 456), (660, 452), (760, 438)), stroke: (paint: rgb("#aeb268"), thickness: 1.6pt))
  // 眼（白圈黑瞳）
  circ(432, 452, 15, fill: rgb("#f4f0e2"), stroke: rgb("#3a3a24"), sw: 1.5pt)
  circ(431, 452, 7.5, fill: rgb("#1c1c18"), stroke: none)
  circ(428, 448, 2.4, fill: rgb("#ffffff"), stroke: none)
  // 口
  curve(((378, 456), (392, 462), (410, 468)), stroke: (paint: rgb("#3a3a24"), thickness: 2.2pt))
  curve(((384, 464), (400, 471), (416, 474)), stroke: (paint: rgb("#3a3a24"), thickness: 1.6pt))
  // 胸鳍
  blob(((514, 470), (548, 478), (572, 498), (548, 502), (518, 488)), fill: rgb("#b0a858"), stroke: rgb("#5e5a26"), sw: 1.2pt)
  for k in range(4) {
    draw.line(P(524 + k * 9, 478 + k * 2), P(552 + k * 6, 496), stroke: (paint: rgb("#6d6a30"), thickness: 1pt))
  }
  // 腹鳍
  blob(((548, 498), (566, 520), (590, 534), (600, 516), (588, 500)), fill: rgb("#b0a858"), stroke: rgb("#5e5a26"), sw: 1.2pt)
  // 臀鳍
  blob(((686, 504), (712, 524), (744, 536), (764, 524), (752, 502), (716, 500)), fill: rgb("#b0a858"), stroke: rgb("#5e5a26"), sw: 1.2pt)
  for k in range(5) {
    draw.line(P(700 + k * 10, 504), P(708 + k * 9, 526 + 4 * calc.sin(k)), stroke: (paint: rgb("#6d6a30"), thickness: 1pt))
  }
  // 尾鳍（分叉，带鳍条）
  blob(((790, 400), (826, 382), (868, 356), (866, 392), (848, 428), (866, 464), (868, 498),
        (830, 478), (792, 466)), fill: rgb("#b0a858"), stroke: rgb("#5e5a26"), sw: 1.6pt)
  for k in range(7) {
    let t = k / 6
    draw.line(P(792, 412 + t * 42), P(860 - 14 * calc.sin(t * calc.pi), 364 + t * 130),
      stroke: (paint: rgb("#6d6a30"), thickness: 1pt))
  }
  // 尾柄深色带
  blob(((770, 396), (792, 402), (794, 466), (770, 472), (760, 436)), fill: rgb("#5f6a32"), stroke: none)

  // 病灶（红色竖椭圆 + 红色圈注）
  ell(590, 453, 26, 42, fill: rgb("#c84430"), stroke: rgb("#8f2a1c"), sw: 1.6pt)
  ell(588, 448, 12, 26, fill: rgb("#e06448"), stroke: none)
  ell(592, 460, 20, 30, fill: rgb("#b03824"), stroke: none)
  circ(590, 453, 56, fill: none, stroke: rgb("#e0503c"), sw: 2.8pt)

  // ======================= 螯虾（龙虾幼体，头左、尾右） =======================
  // 腹部体节（右侧，向后渐窄）
  blob(((636, 648), (670, 640), (706, 646), (730, 662), (734, 686), (718, 700), (686, 704),
        (654, 700), (636, 682)), fill: rgb("#c98a3c"), stroke: rgb("#8a5a1c"), sw: 1.6pt)
  for k in range(4) {
    let x = 664 + k * 15
    curve(((x, 646 - k), (x + 6, 672), (x, 700 + k)), stroke: (paint: rgb("#8a5a1c"), thickness: 1.4pt))
  }
  // 尾扇（3 叶）
  blob(((730, 660), (756, 646), (772, 656), (754, 672)), fill: rgb("#d09a4a"), stroke: rgb("#8a5a1c"), sw: 1.2pt)
  blob(((734, 682), (766, 682), (776, 700), (750, 704)), fill: rgb("#d09a4a"), stroke: rgb("#8a5a1c"), sw: 1.2pt)
  blob(((722, 696), (748, 722), (750, 746), (728, 734)), fill: rgb("#d09a4a"), stroke: rgb("#8a5a1c"), sw: 1.2pt)
  // 头胸部
  blob(((552, 660), (576, 640), (612, 640), (640, 656), (646, 684), (628, 706), (592, 712),
        (562, 700)), fill: rgb("#c98a3c"), stroke: rgb("#8a5a1c"), sw: 1.8pt)
  // 额剑（rostrum）与头前端
  draw.line(P(556, 658), P(512, 648), P(498, 640), stroke: (paint: rgb("#b07828"), thickness: 4pt), line-cap: "round")
  draw.line(P(560, 672), P(520, 676), stroke: (paint: rgb("#8a5a1c"), thickness: 3pt), line-cap: "round")
  // 复眼（黑珠）
  circ(550, 654, 8, fill: rgb("#2a2018"), stroke: rgb("#1a140e"), sw: 1pt)
  circ(546, 650, 3, fill: rgb("#6a5a48"), stroke: none)
  // 触角（两条长鞭）
  curve(((558, 646), (530, 620), (510, 606), (488, 600)), stroke: (paint: rgb("#8a5a1c"), thickness: 2.6pt))
  curve(((566, 642), (548, 612), (536, 590), (516, 578)), stroke: (paint: rgb("#8a5a1c"), thickness: 2pt))
  // 螯足（左侧大螯）
  // 螯臂
  draw.line(P(566, 692), P(530, 706), P(504, 700), stroke: (paint: rgb("#c98a3c"), thickness: 12pt), line-cap: "round")
  draw.line(P(566, 692), P(530, 706), P(504, 700), stroke: (paint: rgb("#e0a658"), thickness: 6pt), line-cap: "round")
  // 大螯（两指）
  blob(((502, 682), (484, 674), (470, 684), (482, 700), (500, 706)), fill: rgb("#d09a4a"), stroke: rgb("#8a5a1c"), sw: 1.4pt)
  blob(((502, 704), (478, 712), (466, 726), (488, 728), (506, 718)), fill: rgb("#d09a4a"), stroke: rgb("#8a5a1c"), sw: 1.4pt)
  // 步足（下方 4 对细足）
  for k in range(4) {
    let x0 = 590 + k * 18
    draw.line(P(x0, 706), P(x0 - 8, 728), P(x0 - 10 + k * 5, 748), stroke: (paint: rgb("#b07828"), thickness: 3pt), line-cap: "round")
    draw.line(P(x0 + 6, 708), P(x0 + 14, 730), P(x0 + 24, 744), stroke: (paint: rgb("#b07828"), thickness: 2.4pt), line-cap: "round")
  }
  // 头胸甲纹理
  curve(((572, 664), (600, 650), (630, 664)), stroke: (paint: rgb("#9a6a26"), thickness: 1.4pt))
  curve(((580, 688), (610, 680), (636, 692)), stroke: (paint: rgb("#9a6a26"), thickness: 1.2pt))

  // ------------------------------------------------------------------
  // 面板 3（左上）：组织中营养菌丝
  // ------------------------------------------------------------------
  draw.clip({ circ(300, 178, 180, fill: none) }, {
    tissue(300, 178, 180, seed: 1)
    // 粗菌丝带（多方向交叉）
    hypha(((150, 70), (240, 130), (330, 160), (430, 120)), w: 7.3pt)
    hypha(((210, 20), (250, 110), (300, 200), (410, 250)), w: 6.8pt)
    hypha(((400, 30), (360, 110), (330, 200), (300, 300)), w: 7.8pt)
    hypha(((130, 190), (230, 200), (340, 240), (450, 300)), w: 7.3pt)
    hypha(((170, 310), (270, 280), (380, 290), (470, 330)), w: 6.8pt)
    hypha(((380, 140), (300, 190), (230, 250), (150, 330)), w: 6.2pt)
    hypha(((250, 60), (290, 140), (360, 250), (430, 330)), w: 6.2pt)
    // 细的青绿菌丝 + 小点
    thinHypha(((160, 110), (230, 170), (300, 230), (360, 320)))
    thinHypha(((280, 40), (330, 120), (390, 180), (450, 200)))
    thinHypha(((200, 240), (280, 220), (360, 210), (440, 160)))
    for p in ((176, 124), (240, 182), (300, 236), (356, 316), (288, 56), (336, 126), (392, 184), (444, 198), (214, 236), (300, 214), (380, 206), (432, 168)) {
      circ(p.at(0), p.at(1), 3, fill: rgb("#4e7f74"), stroke: none)
    }
  }, mode: "inside")
  circ(300, 178, 180, fill: none, stroke: rgb("#f6e4e0"), sw: 2pt)

  // ------------------------------------------------------------------
  // 面板 4–5（右上）：孢子囊形成与游动孢子释放
  // ------------------------------------------------------------------
  draw.clip({ circ(1020, 170, 180, fill: none) }, {
    tissue(1020, 170, 180, seed: 2)
    hypha(((880, 210), (960, 220), (1050, 250), (1160, 220)), w: 7.8pt)
    hypha(((900, 70), (930, 150), (1000, 230), (1090, 310)), w: 6.8pt)
    hypha(((1150, 40), (1130, 130), (1140, 230), (1170, 320)), w: 7.3pt)
    hypha(((860, 300), (960, 290), (1060, 310), (1150, 290)), w: 6.2pt)
    hypha(((1010, 60), (1040, 140), (1100, 190), (1180, 150)), w: 5.7pt)
    thinHypha(((890, 140), (960, 170), (1030, 210), (1100, 260)))
    thinHypha(((1100, 100), (1060, 170), (1000, 240), (930, 300)))
    // 孢子囊 1（左侧，较小，串珠状绿球簇）：柄 + 球簇
    hypha(((936, 196), (930, 172), (930, 152)), w: 3.1pt, col: rgb("#86a884"), core: rgb("#a8c4a4"))
    for p in ((916, 128), (932, 118), (946, 126), (922, 142), (940, 142), (930, 154), (950, 140)) {
      circ(p.at(0), p.at(1), 9, fill: rgb("#8fae8c"), stroke: rgb("#4e6a4c"), sw: 1pt)
    }
    // 孢子囊 2（右侧，较大）：柄 + 球簇
    hypha(((1108, 150), (1118, 128), (1112, 112)), w: 3.1pt, col: rgb("#86a884"), core: rgb("#a8c4a4"))
    for p in ((1086, 96), (1100, 82), (1118, 78), (1134, 86), (1096, 106), (1114, 100), (1130, 106),
              (1104, 122), (1122, 120), (1090, 118), (1112, 70), (1128, 70)) {
      circ(p.at(0), p.at(1), 10, fill: rgb("#a4c09a"), stroke: rgb("#4e6a4c"), sw: 1.1pt)
    }
    // 向下伸出的菌丝与破裂孢子囊（释放游动孢子）
    hypha(((1078, 344), (1084, 390), (1092, 430), (1090, 462)), w: 4.2pt, col: rgb("#86a884"), core: rgb("#a8c4a4"))
    // 破裂的孢子囊（小绿球簇 + 开口）
    for p in ((1066, 476), (1078, 468), (1090, 472), (1102, 466), (1080, 484), (1096, 484), (1088, 492)) {
      circ(p.at(0), p.at(1), 7, fill: rgb("#a4c09a"), stroke: rgb("#4e6a4c"), sw: 1pt)
    }
    // 散出的游动孢子（灰绿色小球）
    for p in ((1074, 520, 9), (1090, 538, 8), (1122, 535, 7), (1074, 566, 9), (1058, 548, 6)) {
      circ(p.at(0), p.at(1), p.at(2), fill: rgb("#93a08a"), stroke: rgb("#5e6a56"), sw: 1pt)
      circ(p.at(0) - 2, p.at(1) - 2, p.at(2) * 0.45, fill: rgb("#b8c2ac"), stroke: none)
    }
    // 黑色小箭头（指向释放处）
    draw.line(P(1002, 480), P(1032, 480), stroke: (paint: rgb("#1a1a1a"), thickness: 3pt),
      mark: (end: "stealth", fill: rgb("#1a1a1a"), scale: 1.3))
  }, mode: "inside")
  circ(1020, 170, 180, fill: none, stroke: rgb("#f6e4e0"), sw: 2pt)

  // ------------------------------------------------------------------
  // 面板 1（右下）：游动孢子放大（蓝色水体）
  // ------------------------------------------------------------------
  circ(1050, 865, 225, fill: rgb("#93b2bf"), stroke: rgb("#6f8e9c"), sw: 1.2pt)
  // 水体纹理/气泡
  for p in ((900, 720, 18), (1180, 700, 14), (1210, 940, 20), (880, 960, 10), (980, 760, 8), (1150, 1030, 12), (860, 850, 7)) {
    circ(p.at(0), p.at(1), p.at(2), fill: rgb("#a4c2ce"), stroke: rgb("#b6d2dc"), sw: 1.2pt)
  }
  zoospore(1040, 662, 15, nflag: 2, ang0: -100deg)
  zoospore(958, 815, 27, nflag: 2, ang0: -105deg)
  zoospore(1010, 985, 45, nflag: 3, ang0: -35deg)

  // ------------------------------------------------------------------
  // 面板 2（左下）：宿主皮肤切面 + 侵入菌丝
  // ------------------------------------------------------------------
  draw.clip({ circ(265, 845, 190, fill: none) }, {
    // 圆形裁切底（红色边环）
    circ(265, 845, 190, fill: rgb("#f2ded8"), stroke: none)
    // 底部肌肉层（粉色横纹）
    draw.rect(P(78, 868), P(452, 1032), fill: rgb("#e6b3aa"), stroke: none)
    for i in range(16) {
      let y = 872 + i * 10
      draw.line(P(80, y), P(450, y), stroke: (paint: rgb("#d69a90"), thickness: 1.4pt))
    }
    // 肌层上缘（波浪状）
    curve(((80, 868), (130, 858), (190, 866), (250, 856), (310, 868), (370, 858), (450, 870)),
          stroke: (paint: rgb("#b06a60"), thickness: 2pt))
    // 表皮/鳞片层（三层蓝灰弧形鳞片交错覆盖）
    for row in range(3) {
      let yBase = 762 + row * 36
      for k in range(5) {
        let x0 = 78 + k * 72 - row * 26
        blob(((x0, yBase + 20), (x0 + 10, yBase - 12), (x0 + 40, yBase - 28), (x0 + 74, yBase - 16),
              (x0 + 86, yBase + 12), (x0 + 60, yBase + 30), (x0 + 24, yBase + 30)),
             fill: rgb("#7d8fa2"), stroke: rgb("#4c5a6c"), sw: 1.4pt)
        curve(((x0 + 18, yBase - 10), (x0 + 40, yBase - 18), (x0 + 62, yBase - 8)),
              stroke: (paint: rgb("#5f7084"), thickness: 1.2pt))
      }
    }
    // 鳞片之间浅蓝真皮层
    blob(((82, 846), (150, 832), (220, 840), (290, 828), (360, 838), (446, 830), (446, 860),
          (360, 852), (290, 860), (220, 852), (150, 864), (84, 858)), fill: rgb("#bcd0dc"), stroke: rgb("#6f8ea4"), sw: 1.2pt)
    // 真皮内蓝色弯曲带
    curve(((90, 842), (150, 830), (220, 836), (290, 826), (360, 834), (440, 828)),
          stroke: (paint: rgb("#6d8ec0"), thickness: 4pt))
    // 侵入的菌丝（3 条白灰色管，穿过鳞片到达肌层）
    let invade(x0, y0, x1, y1, x2, y2) = {
      curve(((x0, y0), (x0 + 6, (y0 + y1) / 2), (x1, y1), (x2, y2)),
            stroke: (paint: rgb("#5a5a56"), thickness: 9pt))
      curve(((x0, y0), (x0 + 6, (y0 + y1) / 2), (x1, y1), (x2, y2)),
            stroke: (paint: rgb("#e4e4dc"), thickness: 6pt))
      // 末端膨大/附着器
      ell(x2, y2 + 4, 9, 12, fill: rgb("#e4e4dc"), stroke: rgb("#5a5a56"), sw: 1.6pt)
      curve(((x2 - 4, y2 + 14), (x2 - 8, y2 + 30), (x2 - 14, y2 + 44)), stroke: (paint: rgb("#5a5a56"), thickness: 2pt))
      curve(((x2 + 4, y2 + 14), (x2 + 8, y2 + 30), (x2 + 14, y2 + 46)), stroke: (paint: rgb("#5a5a56"), thickness: 2pt))
    }
    invade(108, 818, 100, 850, 96, 874)
    invade(214, 824, 222, 850, 228, 872)
    invade(394, 816, 404, 844, 412, 870)
    // 两条游离的菌丝细丝
    curve(((120, 905), (108, 935), (95, 960)), stroke: (paint: rgb("#4a4a46"), thickness: 1.8pt))
    curve(((320, 910), (305, 940), (290, 965)), stroke: (paint: rgb("#4a4a46"), thickness: 1.8pt))
    // 绿色卵圆形结构（游动孢子囊）带尾
    ell(255, 888, 22, 19, fill: rgb("#8d9a62"), stroke: rgb("#5a6438"), sw: 1.4pt)
    ell(252, 884, 10, 8, fill: rgb("#a6b078"), stroke: none)
    curve(((258, 902), (270, 926), (258, 950), (276, 976)), stroke: (paint: rgb("#77824e"), thickness: 5pt))
    ell(185, 966, 24, 27, fill: rgb("#8d9a62"), stroke: rgb("#5a6438"), sw: 1.4pt)
    ell(180, 960, 11, 12, fill: rgb("#a6b078"), stroke: none)
    curve(((182, 990), (170, 1014), (184, 1034), (172, 1052)), stroke: (paint: rgb("#77824e"), thickness: 6pt))
  }, mode: "inside")
  // 红色边环（圆盘边界）
  circ(265, 845, 190, fill: none, stroke: rgb("#e0605a"), sw: 2.4pt)

  // ------------------------------------------------------------------
  // 红色引线（鱼体病灶 → 面板 2）
  // ------------------------------------------------------------------
  draw.line(P(590, 505), P(370, 686), stroke: (paint: rgb("#d8483c"), thickness: 1.8pt))

  // ------------------------------------------------------------------
  // 青色周期弯箭头
  // ------------------------------------------------------------------
  // 3 → 4–5（顶部，向右）
  cycArrow(((558, 110), (626, 86), (706, 82), (762, 102)))
  // 4–5 释放 → 1（右侧，向下）
  cycArrow(((1182, 420), (1196, 492), (1182, 560), (1150, 610)))
  // 1 → 2（底部，向左）
  cycArrow(((752, 962), (700, 990), (628, 996), (552, 980)))
  // 2 → 3（左侧，向上）
  cycArrow(((106, 600), (104, 526), (126, 464), (154, 432)))

  // ------------------------------------------------------------------
  // 面板编号
  // ------------------------------------------------------------------
  T(140, 42, [3], size: 15pt, bold: true)
  T(836, 44, [4–5], size: 15pt, bold: true)
  T(860, 646, [1], size: 15pt, bold: true)
  T(80, 674, [2], size: 15pt, bold: true)
})
