// =====================================================================
// 图 5.15  鳗鲡寄生虫（Anguillicoloides）生活史环形分区示意图
// 原图 1250 x 840 px；坐标沿用原图像素（左上原点，y 向下）。
// 三个扇形宿主区：Final host（鳗鲡，上）、Paratenic host（鱼，左下）、
// First intermediate host（桡足类，右下）；外环浅青为自由生活区。
// 阶段：自由游动 L2 → 桡足类体内 L3 → 鱼类体内 L3（运输宿主）→
// 终宿主肠内 L4 → 前成虫（preadults）→ 成虫 → 含 L2 的胚胎卵。
// =====================================================================
#set page(width: 16cm, height: 10.752cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 840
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
// 黑色实线弯箭头
#let arrow(pts, sw: 2.4pt, col: rgb("#1a1a1a")) = {
  let s = smooth(pts, closed: false, n: 12)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: sw),
    mark: (end: "stealth", fill: col, scale: 1.15))
}
// 点线弯箭头
#let dottedArrow(pts, sw: 2.0pt, col: rgb("#1a1a1a")) = {
  let s = smooth(pts, closed: false, n: 24)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: sw, dash: (array: (2.2pt, 2.4pt))),
    mark: (end: "stealth", fill: col, scale: 1.15))
}
// 红色卷曲 L3 幼虫：盘曲虫体 + 游离尾端
#let larvaL3(cx, cy, sc: 1.0, sw: 5.2pt, taildx: -46, taildy: 26) = {
  let col = rgb("#c05060")
  // 盘曲主体（近似蜗牛卷）
  curve(((cx + 34 * sc, cy - 6 * sc), (cx + 38 * sc, cy + 16 * sc), (cx + 22 * sc, cy + 34 * sc),
         (cx - 2 * sc, cy + 34 * sc), (cx - 18 * sc, cy + 20 * sc), (cx - 14 * sc, cy + 2 * sc),
         (cx + 2 * sc, cy - 6 * sc), (cx + 16 * sc, cy + 4 * sc), (cx + 12 * sc, cy + 18 * sc)),
        stroke: (paint: col, thickness: sw))
  // 游离尾端
  curve(((cx - 8 * sc, cy - 4 * sc), (cx + taildx * 0.45 * sc, cy - 12 * sc), (cx + taildx * 0.9 * sc, cy - 2 * sc),
         (cx + taildx * sc, cy + taildy * sc)), stroke: (paint: col, thickness: sw * 0.8))
  // 头部（稍圆）
  circ(cx + 10 * sc, cy + 6 * sc, 7 * sc, fill: col, stroke: none)
}
// 粉红卵（内含卷曲 L2）
#let egg(x, y, rx: 26, ry: 22, ang: 0deg) = {
  ell(x, y, rx, ry, fill: rgb("#f0b4be"), stroke: rgb("#b95c6c"), sw: 1.5pt, ang: ang)
  ell(x, y, rx - 5, ry - 5, fill: rgb("#f8d6da"), stroke: rgb("#d58b99"), sw: 1pt, ang: ang)
  if (rx, ry) == (26, 22) {
    // 内部卷曲的 L2
    curve(((x - 10, y + 2), (x - 6, y - 8), (x + 6, y - 8), (x + 10, y + 2), (x + 2, y + 8), (x - 4, y + 2),
           (x + 2, y - 2)), stroke: (paint: rgb("#c05060"), thickness: 3pt))
  }
}

// 自由生活的 L2 小卷曲幼虫
#let coiledL2(x, y, r, col: rgb("#c05060")) = {
  curve(((x + r * 0.7, y - r * 0.5), (x + r, y + r * 0.3), (x + r * 0.4, y + r * 0.9),
         (x - r * 0.5, y + r * 0.7), (x - r * 0.8, y), (x - r * 0.3, y - r * 0.6),
         (x + r * 0.3, y - r * 0.3), (x + r * 0.4, y + r * 0.4), (x - r * 0.1, y + r * 0.5)),
        stroke: (paint: col, thickness: 3.6pt))
}

#context canvas({
  draw.rect((0pt, 0pt), (W * u, -H * u), fill: white, stroke: none)

  // ------------------------------------------------------------------
  // 三层同心圆（圆心 460,422）
  // ------------------------------------------------------------------
  circ(456, 428, 410, fill: rgb("#b9dcd8"), stroke: none)
  circ(460, 420, 365, fill: rgb("#ececeb"), stroke: rgb("#1c1c1c"), sw: 3pt)
  circ(460, 428, 250, fill: rgb("#efdcc0"), stroke: rgb("#1c1c1c"), sw: 3pt)
  // 扇形分界线：左上（终宿主/运输宿主）、右上（终宿主/第一中间宿主）、正下
  draw.line(P(460, 420), P(150, 208), stroke: (paint: rgb("#1c1c1c"), thickness: 3pt))
  draw.line(P(460, 420), P(752, 220), stroke: (paint: rgb("#1c1c1c"), thickness: 3pt))
  draw.line(P(460, 420), P(445, 838), stroke: (paint: rgb("#1c1c1c"), thickness: 3pt))

  // ------------------------------------------------------------------
  // 终宿主：鳗鲡（顶部，头朝右）
  // ------------------------------------------------------------------
  let eel = ((214, 76), (250, 64), (300, 56), (352, 62), (398, 78), (446, 88), (496, 82),
             (546, 66), (590, 58), (612, 62), (622, 72), (612, 82), (580, 78), (546, 84),
             (500, 98), (452, 106), (400, 100), (350, 84), (300, 78), (254, 84), (222, 84))
  blob(eel, fill: rgb("#a9794d"), stroke: rgb("#6b4a2c"), sw: 1.6pt)
  // 腹部浅色
  blob(((250, 78), (300, 72), (352, 78), (400, 94), (452, 100), (500, 92), (546, 80), (580, 74),
        (576, 80), (546, 86), (500, 100), (452, 108), (400, 102), (350, 86), (300, 80), (254, 86)),
       fill: rgb("#e2c9a8"), stroke: none)
  // 背鳍（沿背部的小锯齿带）
  curve(((292, 56), (350, 54), (400, 70), (446, 80), (488, 74)), stroke: (paint: rgb("#8a5f38"), thickness: 3pt))
  // 胸鳍
  blob(((506, 96), (492, 112), (512, 112), (528, 98)), fill: rgb("#936638"), stroke: rgb("#6b4a2c"), sw: 1pt)
  // 眼与口裂
  circ(604, 68, 3.4, fill: rgb("#f0e8d8"))
  circ(604, 68, 2, fill: rgb("#221c16"))
  curve(((618, 78), (604, 80), (590, 86)), stroke: (paint: rgb("#5a3f26"), thickness: 1.4pt))
  // 体侧浅纹
  curve(((240, 74), (320, 64), (390, 82), (450, 92), (520, 82)), stroke: (paint: rgb("#c49a6a"), thickness: 1.4pt))
  T(452, 128, [终宿主], size: 9.5pt, bold: true)

  // ------------------------------------------------------------------
  // 扇形内的弧向文字
  // ------------------------------------------------------------------
  T(226, 616, [转续宿主], size: 9pt, bold: true, ang: -50deg)
  T(694, 616, [第一中间宿主], size: 9pt, bold: true, ang: 48deg)

  // ------------------------------------------------------------------
  // 自由游动的 L2（右上）+ 标签
  // ------------------------------------------------------------------
  coiledL2(790, 208, 15)
  coiledL2(792, 252, 15)
  coiledL2(832, 238, 14)
  coiledL2(790, 292, 15)
  T(900, 180, [自由游动], size: 7pt, bold: true)
  T(888, 206, [L2], size: 7.4pt, bold: true)

  // ------------------------------------------------------------------
  // 内圆上部：L2 → L4 → 前成虫 → 成虫
  // ------------------------------------------------------------------
  T(362, 180, [L4], size: 7.4pt, bold: true)
  T(505, 190, [前成虫], size: 7.4pt, bold: true)
  T(392, 286, [成虫], size: 7.6pt, bold: true)
  // 成虫（两条红色线虫）：左为雄（较细短），右为雌（较粗长）
  // 雄虫
  curve(((436, 276), (436, 254), (448, 238), (466, 238), (474, 254), (468, 270), (452, 278)),
        stroke: (paint: rgb("#c05060"), thickness: 6pt))
  curve(((436, 276), (436, 254), (448, 238), (466, 238), (474, 254), (468, 270), (452, 278)),
        stroke: (paint: rgb("#e18a94"), thickness: 2.8pt))
  // 雌虫
  curve(((492, 306), (488, 282), (500, 258), (520, 246), (542, 246), (562, 258), (560, 278),
         (542, 292), (522, 302), (528, 318), (548, 326), (568, 318)),
        stroke: (paint: rgb("#c05060"), thickness: 6.5pt))
  curve(((492, 306), (488, 282), (500, 258), (520, 246), (542, 246), (562, 258), (560, 278),
         (542, 292), (522, 302), (528, 318), (548, 326), (568, 318)),
        stroke: (paint: rgb("#e18a94"), thickness: 3pt))
  // 性符号
  T(580, 264, [♀], size: 12pt, fill: rgb("#c05a78"))
  T(424, 252, [♂], size: 12pt, fill: rgb("#c05a78"))
  // L4 / Preadults 阶段间小弯箭头
  arrow(((330, 216), (336, 202), (346, 194), (356, 190)), sw: 2.2pt)
  arrow(((598, 212), (604, 222), (600, 232), (588, 238)), sw: 2.2pt)

  // ------------------------------------------------------------------
  // 含 L2 的胚胎卵（中间竖列）+ 斜置标签
  // ------------------------------------------------------------------
  egg(456, 322, rx: 26, ry: 22, ang: 78deg)
  egg(452, 360, rx: 26, ry: 22, ang: 82deg)
  egg(456, 398, rx: 26, ry: 22, ang: 76deg)
  T(656, 340, [含 L2 的], size: 7pt, bold: true, ang: -46deg)
  T(640, 374, [胚胎卵], size: 7pt, bold: true, ang: -46deg)
  // 成虫 → 卵（向左下的小弯箭头）
  arrow(((530, 214), (546, 232), (548, 252), (540, 270)), sw: 2.2pt)

  // ------------------------------------------------------------------
  // 运输宿主（左下）：鱼 + L3
  // ------------------------------------------------------------------
  // 鱼：斜置，头朝左下、尾朝右上（分叉尾鳍）
  blob(((66, 478), (70, 456), (82, 442), (100, 436), (118, 444), (128, 466), (128, 492),
        (120, 514), (106, 530), (92, 536), (78, 526), (68, 504)), fill: rgb("#a9794d"), stroke: rgb("#6b4a2c"), sw: 1.5pt)
  // 背侧浅色
  blob(((76, 474), (82, 454), (98, 446), (114, 454), (120, 476), (118, 500), (106, 516),
        (92, 514), (80, 498)), fill: rgb("#c9a070"), stroke: none)
  // 分叉尾鳍（右上，两叶）
  draw.line(P(104, 440), P(116, 412), P(128, 422), P(122, 446), close: true, fill: rgb("#8a5f38"), stroke: (paint: rgb("#6b4a2c"), thickness: 1pt))
  draw.line(P(112, 450), P(138, 438), P(140, 458), P(122, 464), close: true, fill: rgb("#8a5f38"), stroke: (paint: rgb("#6b4a2c"), thickness: 1pt))
  // 背鳍与腹鳍
  draw.line(P(80, 450), P(66, 434), P(86, 438), close: true, fill: rgb("#8a5f38"), stroke: (paint: rgb("#6b4a2c"), thickness: 1pt))
  draw.line(P(110, 526), P(134, 536), P(112, 542), close: true, fill: rgb("#8a5f38"), stroke: (paint: rgb("#6b4a2c"), thickness: 1pt))
  // 眼与口
  circ(84, 512, 3.4, fill: rgb("#f0e8d8"))
  circ(84, 512, 2, fill: rgb("#221c16"))
  curve(((72, 522), (76, 532), (84, 536)), stroke: (paint: rgb("#5a3f26"), thickness: 1.2pt))
  // 体侧侧线
  curve(((86, 458), (104, 466), (114, 492), (106, 516)), stroke: (paint: rgb("#dfbe92"), thickness: 1.4pt))
  // 鱼体内 L3 幼虫（红色盘曲）
  larvaL3(322, 462, sc: 1.15, sw: 5.6pt, taildx: -42, taildy: 22)
  T(246, 497, [L3], size: 7.4pt, bold: true)

  // ------------------------------------------------------------------
  // 第一中间宿主（右下）：桡足类 + L3
  // ------------------------------------------------------------------
  // 桡足类：头朝左、尾朝右
  ell(778, 566, 30, 20, fill: rgb("#a9794d"), stroke: rgb("#6b4a2c"), sw: 1.5pt, ang: -12deg)
  // 头胸部前端
  blob(((742, 560), (756, 548), (776, 548), (784, 562), (770, 574), (748, 572)),
       fill: rgb("#b98a5c"), stroke: rgb("#6b4a2c"), sw: 1.2pt)
  // 腹部与尾叉
  blob(((804, 570), (824, 566), (842, 574), (838, 586), (816, 586), (804, 580)),
       fill: rgb("#b98a5c"), stroke: rgb("#6b4a2c"), sw: 1.2pt)
  draw.line(P(840, 576), P(856, 566), stroke: (paint: rgb("#6b4a2c"), thickness: 2pt))
  draw.line(P(840, 582), P(858, 592), stroke: (paint: rgb("#6b4a2c"), thickness: 2pt))
  // 触角（前端两条长触角）
  curve(((744, 560), (722, 544), (704, 536)), stroke: (paint: rgb("#6b4a2c"), thickness: 2pt))
  curve(((746, 568), (724, 570), (704, 578)), stroke: (paint: rgb("#6b4a2c"), thickness: 1.8pt))
  // 卵囊（两侧粉红卵袋）
  ell(792, 596, 16, 10, fill: rgb("#e3a9b0"), stroke: rgb("#a85a68"), sw: 1pt, ang: 18deg)
  ell(814, 598, 14, 9, fill: rgb("#e3a9b0"), stroke: rgb("#a85a68"), sw: 1pt, ang: 18deg)
  circ(752, 562, 2.6, fill: rgb("#221c16"))
  // 桡足类体内 L3
  larvaL3(556, 528, sc: 0.95, sw: 5pt, taildx: -40, taildy: 24)
  T(540, 576, [L3], size: 7.4pt, bold: true)

  // ------------------------------------------------------------------
  // 黑色/点线箭头：L2 → 第一中间宿主 → 运输宿主 → 终宿主
  // ------------------------------------------------------------------
  arrow(((668, 442), (682, 482), (664, 514), (636, 532)), sw: 2.6pt)
  T(618, 452, [L2], size: 7.4pt, bold: true)
  dottedArrow(((476, 562), (430, 552), (390, 540), (352, 522)), sw: 2.0pt)
  // 中心向右下的灰色渐细弧（L2 进入系统的示意）
  curve(((458, 426), (486, 448), (510, 474), (524, 496)), stroke: (paint: rgb("#9a9a9a"), thickness: 4pt))

  // ------------------------------------------------------------------
  // 图例（右下）
  // ------------------------------------------------------------------
  draw.rect(P(796, 690), P(872, 724), fill: rgb("#efdcc0"), stroke: rgb("#c9b48f"))
  T(884, 707, [体内阶段], size: 8pt, bold: true, anchor: "west")
  draw.rect(P(796, 748), P(872, 782), fill: rgb("#a9d6d2"), stroke: rgb("#7fb3ae"))
  T(884, 765, [体外自由生活阶段], size: 7.4pt, bold: true, anchor: "west")
})
