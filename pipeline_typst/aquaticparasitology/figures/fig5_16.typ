// =====================================================================
// 图 5.16  异尖线虫类（Anisakis）生活史环形分区示意图
// 原图 1250 x 842 px；坐标沿用原图像素（左上原点，y 向下）。
// 三个扇形宿主区：Final host（海豚，上）、Paratenic host（鱼、乌贼，左下）、
// First intermediate host（磷虾，右下）；外环浅青为自由生活区。
// 阶段：卵（L1/L2 发育）→ 自由游动 L2 → 磷虾体内 L3 → 鱼/乌贼体内 L3
// （运输宿主）→ 终宿主肠内 L4 → 前成虫 → 成虫；人（偶然宿主）。
// =====================================================================
#set page(width: 16cm, height: 10.7776cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 842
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
#let arrow(pts, sw: 2.4pt, col: rgb("#1a1a1a")) = {
  let s = smooth(pts, closed: false, n: 12)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: sw),
    mark: (end: "stealth", fill: col, scale: 1.15))
}
#let dottedArrow(pts, sw: 2.0pt, col: rgb("#1a1a1a")) = {
  let s = smooth(pts, closed: false, n: 24)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: sw, dash: (array: (2.2pt, 2.4pt))),
    mark: (end: "stealth", fill: col, scale: 1.15))
}
// 红色螺旋状 L3 幼虫（尾端向左下游离）
#let larvaL3(cx, cy, sc: 1.0, sw: 5.2pt, taildx: -60, taildy: 26) = {
  let col = rgb("#bd4a5c")
  curve(((cx + 40 * sc, cy - 8 * sc), (cx + 50 * sc, cy + 16 * sc), (cx + 34 * sc, cy + 40 * sc),
         (cx + 6 * sc, cy + 44 * sc), (cx - 16 * sc, cy + 30 * sc), (cx - 18 * sc, cy + 10 * sc),
         (cx - 2 * sc, cy - 2 * sc), (cx + 18 * sc, cy + 2 * sc), (cx + 24 * sc, cy + 18 * sc),
         (cx + 10 * sc, cy + 28 * sc), (cx, cy + 20 * sc)),
        stroke: (paint: col, thickness: sw))
  // 游离尾端（向左下）
  curve(((cx - 22 * sc, cy - 4 * sc), (cx + taildx * 0.45 * sc, cy - 18 * sc),
         (cx + taildx * 0.85 * sc, cy - 10 * sc), (cx + taildx * sc, cy + taildy * sc)),
        stroke: (paint: col, thickness: sw * 0.7))
}
// 自由 L2 小卷曲
#let coiledL2(x, y, r, col: rgb("#c05060")) = {
  curve(((x + r * 0.7, y - r * 0.5), (x + r, y + r * 0.3), (x + r * 0.4, y + r * 0.9),
         (x - r * 0.5, y + r * 0.7), (x - r * 0.8, y), (x - r * 0.3, y - r * 0.6),
         (x + r * 0.3, y - r * 0.3), (x + r * 0.4, y + r * 0.4), (x - r * 0.1, y + r * 0.5)),
        stroke: (paint: col, thickness: 3.4pt))
}
// 磷虾：浅粉色小型甲壳类，头朝右上、尾朝左下
#let krill(cx, cy, s: 1.0, ang: 0deg) = {
  let rot(p) = {
    let a = ang * calc.pi / 180
    (cx + (p.at(0) * calc.cos(a) - p.at(1) * calc.sin(a)) * s,
     cy + (p.at(0) * calc.sin(a) + p.at(1) * calc.cos(a)) * s)
  }
  let pts = ((0, 0), (-4, 0), (4, 0))
  // 身体（略弯的纺锤形）
  blob((rot((-40, 2)), rot((-30, -8)), rot((0, -10)), rot((30, -8)), rot((48, -2)),
        rot((46, 6)), rot((28, 10)), rot((0, 11)), rot((-28, 10)), rot((-40, 8))),
       fill: rgb("#f0c4b4"), stroke: rgb("#c98372"), sw: 1.1pt)
  // 头胸甲前端尖突与眼
  blob((rot((44, -6)), rot((62, -10)), rot((58, 0)), rot((46, 4))), fill: rgb("#f0c4b4"), stroke: rgb("#c98372"), sw: 1pt)
  circ(rot((50, -2)).at(0), rot((50, -2)).at(1), 2.2 * s, fill: rgb("#2a2420"))
  // 分节线
  for k in range(5) {
    let x = -26 + k * 12
    draw.line(P(rot((x, -8)).at(0), rot((x, -8)).at(1)), P(rot((x + 2, 8)).at(0), rot((x + 2, 8)).at(1)),
      stroke: (paint: rgb("#d39a8a"), thickness: 0.9pt))
  }
  // 尾扇
  draw.line(P(rot((-40, 2)).at(0), rot((-40, 2)).at(1)), P(rot((-58, -8)).at(0), rot((-58, -8)).at(1)),
    stroke: (paint: rgb("#c98372"), thickness: 2.4pt), line-cap: "round")
  draw.line(P(rot((-40, 5)).at(0), rot((-40, 5)).at(1)), P(rot((-60, 6)).at(0), rot((-60, 6)).at(1)),
    stroke: (paint: rgb("#c98372"), thickness: 2.4pt), line-cap: "round")
  // 触角（两对，向右上延伸）
  draw.line(P(rot((54, -8)).at(0), rot((54, -8)).at(1)), P(rot((86, -24)).at(0), rot((86, -24)).at(1)),
    stroke: (paint: rgb("#c98372"), thickness: 1pt))
  draw.line(P(rot((56, -4)).at(0), rot((56, -4)).at(1)), P(rot((92, -12)).at(0), rot((92, -12)).at(1)),
    stroke: (paint: rgb("#c98372"), thickness: 1pt))
  // 胸足（腹侧数条）
  for k in range(5) {
    let x = -18 + k * 11
    draw.line(P(rot((x, 9)).at(0), rot((x, 9)).at(1)), P(rot((x - 6, 22)).at(0), rot((x - 6, 22)).at(1)),
      stroke: (paint: rgb("#c98372"), thickness: 1.2pt))
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (W * u, -H * u), fill: white, stroke: none)

  // ------------------------------------------------------------------
  // 三层同心圆（圆心 465,425）
  // ------------------------------------------------------------------
  circ(462, 428, 410, fill: rgb("#b9dcd8"), stroke: none)
  circ(470, 424, 358, fill: rgb("#ececeb"), stroke: rgb("#1c1c1c"), sw: 3pt)
  circ(470, 428, 250, fill: rgb("#efdcc0"), stroke: rgb("#1c1c1c"), sw: 3pt)
  // 扇形分界线
  draw.line(P(465, 425), P(200, 215), stroke: (paint: rgb("#1c1c1c"), thickness: 3pt))
  draw.line(P(465, 425), P(740, 230), stroke: (paint: rgb("#1c1c1c"), thickness: 3pt))
  draw.line(P(465, 425), P(455, 840), stroke: (paint: rgb("#1c1c1c"), thickness: 3pt))

  // ------------------------------------------------------------------
  // 终宿主：两只跃起的海豚（顶部）
  // ------------------------------------------------------------------
  // 左海豚（大）：吻朝左下，尾朝右，背部拱起
  blob(((196, 148), (212, 120), (244, 92), (292, 68), (346, 50), (400, 44), (452, 48),
        (496, 62), (530, 82), (540, 96), (516, 98), (488, 90), (452, 86), (410, 84),
        (372, 88), (338, 100), (312, 118), (286, 140), (258, 158), (226, 164), (202, 160)),
       fill: rgb("#a9794d"), stroke: rgb("#6b4a2c"), sw: 1.6pt)
  // 腹面白色
  blob(((286, 140), (312, 118), (338, 100), (372, 88), (410, 84), (452, 86), (488, 90),
        (452, 94), (410, 92), (378, 96), (348, 108), (322, 128), (300, 150), (270, 162), (252, 160)),
       fill: rgb("#efe4d2"), stroke: none)
  // 背鳍
  blob(((372, 48), (398, 22), (420, 24), (414, 48), (398, 56)), fill: rgb("#8a5f38"), stroke: rgb("#6b4a2c"), sw: 1pt)
  // 胸鳍
  blob(((330, 118), (356, 134), (386, 142), (360, 148), (330, 134)), fill: rgb("#8a5f38"), stroke: rgb("#6b4a2c"), sw: 1pt)
  // 尾鳍
  blob(((528, 82), (556, 66), (572, 74), (548, 88), (564, 104), (540, 98)), fill: rgb("#8a5f38"), stroke: rgb("#6b4a2c"), sw: 1pt)
  // 眼与嘴
  circ(228, 146, 3.2, fill: rgb("#f0e8d8"))
  circ(228, 146, 1.9, fill: rgb("#221c16"))
  curve(((196, 158), (212, 158), (228, 154)), stroke: (paint: rgb("#5a3f26"), thickness: 1.3pt))

  // 右海豚（小）：吻朝左上，尾朝右下
  blob(((492, 78), (512, 66), (544, 62), (580, 68), (614, 84), (644, 106), (668, 132),
        (680, 152), (670, 164), (652, 156), (632, 136), (604, 116), (572, 100), (540, 92),
        (512, 90), (494, 86)), fill: rgb("#a9794d"), stroke: rgb("#6b4a2c"), sw: 1.5pt)
  blob(((512, 80), (544, 70), (578, 76), (610, 92), (638, 114), (656, 134), (638, 124),
        (606, 100), (574, 84), (542, 80), (514, 86)), fill: rgb("#efe4d2"), stroke: none)
  // 背鳍
  blob(((596, 76), (618, 58), (636, 62), (628, 82), (612, 86)), fill: rgb("#8a5f38"), stroke: rgb("#6b4a2c"), sw: 1pt)
  // 胸鳍
  blob(((556, 98), (580, 114), (606, 124), (580, 126), (554, 112)), fill: rgb("#8a5f38"), stroke: rgb("#6b4a2c"), sw: 1pt)
  // 尾鳍
  blob(((674, 148), (698, 142), (706, 156), (688, 158), (694, 176), (676, 166)), fill: rgb("#8a5f38"), stroke: rgb("#6b4a2c"), sw: 1pt)
  // 眼与嘴
  circ(508, 76, 3, fill: rgb("#f0e8d8"))
  circ(508, 76, 1.8, fill: rgb("#221c16"))
  curve(((492, 84), (506, 82), (520, 84)), stroke: (paint: rgb("#5a3f26"), thickness: 1.2pt))

  T(480, 140, [终宿主], size: 9.8pt, bold: true)

  // ------------------------------------------------------------------
  // 扇形内弧向文字
  // ------------------------------------------------------------------
  T(236, 620, [转续宿主], size: 9pt, bold: true, ang: -50deg)
  T(704, 622, [第一中间宿主], size: 8.8pt, bold: true, ang: 48deg)

  // ------------------------------------------------------------------
  // 卵（右上外环）：4 枚小卵 + 标签
  // ------------------------------------------------------------------
  T(636, 14, [卵], size: 8.6pt, bold: true)
  for p in ((594, 46), (624, 66), (666, 80), (690, 116)) {
    ell(p.at(0), p.at(1), 12, 14, fill: rgb("#f4b8c2"), stroke: rgb("#c46a7a"), sw: 1.5pt)
    ell(p.at(0), p.at(1), 6, 8, fill: rgb("#f8d6da"), stroke: none)
  }
  // 卵内 L1/L2 发育（右侧大卵群）
  let bigEgg(ex, ey, r) = {
    ell(ex, ey, r, r, fill: rgb("#f2b6c0"), stroke: rgb("#c46a7a"), sw: 2pt)
    ell(ex, ey, r - 6, r - 6, fill: rgb("#f8d8dc"), stroke: rgb("#dd9aa6"), sw: 1pt)
    // 内部卷曲的幼虫（红色）
    curve(((ex - r * 0.4, ey + r * 0.25), (ex - r * 0.36, ey - r * 0.28), (ex + r * 0.08, ey - r * 0.42),
           (ex + r * 0.4, ey - r * 0.1), (ex + r * 0.32, ey + r * 0.3), (ex - r * 0.02, ey + r * 0.34),
           (ex - r * 0.14, ey + r * 0.05), (ex + r * 0.1, ey - r * 0.06)),
          stroke: (paint: rgb("#c05060"), thickness: 2.8pt))
  }
  bigEgg(822, 218, 38)
  bigEgg(866, 196, 36)
  bigEgg(866, 272, 36)
  T(1012, 168, [卵内 L1], size: 7.6pt)
  T(1012, 196, [和 L2 幼虫], size: 7.6pt)
  T(1012, 224, [的发育], size: 7.6pt)

  // ------------------------------------------------------------------
  // 偶然宿主：人形剪影 + 向下灰箭头
  // ------------------------------------------------------------------
  T(64, 100, [偶然宿主], size: 8.4pt, bold: true)
  circ(44, 122, 10, fill: rgb("#b98a5c"), stroke: none)
  blob(((32, 134), (56, 134), (62, 158), (58, 186), (62, 220), (52, 254), (42, 252),
        (38, 218), (34, 190), (30, 220), (26, 252), (16, 250), (20, 214), (22, 182),
        (20, 156)), fill: rgb("#b98a5c"), stroke: rgb("#7a5a38"), sw: 1pt)
  draw.line(P(32, 142), P(14, 170), P(10, 198), stroke: (paint: rgb("#b98a5c"), thickness: 6pt), line-cap: "round")
  draw.line(P(56, 142), P(74, 170), P(78, 198), stroke: (paint: rgb("#b98a5c"), thickness: 6pt), line-cap: "round")
  // 灰色下弯箭头（人 → 鱼/乌贼方向）
  arrow(((36, 268), (22, 310), (12, 356), (8, 394)), sw: 3.6pt, col: rgb("#8a8a8a"))

  // ------------------------------------------------------------------
  // 运输宿主（左下）：鱼（上）、乌贼（下）
  // ------------------------------------------------------------------
  // 鱼：竖向，头朝下、尾朝上
  blob(((74, 258), (92, 250), (112, 258), (124, 282), (128, 310), (122, 338), (108, 360),
        (92, 374), (76, 362), (64, 336), (62, 306), (66, 278)), fill: rgb("#a9794d"), stroke: rgb("#6b4a2c"), sw: 1.6pt)
  blob(((82, 264), (102, 262), (116, 282), (120, 312), (114, 340), (100, 356), (88, 346),
        (78, 320), (76, 288)), fill: rgb("#c9a070"), stroke: none)
  // 尾鳍（上，分叉）
  draw.line(P(86, 256), P(66, 228), P(94, 240), close: true, fill: rgb("#8a5f38"), stroke: (paint: rgb("#6b4a2c"), thickness: 1pt))
  draw.line(P(98, 254), P(118, 226), P(118, 260), close: true, fill: rgb("#8a5f38"), stroke: (paint: rgb("#6b4a2c"), thickness: 1pt))
  // 侧鳍
  draw.line(P(64, 300), P(42, 290), P(60, 320), close: true, fill: rgb("#8a5f38"), stroke: (paint: rgb("#6b4a2c"), thickness: 1pt))
  draw.line(P(126, 306), P(146, 322), P(124, 328), close: true, fill: rgb("#8a5f38"), stroke: (paint: rgb("#6b4a2c"), thickness: 1pt))
  circ(92, 356, 3.2, fill: rgb("#f0e8d8"))
  circ(92, 356, 2, fill: rgb("#221c16"))
  curve(((84, 274), (98, 296), (102, 326), (96, 348)), stroke: (paint: rgb("#dfbe92"), thickness: 1.4pt))

  // 乌贼：竖向，外套膜朝上，腕足下垂
  blob(((70, 486), (86, 474), (104, 478), (116, 502), (120, 540), (116, 578), (106, 602),
        (88, 610), (74, 598), (64, 568), (60, 530), (62, 502)), fill: rgb("#b08a60"), stroke: rgb("#5f452c"), sw: 1.5pt)
  // 鳍（外套膜顶端两侧）
  blob(((70, 486), (54, 498), (48, 520), (62, 512)), fill: rgb("#9a7650"), stroke: rgb("#5f452c"), sw: 1pt)
  blob(((108, 480), (124, 494), (130, 518), (116, 508)), fill: rgb("#9a7650"), stroke: rgb("#5f452c"), sw: 1pt)
  // 头部与眼
  ell(92, 600, 18, 16, fill: rgb("#b08a60"), stroke: rgb("#5f452c"), sw: 1.2pt)
  circ(84, 600, 3.2, fill: rgb("#f0e8d8"))
  circ(84, 600, 2, fill: rgb("#221c16"))
  // 腕足（8 条波浪状下垂）
  for k in range(7) {
    let x0 = 76 + k * 5.5
    let dx = (k - 3) * 9
    curve(((x0, 612), (x0 + dx * 0.4, 632), (x0 + dx * 0.8, 650), (x0 + dx, 668 + 6 * calc.sin(k * 1.3))),
          stroke: (paint: rgb("#8a6846"), thickness: 2.6pt))
  }

  // ------------------------------------------------------------------
  // 第一中间宿主（右下）：磷虾 3 只 + L2 小卷曲
  // ------------------------------------------------------------------
  krill(722, 704, s: 1.0, ang: -28deg)
  krill(762, 650, s: 0.95, ang: -30deg)
  krill(800, 600, s: 0.9, ang: -32deg)
  // L2 自由小卷曲（右侧外环内）
  coiledL2(862, 444, 14)
  coiledL2(884, 466, 14)
  coiledL2(870, 490, 13)
  // 旁边的灰褐色小体（自由 L2 的伴生小点）
  ell(902, 444, 8, 11, fill: rgb("#b98a5c"), stroke: rgb("#7a5a38"), sw: 1pt, ang: 25deg)
  ell(898, 474, 8, 11, fill: rgb("#b98a5c"), stroke: rgb("#7a5a38"), sw: 1pt, ang: -20deg)
  T(835, 515, [L2], size: 7.6pt, bold: true)

  // ------------------------------------------------------------------
  // 内圆上部：L3 → L4 → Preadults → Adults
  // ------------------------------------------------------------------
  T(326, 242, [L3], size: 7.6pt, bold: true)
  T(420, 178, [L4], size: 7.6pt, bold: true)
  T(556, 196, [前成虫], size: 7.6pt, bold: true)
  T(494, 374, [成虫], size: 8pt, bold: true)
  // L3 → L4 弯箭头
  arrow(((336, 232), (358, 212), (380, 200), (402, 194)), sw: 2.2pt)
  // L4 → Preadults
  arrow(((444, 200), (460, 200), (476, 204), (492, 210)), sw: 2.2pt)
  // Preadults → Adults
  arrow(((598, 216), (630, 232), (654, 262), (654, 280)), sw: 2.2pt)
  // 成虫：左雄（细长弯曲，粉红）+ 右雌（粗大螺旋，深粉红）
  curve(((462, 326), (452, 310), (458, 292), (476, 286), (494, 294), (496, 312), (484, 326),
         (462, 332), (448, 322)),
        stroke: (paint: rgb("#c96a7c"), thickness: 6pt))
  curve(((462, 326), (452, 310), (458, 292), (476, 286), (494, 294), (496, 312), (484, 326),
         (462, 332), (448, 322)),
        stroke: (paint: rgb("#e8a6b0"), thickness: 2.8pt))
  // 雌虫：较粗的 S 形/螺旋，深粉红
  curve(((546, 284), (562, 266), (588, 264), (610, 280), (616, 306), (606, 334), (586, 350),
         (560, 350), (544, 336)),
        stroke: (paint: rgb("#a8425a"), thickness: 8pt))
  curve(((546, 284), (562, 266), (588, 264), (610, 280), (616, 306), (606, 334), (586, 350),
         (560, 350), (544, 336)),
        stroke: (paint: rgb("#d47c8c"), thickness: 4pt))
  // 性符号
  T(452, 286, [♂], size: 12pt, fill: rgb("#d05a78"))
  T(630, 298, [♀], size: 12pt, fill: rgb("#d05a78"))

  // ------------------------------------------------------------------
  // 运输宿主/第一中间宿主内 L3 与箭头
  // ------------------------------------------------------------------
  larvaL3(348, 462, sc: 1.05, sw: 5.4pt, taildx: -46, taildy: 26)
  T(322, 520, [L3], size: 7.6pt, bold: true)
  larvaL3(616, 524, sc: 1.0, sw: 5.2pt, taildx: -46, taildy: 26)
  T(618, 590, [L3], size: 7.6pt, bold: true)
  // 点线箭头（右 L3 → 左 L3）
  dottedArrow(((590, 566), (536, 566), (470, 548), (398, 514)), sw: 2.0pt)
  // 灰色渐细弧（中心 → 右下）
  curve(((468, 432), (512, 452), (560, 472), (604, 484)), stroke: (paint: rgb("#9a9a9a"), thickness: 4pt))
  // 实线弯箭头：中心 → L3（上方）
  arrow(((460, 422), (430, 368), (394, 310), (362, 270)), sw: 2.6pt)
  // 实线弯箭头：中心 → 左上（指向 L3 区域）
  arrow(((456, 418), (420, 402), (370, 390), (322, 388)), sw: 2.6pt)
  // 点线箭头：从运输宿主 L3 向上指回 L3
  dottedArrow(((326, 470), (304, 436), (296, 372), (300, 290)), sw: 2.0pt)

  // ------------------------------------------------------------------
  // 图例（右下）
  // ------------------------------------------------------------------
  draw.rect(P(810, 722), P(872, 762), fill: rgb("#efdcc0"), stroke: rgb("#c9b48f"))
  T(894, 742, [体内阶段], size: 8.2pt, bold: true, anchor: "west")
  draw.rect(P(810, 797), P(872, 837), fill: rgb("#a9d6d2"), stroke: rgb("#7fb3ae"))
  T(894, 817, [体外自由生活阶段], size: 8.2pt, bold: true, anchor: "west")
})
