// =====================================================================
// 图 5.14  旋毛虫（Trichinella）生活史环形示意图
// 原图 1250 x 839 px；坐标沿用原图像素（左上原点，y 向下）。
// 外环（浅青）自由生活阶段；中环（灰白）宿主；内圆（米色）体内阶段。
// 阶段：肠内成虫（雌、雄）→ L1 幼虫 → 骨骼肌细胞内的 L1（感染期）→
// 新宿主摄食后经 L2、L3、L4 发育为成虫。宿主：鳄、水獭、人。
// =====================================================================
#set page(width: 16cm, height: 10.7392cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 839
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
#let arrow(pts, sw: 3.6pt, col: rgb("#1a1a1a")) = {
  let s = smooth(pts, closed: false, n: 12)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: sw),
    mark: (end: "stealth", fill: col, scale: 1.5))
}
// 红色卷曲的 L1 幼虫（环状）
#let coiledL1(cx, cy, r, sw: 3.2pt, col: rgb("#c0485a")) = {
  curve(((cx + r * 0.55, cy - r * 0.75), (cx + r * 0.95, cy), (cx + r * 0.55, cy + r * 0.8),
         (cx - r * 0.25, cy + r * 0.85), (cx - r * 0.75, cy + r * 0.2), (cx - r * 0.45, cy - r * 0.35),
         (cx + r * 0.1, cy - r * 0.3), (cx + r * 0.2, cy + r * 0.2), (cx - r * 0.15, cy + r * 0.35)),
        stroke: (paint: col, thickness: sw))
}

#context canvas({
  draw.rect((0pt, 0pt), (W * u, -H * u), fill: white, stroke: none)

  // ------------------------------------------------------------------
  // 同心圆环：青绿外环、灰白中环、米色内圆
  // ------------------------------------------------------------------
  circ(452, 415, 410, fill: rgb("#b9dcd8"), stroke: none)
  circ(460, 418, 364, fill: rgb("#ececeb"), stroke: rgb("#1c1c1c"), sw: 3pt)
  circ(460, 436, 250, fill: rgb("#efdcc0"), stroke: rgb("#1c1c1c"), sw: 3pt)

  // ------------------------------------------------------------------
  // 宿主：鳄（上）、水獭（左）、人（右）
  // ------------------------------------------------------------------
  // 鳄鱼：头朝右、尾朝左，背部有锯齿状鳞甲
  blob(((292, 52), (330, 42), (384, 36), (440, 38), (492, 42), (540, 44), (574, 48),
        (606, 52), (610, 60), (590, 66), (560, 68), (540, 76), (530, 88), (470, 92),
        (410, 90), (360, 88), (326, 82), (300, 72), (290, 62)), fill: rgb("#a9794d"), stroke: rgb("#6b4a2c"), sw: 1.4pt)
  // 腹部浅色
  blob(((330, 70), (400, 76), (470, 78), (528, 76), (528, 86), (470, 88), (400, 86), (336, 80)),
        fill: rgb("#e2c9a8"), stroke: none)
  // 背脊锯齿
  for k in range(10) {
    let x = 328 + k * 22
    let y = 40 + 4 * calc.sin(k * 0.9)
    draw.line(P(x, y + 4), P(x + 7, y - 6), P(x + 14, y + 4), stroke: (paint: rgb("#6b4a2c"), thickness: 1.4pt))
  }
  // 尾（左侧上翘）
  blob(((300, 56), (274, 44), (250, 28), (238, 18), (250, 36), (262, 56), (292, 72)), fill: rgb("#a9794d"), stroke: rgb("#6b4a2c"), sw: 1.2pt)
  // 眼、鼻孔、齿
  circ(572, 54, 2.8, fill: rgb("#221c16"))
  circ(602, 54, 1.8, fill: rgb("#221c16"))
  for k in range(6) {
    draw.line(P(570 + k * 6, 64), P(572 + k * 6, 69), stroke: (paint: rgb("#f4ead8"), thickness: 1.4pt))
  }
  // 前后肢
  blob(((360, 82), (356, 100), (370, 102), (378, 86)), fill: rgb("#936638"), stroke: rgb("#6b4a2c"), sw: 1pt)
  blob(((500, 80), (496, 98), (510, 100), (520, 84)), fill: rgb("#936638"), stroke: rgb("#6b4a2c"), sw: 1pt)

  // 水獭：左侧，水平向右游动
  blob(((176, 112), (198, 96), (238, 92), (280, 96), (314, 104), (332, 114), (322, 126),
        (296, 130), (266, 136), (230, 136), (194, 128)), fill: rgb("#a9794d"), stroke: rgb("#6b4a2c"), sw: 1.3pt)
  // 头与吻
  blob(((310, 104), (332, 108), (344, 116), (334, 124), (314, 124)), fill: rgb("#b98a5c"), stroke: rgb("#6b4a2c"), sw: 1pt)
  circ(322, 110, 2.2, fill: rgb("#221c16"))
  circ(338, 114, 2, fill: rgb("#3a2a1c"))
  // 尾
  blob(((176, 112), (150, 108), (132, 112), (152, 122), (172, 126)), fill: rgb("#936638"), stroke: rgb("#6b4a2c"), sw: 1pt)
  // 浅色喉部
  blob(((250, 122), (296, 120), (320, 122), (300, 130), (262, 132)), fill: rgb("#e2c9a8"), stroke: none)

  // 人：右侧站立剪影
  circ(662, 62, 13, fill: rgb("#b98a5c"), stroke: none)
  blob(((648, 76), (676, 76), (684, 102), (680, 130), (684, 164), (674, 196), (662, 194),
        (658, 160), (654, 132), (650, 162), (644, 192), (632, 192), (636, 160), (640, 128),
        (640, 100)), fill: rgb("#b98a5c"), stroke: rgb("#7a5a38"), sw: 1pt)
  // 双臂
  draw.line(P(648, 84), P(628, 116), P(624, 146), stroke: (paint: rgb("#b98a5c"), thickness: 8pt), line-cap: "round")
  draw.line(P(676, 84), P(696, 118), P(698, 148), stroke: (paint: rgb("#b98a5c"), thickness: 8pt), line-cap: "round")

  // ------------------------------------------------------------------
  // 肠道（左侧）：粉色结肠袢 + 黏膜层剖面，内含新生幼虫
  // ------------------------------------------------------------------
  // 大肠外框（倒 U 形粗管）
  let gutCol = rgb("#d98d92")
  let gutLine = rgb("#9a4a56")
  curve(((134, 330), (126, 290), (130, 250), (150, 226), (182, 216), (214, 222), (236, 244), (244, 276), (246, 310)),
        stroke: (paint: gutLine, thickness: 30pt))
  curve(((134, 330), (126, 290), (130, 250), (150, 226), (182, 216), (214, 222), (236, 244), (244, 276), (246, 310)),
        stroke: (paint: gutCol, thickness: 25pt))
  // 结肠袋（横纹）
  for i in range(11) {
    let t = i / 10
    let ang = calc.pi * (1 - t)
    let gx = 186 + 56 * calc.cos(ang)
    let gy = 258 + 42 * calc.sin(ang) * -1 + 4
    if i > 0 and i < 10 {
      draw.line(P(gx - 10, gy - 2), P(gx + 10, gy + 2), stroke: (paint: rgb("#b26971"), thickness: 1.1pt))
    }
  }
  // 肠系膜/小血管
  curve(((150, 232), (160, 250), (154, 272)), stroke: (paint: rgb("#c96f78"), thickness: 2.2pt))
  // 肠黏膜表面剖视（底部一条带皱襞的管腔）
  blob(((128, 316), (160, 314), (198, 322), (232, 336), (252, 352), (246, 368), (214, 374),
        (176, 368), (142, 358), (126, 342)), fill: rgb("#e8b0b4"), stroke: rgb("#9a4a56"), sw: 1.6pt)
  // 黏膜皱襞
  for i in range(8) {
    let x = 140 + i * 14
    curve(((x, 330 + i), (x + 6, 344 + i * 0.5), (x - 2, 356 + i * 0.4)), stroke: (paint: rgb("#c97b84"), thickness: 1.2pt))
  }
  // 肠腔内粉红虫体（成体示意）
  curve(((160, 346), (176, 338), (196, 344), (214, 352), (232, 346)), stroke: (paint: rgb("#c05a6a"), thickness: 4pt))
  curve(((148, 354), (168, 360), (190, 354), (206, 362)), stroke: (paint: rgb("#d47684"), thickness: 3pt))

  // ------------------------------------------------------------------
  // 成虫（内圆上部）：雌虫、雄虫，粉红卷曲
  // ------------------------------------------------------------------
  // 雌虫：较大，S 形盘曲
  curve(((490, 292), (480, 270), (492, 246), (516, 238), (536, 250), (538, 274), (522, 292),
         (508, 306), (516, 326), (540, 332), (556, 318)),
        stroke: (paint: rgb("#a8485c"), thickness: 15pt))
  curve(((490, 292), (480, 270), (492, 246), (516, 238), (536, 250), (538, 274), (522, 292),
         (508, 306), (516, 326), (540, 332), (556, 318)),
        stroke: (paint: rgb("#e08a96"), thickness: 10pt))
  // 雌虫内部生殖管（深粉点线）
  curve(((494, 280), (498, 254), (520, 246), (530, 266), (514, 288), (510, 310), (532, 320)),
        stroke: (paint: rgb("#b0576a"), thickness: 2pt))
  // 雄虫：较小，位于下方
  curve(((486, 336), (476, 318), (486, 300), (508, 296), (524, 306), (526, 322), (512, 336), (492, 342)),
        stroke: (paint: rgb("#a8485c"), thickness: 12pt))
  curve(((486, 336), (476, 318), (486, 300), (508, 296), (524, 306), (526, 322), (512, 336), (492, 342)),
        stroke: (paint: rgb("#e08a96"), thickness: 7pt))
  // 性符号（玫红）
  T(576, 248, [♀], size: 13pt, fill: rgb("#c05a78"))
  T(574, 330, [♂], size: 13pt, fill: rgb("#c05a78"))
  T(512, 232, [成虫], size: 8pt, bold: true)
  T(448, 120, [宿主], size: 9pt, bold: true)
  T(242, 190, [肠], size: 8pt, bold: true)

  // ------------------------------------------------------------------
  // L2 → L3 → L4 发育阶段标注与黑色弯箭头
  // ------------------------------------------------------------------
  T(254, 358, [L2], size: 9pt, bold: true)
  T(318, 288, [L3], size: 9pt, bold: true)
  T(398, 242, [L4], size: 9pt, bold: true)
  // L2 → L3
  arrow(((262, 384), (264, 356), (286, 330), (312, 304)), sw: 4pt)
  // L3 → L4
  arrow(((330, 282), (346, 262), (362, 250), (384, 246)), sw: 4pt)
  // L4 → 成虫
  arrow(((410, 236), (426, 224), (444, 220), (464, 222)), sw: 4pt)

  // ------------------------------------------------------------------
  // 骨骼肌细胞（内圆底部）与胞内 L1 幼虫
  // ------------------------------------------------------------------
  T(562, 590, [肌细胞], size: 8pt, bold: true)
  // 5 个梭形肌细胞
  let cellPos = ((352, 632, 40, 20), (414, 622, 42, 21), (476, 634, 42, 20), (536, 622, 40, 19), (590, 636, 34, 17))
  for c in cellPos {
    let mx = c.at(0)
    let my = c.at(1)
    let rx = c.at(2)
    let ry = c.at(3)
    blob(((mx - rx, my), (mx - rx * 0.5, my - ry), (mx, my - ry * 1.05), (mx + rx * 0.5, my - ry),
          (mx + rx, my), (mx + rx * 0.5, my + ry), (mx, my + ry * 1.05), (mx - rx * 0.5, my + ry)),
         fill: rgb("#e9b7bb"), stroke: rgb("#b07078"), sw: 1.3pt)
    // 细胞核（深紫红）
    ell(mx, my, rx * 0.3, ry * 0.42, fill: rgb("#8f5a6c"), stroke: none)
  }
  // 胞内卷曲的 L1 幼虫（玫红环状）
  coiledL1(456, 546, 23, sw: 4pt, col: rgb("#c0485a"))
  coiledL1(414, 554, 19, sw: 3.6pt, col: rgb("#c0485a"))
  coiledL1(500, 562, 16, sw: 3.4pt, col: rgb("#c0485a"))
  T(486, 518, [L1], size: 9pt, bold: true)
  T(270, 600, [L1], size: 9pt, bold: true)

  // L1（肌内）→ 再感染新宿主：左下方黑色弯箭头向上
  arrow(((292, 528), (274, 496), (264, 456), (262, 428)), sw: 4pt)
  // 肌内 L1 旁的回旋箭头
  arrow(((642, 470), (656, 512), (632, 556), (602, 580)), sw: 4pt)

  // ------------------------------------------------------------------
  // 图例（右下）
  // ------------------------------------------------------------------
  draw.rect(P(800, 596), P(876, 630), fill: rgb("#efdcc0"), stroke: rgb("#c9b48f"))
  T(888, 613, [体内阶段], size: 7.4pt, anchor: "west")
  draw.rect(P(800, 668), P(876, 702), fill: rgb("#a9d6d2"), stroke: rgb("#7fb3ae"))
  T(888, 685, [体外自由生活阶段], size: 6.6pt, anchor: "west")
})
