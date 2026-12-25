// =====================================================================
// 图 5.12  棘头动物（Acanthocephala）生活史环形示意图
// 原图 1250 x 861 px；坐标沿用原图像素（左上原点，y 向下）。
// 外环（浅青）自由生活阶段；中环（灰白）终宿主；内圆（米色）体内阶段。
// 阶段：卵（含棘头蚴 acanthor）→ 端足类（中间宿主）内棘头蚴 →
// 棘头体（acanthella）→ 囊棘蚴（cystacanth）→ 终宿主（鲸、海豹、鸭、鱼）
// 肠内成虫（雌、雄）。所有图形均为手写 CeTZ 矢量。
// =====================================================================
#set page(width: 16cm, height: 11.0208cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 861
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
// Catmull-Rom 平滑采样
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
// 黑色粗弯箭头（贝塞尔）
#let arrow(pts, sw: 3.2pt, col: rgb("#1a1a1a")) = {
  let s = smooth(pts, closed: false, n: 12)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: sw),
    mark: (end: "stealth", fill: col, scale: 1.5))
}
// 粉红色蠕虫（带蓝灰色斑点）
#let worm(pts, body: rgb("#e2a1a8"), core: rgb("#c77982"), sw: 1.6pt) = blob(pts, fill: body, stroke: core, sw: sw, n: 12)

#context canvas({
  draw.rect((0pt, 0pt), (W * u, -H * u), fill: white, stroke: none)

  // ------------------------------------------------------------------
  // 同心圆环：外环青绿（自由生活）、中环灰白、内圆米色（体内）
  // ------------------------------------------------------------------
  let cx = 445
  let cy = 433
  circ(cx, cy, 420, fill: rgb("#b9dcd8"), stroke: none)
  circ(cx, cy, 368, fill: rgb("#ececeb"), stroke: rgb("#1c1c1c"), sw: 3pt)
  circ(cx, cy, 270, fill: rgb("#efdcc0"), stroke: rgb("#1c1c1c"), sw: 3pt)
  // 水平分界线：上方终宿主区 / 下方中间宿主区
  draw.line(P(cx - 366, cy - 2), P(cx + 366, cy - 2), stroke: (paint: rgb("#1c1c1c"), thickness: 3pt))
  // 沿灰环底部弯曲的 "Intermediate host"
  T(cx - 5, cy + 300, [中间宿主], size: 9.6pt, bold: true)

  // ------------------------------------------------------------------
  // 宿主剪影：鲸（左）、海豹（上）、鸭（左上）、鱼（上）
  // ------------------------------------------------------------------
  // 鲸：左侧纵向大型剪影，头朝下、尾朝上，褐色背部 + 白色腹面
  blob(((88, 25), (118, 48), (140, 56), (160, 66), (186, 94), (202, 130), (216, 168),
        (226, 212), (236, 254), (238, 298), (232, 342), (205, 378), (166, 400), (124, 398),
        (96, 378), (84, 344), (82, 300), (84, 250), (90, 200), (88, 150), (78, 96),
        (68, 51)), fill: rgb("#a9794d"), stroke: rgb("#6b4a2c"), sw: 1.4pt)
  // 腹面浅色（内缘）
  blob(((236, 300), (230, 344), (204, 378), (166, 398), (130, 392), (128, 368), (166, 358),
        (202, 334), (226, 300)), fill: rgb("#e8d9c4"), stroke: none)
  // 胸鳍
  blob(((178, 308), (206, 334), (218, 352), (196, 358), (168, 332)), fill: rgb("#936638"), stroke: rgb("#6b4a2c"), sw: 1pt)
  // 尾叶
  blob(((88, 25), (68, 2), (46, 7), (64, 33), (72, 56), (90, 38)), fill: rgb("#a9794d"), stroke: rgb("#6b4a2c"), sw: 1pt)
  blob(((112, 33), (136, 10), (150, 17), (134, 51), (120, 77), (104, 51)), fill: rgb("#a9794d"), stroke: rgb("#6b4a2c"), sw: 1pt)
  // 眼与口线
  circ(150, 378, 3.2, fill: rgb("#2a2420"))
  curve(((110, 388), (134, 398), (166, 390)), stroke: (paint: rgb("#5a3f26"), thickness: 1.2pt))

  // 海豹：俯卧于上环顶部，头左尾右
  blob(((392, 46), (420, 30), (472, 28), (530, 34), (588, 42), (640, 44), (662, 46),
        (668, 56), (650, 60), (644, 70), (624, 70), (604, 64), (560, 68), (500, 70),
        (446, 68), (410, 62), (392, 56)), fill: rgb("#a9794d"), stroke: rgb("#6b4a2c"), sw: 1.3pt)
  // 头部浅色 + 眼
  ell(404, 50, 12, 10, fill: rgb("#c79a6c"), stroke: none)
  circ(398, 48, 2.6, fill: rgb("#2a2420"))
  // 前鳍
  blob(((450, 62), (462, 82), (482, 86), (472, 68)), fill: rgb("#936638"), stroke: rgb("#6b4a2c"), sw: 1pt)
  // 尾鳍
  blob(((650, 46), (676, 34), (684, 42), (664, 56), (678, 66), (660, 66)), fill: rgb("#936638"), stroke: rgb("#6b4a2c"), sw: 1pt)

  // 鸭：左上，游泳姿态，头朝右
  blob(((252, 104), (270, 82), (308, 76), (340, 84), (362, 96), (364, 114), (344, 128),
        (308, 134), (272, 128)), fill: rgb("#9a7652"), stroke: rgb("#5f452c"), sw: 1.2pt)
  // 颈与头
  curve(((334, 94), (352, 84), (366, 70), (378, 60)), stroke: (paint: rgb("#9a7652"), thickness: 11pt))
  circ(382, 58, 12, fill: rgb("#8a6846"), stroke: rgb("#5f452c"), sw: 1pt)
  // 喙（橙色）
  blob(((392, 56), (412, 58), (410, 64), (392, 64)), fill: rgb("#d99a4a"), stroke: rgb("#8a5a24"), sw: 0.8pt)
  circ(386, 55, 2.2, fill: rgb("#221c16"))
  // 翅
  blob(((278, 100), (310, 92), (340, 100), (316, 112), (286, 112)), fill: rgb("#b08a62"), stroke: rgb("#6b4a2c"), sw: 0.9pt)

  // 鱼：上环右侧，头左尾右
  blob(((486, 134), (510, 118), (552, 112), (596, 118), (632, 128), (632, 136), (600, 146),
        (552, 152), (510, 148)), fill: rgb("#9f8f76"), stroke: rgb("#5c4c36"), sw: 1.2pt)
  blob(((630, 128), (654, 112), (652, 132), (656, 148), (630, 138)), fill: rgb("#9f8f76"), stroke: rgb("#5c4c36"), sw: 1pt)
  circ(502, 131, 3, fill: rgb("#221c16"))
  // 背鳍与腹鳍
  blob(((548, 114), (566, 100), (588, 114)), fill: rgb("#8a7a62"), stroke: rgb("#5c4c36"), sw: 0.9pt)
  blob(((548, 150), (562, 164), (580, 150)), fill: rgb("#8a7a62"), stroke: rgb("#5c4c36"), sw: 0.9pt)

  // ------------------------------------------------------------------
  // 卵（含棘头蚴）：右上三枚，粉红色多层卵膜
  // ------------------------------------------------------------------
  let egg(ex, ey, rx, ry, ang) = {
    ell(ex, ey, rx, ry, fill: rgb("#f4b8c2"), stroke: rgb("#c46a7a"), sw: 1.5pt, ang: ang)
    ell(ex, ey, rx - 6, ry - 7, fill: rgb("#f8d2d8"), stroke: rgb("#d58b99"), sw: 1pt, ang: ang)
    ell(ex, ey, rx - 13, ry - 14, fill: rgb("#eda0ad"), stroke: rgb("#b95c6c"), sw: 1pt, ang: ang)
    // 棘头蚴（内部深色小体 + 小钩）
    ell(ex, ey, rx - 20, ry - 21, fill: rgb("#c96476"), stroke: none, ang: ang)
    for k in range(4) {
      draw.line(P(ex - 8 + k * 5, ey - 4), P(ex - 10 + k * 5, ey - 12),
        stroke: (paint: rgb("#7c2f3e"), thickness: 1.2pt))
    }
    circ(ex - 2, ey + 4, 2.5, fill: rgb("#7c2f3e"))
  }
  egg(672, 186, 38, 50, 13deg)
  egg(730, 246, 38, 50, -8deg)
  egg(770, 332, 38, 52, 6deg)

  // ------------------------------------------------------------------
  // 成虫（内圆）：左雄、右雌，粉红虫体带蓝灰斑点
  // ------------------------------------------------------------------
  // 雄性成虫：较粗短，微弯
  let malePts = ((272, 290), (288, 262), (316, 246), (352, 240), (390, 250), (420, 268),
                 (436, 286), (430, 304), (408, 306), (376, 290), (342, 282), (310, 284), (286, 298))
  worm(malePts, body: rgb("#e7a6ad"), core: rgb("#c87880"))
  // 内部管道（浅粉白）
  curve(((292, 282), (328, 264), (368, 260), (406, 274), (428, 292)), stroke: (paint: rgb("#f5d6d8"), thickness: 5pt))
  // 蓝灰斑点
  for p in ((308, 274), (336, 260), (366, 258), (396, 268), (420, 286)) {
    circ(p.at(0), p.at(1), 4.2, fill: rgb("#6e8196"))
  }
  // 雌性成虫：较长，后端膨大
  let femPts = ((382, 306), (406, 286), (442, 280), (478, 290), (508, 308), (534, 334),
                (558, 352), (564, 370), (544, 380), (516, 372), (488, 350), (458, 328),
                (424, 316), (396, 316))
  worm(femPts, body: rgb("#e7a6ad"), core: rgb("#c87880"))
  curve(((408, 302), (446, 296), (482, 310), (514, 336), (542, 360)), stroke: (paint: rgb("#f5d6d8"), thickness: 5pt))
  for p in ((430, 294), (462, 296), (492, 308), (520, 330), (546, 352)) {
    circ(p.at(0), p.at(1), 4.2, fill: rgb("#6e8196"))
  }
  // 性符号（玫瑰红）
  T(262, 226, [♂], size: 13pt, fill: rgb("#c05a78"), anchor: "center")
  T(590, 300, [♀], size: 13pt, fill: rgb("#c05a78"), anchor: "center")

  // ------------------------------------------------------------------
  // 囊棘蚴（cystacanth）：左下，粉红囊内卷曲的幼虫
  // ------------------------------------------------------------------
  let cys = ((252, 508), (268, 480), (302, 464), (334, 476), (352, 508), (350, 544),
             (328, 572), (294, 578), (264, 562), (248, 538))
  blob(cys, fill: rgb("#f0b6bf"), stroke: rgb("#b65f6e"), sw: 2pt)
  blob(((264, 518), (280, 498), (310, 494), (328, 512), (324, 540), (302, 554), (276, 548)),
       fill: rgb("#d88490"), stroke: rgb("#a34e5c"), sw: 1.2pt)
  // 内卷幼虫（深粉）
  curve(((278, 538), (288, 516), (312, 510), (322, 528), (310, 542), (294, 532), (304, 520)),
        stroke: (paint: rgb("#a34e5c"), thickness: 3.2pt))
  // 前端小钩
  for k in range(4) {
    draw.line(P(258 + k * 7, 490), P(252 + k * 7, 476), stroke: (paint: rgb("#8a3d4b"), thickness: 1.6pt))
  }
  // 后端连接小突起
  circ(302, 582, 7, fill: rgb("#e7a6ad"), stroke: rgb("#b65f6e"), sw: 1pt)

  // ------------------------------------------------------------------
  // 棘头体（acanthella）：右下，长形分节粉红幼虫，前端带棘刺
  // ------------------------------------------------------------------
  let aca = ((482, 450), (504, 434), (544, 428), (580, 438), (600, 460), (604, 494),
             (592, 526), (572, 552), (544, 562), (508, 554), (486, 532), (476, 502), (476, 470))
  blob(aca, fill: rgb("#eeb3bc"), stroke: rgb("#b65f6e"), sw: 2pt)
  // 体节横纹
  for i in range(7) {
    let y = 456 + i * 14
    curve(((486 + i * 1.5, y), (524, y + 6), (562, y + 5), (594 - i * 1.5, y - 2)),
          stroke: (paint: rgb("#d58b97"), thickness: 1.2pt))
  }
  // 前端棘刺列
  for k in range(7) {
    let a = k * 0.36 - 2.25
    let x0 = 548 + 30 * calc.cos(a)
    let y0 = 440 + 18 * calc.sin(a)
    draw.line(P(x0, y0), P(548 + 44 * calc.cos(a), 440 + 30 * calc.sin(a)),
      stroke: (paint: rgb("#8a3d4b"), thickness: 1.8pt))
  }
  // 内部生殖原基（深粉）
  ell(544, 498, 15, 25, fill: rgb("#d5808d"), stroke: rgb("#a34e5c"), sw: 1pt, ang: 8deg)

  // ------------------------------------------------------------------
  // 端足类（中间宿主）：底部，褐色钩虾状，C 形卷曲
  // ------------------------------------------------------------------
  // 身体（分节 C 形）
  let ampPts = ((402, 792), (422, 778), (456, 773), (492, 782), (518, 804), (521, 829),
                (505, 843), (485, 830), (474, 808), (450, 798), (426, 803), (410, 818))
  blob(ampPts, fill: rgb("#b08a60"), stroke: rgb("#5f452c"), sw: 1.6pt)
  // 分节线
  for i in range(6) {
    let t = i / 5
    let x = 418 + t * 92
    let y = 792 + 20 * calc.sin(t * calc.pi)
    draw.line(P(x, y - 12), P(x + 6, y + 14), stroke: (paint: rgb("#6b4a2c"), thickness: 1.2pt))
  }
  // 头（右下）与眼、触角
  circ(508, 822, 14, fill: rgb("#c29a6e"), stroke: rgb("#5f452c"), sw: 1.2pt)
  circ(512, 822, 3, fill: rgb("#221c16"))
  curve(((522, 824), (548, 830), (566, 846)), stroke: (paint: rgb("#5f452c"), thickness: 1.4pt))
  curve(((518, 833), (540, 844), (548, 858)), stroke: (paint: rgb("#5f452c"), thickness: 1.2pt))
  // 胸足（下方数条）
  for k in range(5) {
    draw.line(P(420 + k * 18, 812 + (k - 12) * 0.8), P(412 + k * 18, 826 + k * 2),
      stroke: (paint: rgb("#6b4a2c"), thickness: 1.6pt))
  }
  // 尾肢（左上）
  draw.line(P(400, 798), P(378, 784), stroke: (paint: rgb("#5f452c"), thickness: 2pt))
  draw.line(P(402, 806), P(380, 804), stroke: (paint: rgb("#5f452c"), thickness: 2pt))

  // ------------------------------------------------------------------
  // 黑色弯箭头：卵 → 端足类 → 囊棘蚴 → 终宿主
  // ------------------------------------------------------------------
  // 卵 → 下方（沿右环）
  arrow(((852, 384), (862, 470), (846, 570), (800, 640), (766, 662)), sw: 4pt)
  // 棘头体 → 囊棘蚴（向左）
  arrow(((500, 632), (450, 650), (398, 652), (350, 634)), sw: 4pt)
  // 囊棘蚴 → 终宿主（左侧向上）
  arrow(((246, 430), (234, 398), (236, 362), (250, 340)), sw: 4pt)

  // ------------------------------------------------------------------
  // 标注文字
  // ------------------------------------------------------------------
  T(424, 140, [终宿主], size: 9.4pt, bold: true)
  T(302, 606, [囊棘蚴], size: 7.2pt)
  T(542, 608, [棘头体], size: 7.2pt)
  T(560, 208, [成虫], size: 8pt, bold: true)
  T(850, 178, [含棘头蚴的], size: 8pt, bold: true, anchor: "west")
  T(850, 204, [卵], size: 8pt, bold: true, anchor: "west")
  // 图例（右下）
  draw.rect(P(798, 782), P(874, 816), fill: rgb("#efdcc0"), stroke: rgb("#c9b48f"))
  T(886, 799, [体内阶段], size: 8.4pt, bold: true, anchor: "west")
  draw.rect(P(798, 834), P(874, 868), fill: rgb("#a9d6d2"), stroke: rgb("#7fb3ae"))
  T(884, 851, [体外自由生活阶段], size: 7.2pt, bold: true, anchor: "west")
})
