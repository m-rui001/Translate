// =====================================================================
// 图 2.3  单孢子虫（Haplosporidium）的生活史示意图
// 原图 810 x 807 px；坐标沿用原图像素（左上原点，y 向下）。
// 内容：牡蛎宿主 → 孢子（Spores）→ 被囊动物（Tunicate species）
//       → 圆形寄生虫细胞 → 回到牡蛎；各步带问号表示生活史环节未明。
// =====================================================================
#set page(width: 14cm, height: 14.311cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 810
#let H = 828
#let u = 14cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, fill: black, anchor: "center", bold: false, italic: false) = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, style: if italic { "italic" } else { "normal" }, body), anchor: anchor)
#let circ(x, y, r, fill: none, stroke: none, sw: 0.8pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else { sw + stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 0.8pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else { sw + stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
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
// 平滑填充/描边轮廓；stroke 为 none 时只填充
#let blob(pts, fill: none, stroke: 0.9pt + rgb("#5a5148"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
// 平滑曲线（只描边）
#let curve(pts, stroke: 0.9pt + rgb("#5a5148")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 空心 V 形箭头：沿平滑路径终点绘制开口箭头翼
#let open-arrow(pts, size: 18, stroke: 1.5pt + rgb("#222222")) = {
  let sm = smooth(pts, closed: false, n: 8)
  draw.line(..sm.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  let e = sm.last()
  let b = sm.at(sm.len() - 3)
  let ang = calc.atan2(e.at(1) - b.at(1), e.at(0) - b.at(0))
  for da in (-0.48rad, 0.48rad) {
    let a = ang + da
    draw.line(P(e.at(0), e.at(1)), P(e.at(0) - calc.cos(a) * size, e.at(1) - calc.sin(a) * size), stroke: stroke)
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (14cm, -13.947cm), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  T(410, 24, [Haplosporidium], size: 22pt, italic: true)

  // ---------------- 顶部：牡蛎（宿主） ----------------
  // 外轮廓：不规则贝壳状组织块
  let oyster = (
    (238, 200), (248, 172), (270, 148), (300, 128), (340, 112), (385, 98),
    (425, 86), (458, 82), (482, 96), (498, 118), (515, 138), (538, 158),
    (552, 182), (566, 210), (558, 238), (546, 256), (528, 272), (510, 292),
    (482, 304), (450, 314), (424, 316), (396, 308), (368, 298), (340, 278),
    (308, 266), (276, 248), (252, 228), (240, 214),
  )
  blob(oyster, fill: rgb("#a98a70"), stroke: 1.4pt + rgb("#5e4838"))
  // 顶部外翻的奶油色外套膜缘
  blob(((290, 142), (330, 118), (378, 100), (424, 88), (462, 84), (488, 102), (482, 118), (450, 112), (410, 118), (366, 132), (326, 152), (298, 156)),
    fill: rgb("#f1e6d2"), stroke: 1pt + rgb("#b9a98e"))
  // 外套膜内淡褐色带
  blob(((300, 160), (350, 136), (410, 120), (458, 114), (490, 128), (472, 142), (430, 140), (376, 152), (330, 174), (304, 178)),
    fill: rgb("#d8c3a4"), stroke: none)
  // 壳内纵行褶皱（深浅交替的波状条带）
  let ridges = (
    ((268, 192), (310, 168), (360, 154), (410, 148), (460, 158), (510, 166), (546, 190)),
    ((262, 212), (304, 192), (356, 178), (412, 174), (468, 184), (516, 200), (548, 220)),
    ((280, 238), (326, 220), (378, 210), (432, 212), (482, 226), (522, 250)),
    ((318, 262), (362, 248), (410, 244), (456, 254), (494, 276)),
    ((372, 292), (412, 282), (452, 286), (484, 298)),
  )
  for r in ridges {
    curve(r, stroke: 2.6pt + rgb("#7d5f4a"))
    curve(r.map(p => (p.at(0), p.at(1) + 5)), stroke: 1.2pt + rgb("#c2a586"))
  }
  curve(((302, 152), (352, 128), (410, 114), (462, 112)), stroke: 1.2pt + rgb("#c9ab88"))
  // 组织内 5 处白色寄生团块（成对小球 + 中央暗点）
  let sporecl = ((283, 213), (264, 202), (357, 188), (382, 232), (366, 243), (392, 262))
  for s in sporecl {
    ell(s.at(0), s.at(1), 9, 6.5, fill: rgb("#f4efe2"), stroke: rgb("#8f8472"), sw: 0.9pt, angle: 24deg)
    ell(s.at(0) + 7, s.at(1) + 2, 6, 5, fill: rgb("#efe9da"), stroke: rgb("#8f8472"), sw: 0.8pt, angle: -18deg)
    circ(s.at(0) + 2, s.at(1), 2.2, fill: rgb("#6e6252"))
  }

  // ---------------- 右侧：孢子（Spores） ----------------
  // 大孢子：卵圆偏尖的厚壁孢子，顶部具折叠的盖（operculum）
  let bigspore = (
    (692, 410), (700, 384), (724, 368), (754, 366), (780, 382), (793, 414),
    (795, 458), (788, 502), (774, 536), (752, 560), (730, 582), (708, 566),
    (692, 536), (680, 494), (676, 452), (680, 424),
  )
  blob(bigspore, fill: rgb("#dcc6c6"), stroke: 1.4pt + rgb("#6e5656"))
  // 右下暗部阴影
  blob(((700, 500), (710, 546), (730, 582), (752, 560), (774, 536), (786, 498), (758, 512), (728, 514)),
    fill: rgb("#b99b9b"), stroke: none)
  // 内部折叠缝线（孢子壁的纵脊与斜纹）
  curve(((700, 400), (690, 450), (692, 500), (706, 538), (730, 580)), stroke: 1.1pt + rgb("#8d7070"))
  curve(((740, 372), (724, 420), (722, 470), (734, 520), (752, 560)), stroke: 1.2pt + rgb("#8d7070"))
  curve(((778, 386), (760, 430), (756, 480), (762, 530), (752, 560)), stroke: 1.1pt + rgb("#8d7070"))
  curve(((690, 470), (724, 452), (760, 462), (790, 480)), stroke: 1.1pt + rgb("#8d7070"))
  curve(((686, 512), (720, 500), (758, 512), (786, 506)), stroke: 1.1pt + rgb("#8d7070"))
  curve(((702, 440), (736, 424), (770, 430), (794, 442)), stroke: 1.1pt + rgb("#8d7070"))
  // 顶盖折叠：两片翻折的帽瓣
  blob(((694, 404), (706, 380), (730, 366), (756, 364), (772, 376), (748, 386), (720, 392), (704, 410)),
    fill: rgb("#e4d2d2"), stroke: 1.2pt + rgb("#6e5656"))
  curve(((712, 396), (734, 380), (762, 376), (780, 388)), stroke: 1.1pt + rgb("#6e5656"))
  curve(((700, 414), (724, 392), (754, 382), (788, 394)), stroke: 1pt + rgb("#8d7070"))

  // 两个小孢子（游离于大孢子左上方）
  let smallspore(cx, cy, sc, rot) = {
    let pts = ((-16, -12), (-4, -20), (12, -18), (18, -6), (16, 10), (6, 20), (-6, 20), (-15, 12), (-19, 0))
    let r = rot * 1deg
    let cr = calc.cos(r)
    let sr = calc.sin(r)
    let tp(p) = (cx + (p.at(0) * cr - p.at(1) * sr) * sc, cy + (p.at(0) * sr + p.at(1) * cr) * sc)
    blob(pts.map(tp), fill: rgb("#dcc7c7"), stroke: 1.1pt + rgb("#6e5656"))
    curve(((tp((-10, -8)), tp((-2, -14)), tp((8, -12)))), stroke: 1pt + rgb("#6e5656"))
    curve(((tp((-15, 2)), tp((-4, 8)), tp((10, 6)))), stroke: 1pt + rgb("#8d7070"))
    curve(((tp((-6, -4)), tp((2, 4)), tp((12, 2)))), stroke: 1pt + rgb("#8d7070"))
  }
  smallspore(662, 374, 1.15, -18)
  smallspore(645, 437, 1.35, 12)
  T(735, 642, [孢子], size: 15pt, bold: true)

  // ---------------- 底部：被囊动物（Tunicate species） ----------------
  // 由若干柱状个虫聚集成的群体：紫灰色、表面细点、顶端深色出水孔
  let zooid(pts, open) = {
    blob(pts, fill: rgb("#b9a3c4"), stroke: 1.2pt + rgb("#4c4156"))
    circ(open.at(0), open.at(1), open.at(2), fill: rgb("#3a333f"), stroke: rgb("#2a242e"), sw: 0.8pt)
    circ(open.at(0) - 1, open.at(1) - 2, open.at(2) * 0.35, fill: rgb("#6d5e78"))
  }
  // 后排个虫
  zooid(((420, 598), (430, 568), (446, 560), (462, 570), (468, 602), (466, 668), (452, 690), (430, 690), (420, 664)), (443, 580, 8))
  zooid(((408, 646), (416, 618), (432, 612), (448, 620), (452, 650), (450, 712), (436, 730), (414, 730), (406, 706)), (432, 630, 7.5))
  zooid(((462, 640), (470, 612), (486, 606), (500, 616), (502, 648), (498, 712), (484, 732), (464, 730), (458, 702)), (484, 624, 7.5))
  // 中排个虫
  zooid(((380, 682), (388, 652), (406, 644), (422, 656), (426, 688), (422, 744), (406, 762), (384, 760), (376, 736)), (406, 666, 7.5))
  zooid(((430, 690), (438, 662), (456, 654), (472, 666), (476, 700), (472, 752), (456, 770), (436, 768), (428, 742)), (455, 676, 8))
  // 前排个虫
  zooid(((396, 716), (406, 690), (424, 684), (438, 696), (440, 728), (434, 762), (418, 774), (402, 766), (394, 746)), (422, 702, 6.5))
  zooid(((450, 716), (458, 692), (474, 686), (488, 696), (490, 726), (484, 758), (470, 770), (454, 764), (446, 744)), (472, 702, 6.5))
  // 群体表面细密小点（被囊组织纹理）
  for i in range(80) {
    let a = i * 137.5deg
    let rr = 6 + 36 * calc.fract(i * 0.618)
    let px = 440 + calc.cos(a) * rr * 0.95
    let py = 685 + rr * 0.95
    circ(px, py, 1.1, fill: rgb("#8f7a9c"))
  }
  T(430, 810, [被囊动物种类], size: 15pt, bold: true)

  // ---------------- 左侧：圆形寄生虫细胞 ----------------
  // 大细胞：厚壁、灰粉色颗粒胞质、紫灰大核
  let cell(cx, cy, rx, ry, nucr) = {
    ell(cx, cy, rx, ry, fill: rgb("#d9d3d3"), stroke: rgb("#6c646c"), sw: 2.2pt)
    ell(cx, cy, rx - 7, ry - 7, fill: rgb("#cbc4c2"), stroke: rgb("#8a8288"), sw: 0.9pt)
    // 颗粒底纹
    for i in range(55) {
      let a = i * 137.5deg
      let rr = calc.fract(i * 0.618)
      let px = cx + calc.cos(a) * (rx - 10) * rr
      let py = cy + calc.sin(a) * (ry - 10) * rr
      circ(px, py, 1.1, fill: rgb("#aca4a6"))
    }
    // 细胞核（偏下方）
    ell(cx, cy + ry * 0.32, nucr, nucr * 0.92, fill: rgb("#9d90a6"), stroke: rgb("#5c5266"), sw: 1.2pt)
    circ(cx, cy + ry * 0.32, nucr * 0.42, fill: rgb("#6f6278"))
    circ(cx - nucr * 0.28, cy + ry * 0.32 - nucr * 0.3, nucr * 0.16, fill: rgb("#c8bed0"))
  }
  cell(128, 520, 80, 73, 29)
  // 大细胞内的椭圆空泡（沿周边放射排列）
  let vacs = ((128, 462, 11, 6, 10), (96, 474, 9, 5, -30), (160, 472, 9, 5, 30),
    (82, 502, 10, 5, -45), (176, 502, 10, 5, 45), (74, 534, 9, 5, -75), (180, 536, 9, 5, 75),
    (86, 566, 10, 5, 40), (168, 566, 10, 5, -40), (104, 584, 9, 5, 20), (150, 586, 8, 5, -20),
    (118, 496, 7, 4, 60), (148, 500, 7, 4, -60), (92, 520, 6, 4, -10), (164, 520, 6, 4, 10))
  for v in vacs {
    ell(v.at(0), v.at(1), v.at(2), v.at(3), fill: rgb("#e6e0de"), stroke: rgb("#8a8288"), sw: 0.8pt, angle: v.at(4) * 1deg)
  }
  // 两个小细胞
  cell(40, 625, 30, 32, 11)
  cell(182, 651, 32, 33, 12)

  // ---------------- 弧形箭头（4 段，开口箭头） ----------------
  open-arrow(((580, 185), (640, 220), (678, 268), (694, 318)))
  open-arrow(((704, 560), (672, 598), (618, 622), (556, 626)))
  open-arrow(((334, 640), (300, 622), (262, 604), (226, 596)))
  open-arrow(((190, 398), (204, 356), (226, 314), (250, 280)))

  // ---------------- 四个红色问号（未明环节） ----------------
  let qm = rgb("#d24b4b")
  T(231, 350, [?], size: 24pt, fill: qm, bold: true)
  T(544, 388, [?], size: 24pt, fill: qm, bold: true)
  T(300, 596, [?], size: 24pt, fill: qm, bold: true)
  T(600, 576, [?], size: 24pt, fill: qm, bold: true)
})
