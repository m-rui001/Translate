// 图 14.4 研究水生寄生虫的环境样品采集方法（水体剖面示意图）
// 原图 1250 × 1262 px。画面：水面渔船 + 海水养殖网箱 + 围网（Seine net / Drag net）
// + 潜水员直接采集 + 机器人采样器 + 锚定自动采样器 + 鳃组织放大镜。
// 所有船只、网具、鱼群、潜水员、采样装置与标注均为显式手绘矢量路径。
#set page(width: 13.0cm, height: 13.125cm, margin: 0pt)
#set text(font: ("Segoe UI", "Arial"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1262
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let px = 13.0cm / W

#let INK = rgb("#141a20")
#let CORAL = rgb("#e16968")
#let CABIN = rgb("#426692")
#let LIGHTW = rgb("#cbe9ec")
#let TEALC = rgb("#1bb7b2")
#let WHITE = rgb("#f7fbfb")

// ───────────── 基础助手 ─────────────
#let poly(pts, fill: none, stroke: INK, th: 1.5pt, close: true) = draw.line(
  ..pts.map(p => P(p.at(0), p.at(1))), close: close, fill: fill, stroke: (paint: stroke, thickness: th, join: "round"),
)
#let ell(cx, cy, rx, ry, ang: 0, fill: white, th: 1.3pt, stroke: INK) = {
  let rad = ang * 1deg
  let pts = range(0, 40).map(i => {
    let t = i / 40 * 2 * calc.pi
    let ex = rx * calc.cos(t)
    let ey = ry * calc.sin(t)
    (cx + ex * calc.cos(rad) - ey * calc.sin(rad), cy + ex * calc.sin(rad) + ey * calc.cos(rad))
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: stroke, thickness: th))
}
#let cr(pts, n: 8) = {
  let out = ()
  let k = pts.len()
  for i in range(0, k - 1) {
    let p0 = pts.at(if i == 0 { 0 } else { i - 1 })
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(if i + 2 < k { i + 2 } else { k - 1 })
    for j in range(0, n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let f = (a, b, c, d) => 0.5 * (2 * b + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t2 + (-a + 3 * b - 3 * c + d) * t3)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out.push(pts.last())
  out
}

// 小鱼：nose 在 (x,y)，s 缩放（1.0 ≈ 体长 62px），flip=1 朝左，-1 朝右
#let sfish(x, y, s: 0.55, flip: 1, body: rgb("#2b4350"), belly: white, ol: rgb("#13202a"), th: 1.0pt) = {
  let M(pts) = pts.map(q => (x + q.at(0) * s * flip, y + q.at(1) * s))
  draw.line(..M(((46, -3), (63, -12), (57, 0), (63, 12), (46, 3))).map(p => P(p.at(0), p.at(1))), close: true, fill: body, stroke: (paint: ol, thickness: th))
  draw.line(..M(((0, 0), (12, -8), (34, -10), (48, -3), (48, 3), (34, 10), (12, 8))).map(p => P(p.at(0), p.at(1))), close: true, fill: body, stroke: (paint: ol, thickness: th))
  draw.line(..M(((9, 2), (24, 6), (40, 3))).map(p => P(p.at(0), p.at(1))), stroke: (paint: belly, thickness: 2.2 * s * px, cap: "round"))
  ell(x + 11 * s * flip, y - 2 * s, 2.2 * s, 2.2 * s, ang: 0, fill: white, th: 0.3pt, stroke: white)
}

// 白底标签（粗体 + 细白斜引线）
#let wlab(x, y, body, size: 9.2pt, anchor: "north-west") = draw.content(P(x, y), text(size: size, weight: "bold", fill: WHITE, body), anchor: anchor)
#let blab(x, y, body, size: 9.2pt, anchor: "north-west") = draw.content(P(x, y), text(size: size, weight: "bold", fill: rgb("#0d0d0d"), body), anchor: anchor)

#context canvas({
  // 白色满幅底板
  draw.rect((0pt, 0pt), (13.0cm, -13.125cm), fill: white, stroke: none)

  // ───────────── 水体背景 ─────────────
  // 远处浅色水面椭圆（养殖区反光）
  ell(645, 185, 660, 112, ang: 0, fill: rgb("#b6dcdd"), th: 0.2pt, stroke: rgb("#b6dcdd"))
  // 主水体（自水面线以下）
  let surf = ((0, 236), (120, 230), (260, 236), (420, 228), (600, 234), (780, 228), (960, 236), (1120, 230), (1250, 236))
  let water = surf + ((1250, 1262), (0, 1262))
  poly(water, fill: rgb("#2f7f89"), th: 0.2pt, stroke: rgb("#2f7f89"))
  // 水层渐变：上层略亮、下层深青、海底深蓝
  poly(((0, 236), (120, 230), (260, 236), (420, 228), (600, 234), (780, 228), (960, 236), (1120, 230), (1250, 236), (1250, 320), (900, 310), (600, 320), (300, 310), (0, 320)), fill: rgb("#3b8d96"), th: 0.2pt, stroke: rgb("#3b8d96"))
  // 深青过渡层（底部大椭圆碗）
  ell(625, 1052, 632, 256, ang: 0, fill: rgb("#01535f"), th: 0.2pt, stroke: rgb("#01535f"))
  // 深蓝海床（椭圆碗，底部两角保留白底）
  ell(625, 1122, 618, 292, ang: 0, fill: rgb("#16193b"), th: 0.2pt, stroke: rgb("#16193b"))

  // ═════════════ 养殖网箱（左侧） ═════════════
  // 网箱 U 形轮廓与网衣：先画竖直网线，再画底部弧形网线与横向网线
  let cyc = 200
  let rx = 240
  let ry = 40
  let ybot(x) = {
    let q = (x - 340) / 238
    450 + 172 * calc.sqrt(calc.max(0, 1 - q * q))
  }
  let ytop(x) = {
    let q = (x - 340) / rx
    cyc + ry * 0.82 * calc.sqrt(calc.max(0, 1 - q * q))
  }
  for x in range(0, 26).map(i => 112 + i * 18) {
    draw.line(P(x, ytop(x)), P(x, ybot(x)), stroke: (paint: rgb("#24444f"), thickness: 0.65pt))
  }
  for k in range(0, 9) {
    let yy = 280 + k * 32
    // 该深度处网衣左右边界
    let xs = range(0, 61).map(i => 100 + i * 8).filter(x => ybot(x) > yy)
    if xs.len() > 2 {
      draw.line(..xs.map(x => P(x, yy + 4 * calc.cos((x - 340) / 240 * calc.pi / 2))), stroke: (paint: rgb("#24444f"), thickness: 0.65pt))
    }
  }
  // 网箱底部 U 形粗轮廓
  let ucurve = range(0, 49).map(i => { let x = 102 + i / 48 * 476; (x, ybot(x) + 2) })
  draw.line(..ucurve.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#1c3a44"), thickness: 2.0pt, join: "round"))
  // 顶部浮环（外圈深青灰 + 内圈浅水色，构成环面）
  ell(340, cyc, rx, ry, ang: 0, fill: rgb("#3f6f7c"), th: 1.6pt, stroke: rgb("#1c3a44"))
  ell(340, cyc, rx - 6, ry - 8, ang: 0, fill: rgb("#6fb0b5"), th: 1.3pt, stroke: rgb("#1c3a44"))
  // 橙色浮球（8 个，按原图位置）
  for b in ((112, 225), (215, 197), (337, 196), (460, 197), (567, 225), (215, 257), (337, 261), (460, 257)) {
    ell(b.at(0), b.at(1), 13, 7, ang: 0, fill: rgb("#f0a45a"), th: 1.1pt, stroke: rgb("#5a3a20"))
  }
  // 黑色立柱（吊杆）
  draw.line(P(155, 150), P(155, 650), stroke: (paint: INK, thickness: 1.6pt))
  draw.line(P(493, 150), P(493, 455), stroke: (paint: INK, thickness: 1.6pt))
  // 悬挂采样筒
  draw.line(P(485, 350), P(485, 407), stroke: (paint: INK, thickness: 1.2pt))
  draw.rect(P(470, 406), P(500, 452), fill: rgb("#9aa5a5"), stroke: (paint: INK, thickness: 1.8pt), radius: 0.04cm)
  draw.line(P(470, 417), P(500, 417), stroke: (paint: INK, thickness: 1.2pt))

  // 网箱内鱼群（深色鱼 + 浅色鱼）
  for f in ((228, 388, 0.85, 1), (276, 455, 0.8, 1), (430, 385, 0.85, 1)) {
    sfish(f.at(0), f.at(1), s: f.at(2), flip: f.at(3), body: rgb("#eef3f3"), belly: rgb("#9aa8aa"), ol: rgb("#22303a"), th: 1.2pt)
  }
  for f in ((295, 392, 0.58, 1), (200, 502, 0.65, 1), (195, 540, 0.55, 1), (345, 525, 0.65, 1), (440, 455, 0.6, 1), (452, 520, 0.65, 1), (432, 468, 0.5, 1), (280, 572, 0.6, 1), (380, 590, 0.55, 1), (425, 612, 0.5, 1), (468, 582, 0.5, 1)) {
    sfish(f.at(0), f.at(1), s: f.at(2), flip: f.at(3))
  }
  // 网箱内小石子/气泡（灰点）
  for d in ((212, 432), (295, 478), (392, 500), (120, 420)) { ell(d.at(0), d.at(1), 5, 4, ang: 0, fill: rgb("#8ab4b8"), th: 0.8pt, stroke: rgb("#4a7a80")) }

  // ═════════════ 渔船（左上） ═════════════
  // 船体红色（左端上翘的梯形）
  poly(((140, 70), (155, 165), (528, 168), (546, 68)), fill: CORAL, th: 1.8pt, stroke: rgb("#1a1a1a"))
  // 船舷上缘白线
  draw.line(P(143, 73), P(543, 71), stroke: (paint: rgb("#f6dede"), thickness: 1.6pt))
  // 船尾白色浪花（半圆）
  for k in range(0, 6) {
    ell(190 + k * 58, 170, 29, 11, ang: 0, fill: white, th: 0.4pt, stroke: white)
  }
  // 驾驶舱（蓝色）+ 顶棚与烟囱
  poly(((285, 85), (300, 32), (420, 32), (432, 85)), fill: CABIN, th: 1.8pt, stroke: rgb("#16222e"))
  draw.rect(P(290, 24), P(434, 33), fill: CABIN, stroke: (paint: rgb("#16222e"), thickness: 1.8pt))
  draw.rect(P(352, 0), P(374, 25), fill: CABIN, stroke: (paint: rgb("#16222e"), thickness: 1.6pt))
  draw.rect(P(380, 6), P(399, 26), fill: CABIN, stroke: (paint: rgb("#16222e"), thickness: 1.6pt))
  // 圆形舷窗（4 个）
  for wx in (337, 372, 407, 442) {
    ell(wx, 66, 9, 9, ang: 0, fill: LIGHTW, th: 1.3pt, stroke: rgb("#16222e"))
  }
  // 两个救生圈（白底 + 青色四段）
  for c in ((417, 132), (462, 132)) {
    let cx = c.at(0)
    let cy = c.at(1)
    ell(cx, cy, 22, 22, ang: 0, fill: white, th: 1.5pt, stroke: INK)
    for a0 in (0, 90, 180, 270) {
      let arc = range(0, 13).map(i => { let a = (a0 + 20 + i / 12 * 50) * calc.pi / 180; (cx + 16 * calc.cos(a), cy + 16 * calc.sin(a)) })
      let arc2 = range(0, 13).map(i => { let a = (a0 + 70 - i / 12 * 50) * calc.pi / 180; (cx + 22 * calc.cos(a), cy + 22 * calc.sin(a)) })
      draw.line(..(arc + arc2).map(p => P(p.at(0), p.at(1))), close: true, fill: TEALC, stroke: (paint: INK, thickness: 0.8pt))
    }
    ell(cx, cy, 10, 10, ang: 0, fill: rgb("#2f7f89"), th: 1.2pt, stroke: INK)
  }
  // 钓鱼人（右侧船头）：头、黄帽、手臂与钓线
  draw.line(..((540, 84), (560, 108), (572, 128)).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.4pt))
  ell(517, 57, 11, 12, ang: 0, fill: rgb("#f4c9a0"), th: 1.3pt, stroke: rgb("#2a2a2a"))
  // 黄色帽子（半圆）
  draw.line(..cr(((505, 54), (509, 43), (520, 40), (529, 46), (529, 55))).map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#f0c23c"), thickness: 5.5 * px, cap: "round"))
  poly(((504, 82), (520, 72), (530, 86), (512, 98)), fill: rgb("#f4c9a0"), th: 1.3pt, stroke: rgb("#2a2a2a"))
  draw.line(P(520, 80), P(536, 74), stroke: (paint: rgb("#f4c9a0"), thickness: 7 * px, cap: "round"))
  ell(538, 72, 5, 5, ang: 0, fill: rgb("#f4c9a0"), th: 1.2pt, stroke: rgb("#2a2a2a"))

  // ═════════════ 围网（Seine net / Drag net，右侧） ═════════════
  // 从船头引出的绳索
  draw.line(P(570, 125), P(612, 655), stroke: (paint: rgb("#2a3a44"), thickness: 1.4pt))
  draw.line(P(572, 128), P(895, 330), stroke: (paint: rgb("#2a3a44"), thickness: 1.4pt))
  draw.line(P(572, 128), P(680, 444), stroke: (paint: rgb("#2a3a44"), thickness: 1.4pt))
  draw.line(P(695, 450), P(905, 455), stroke: (paint: rgb("#2a3a44"), thickness: 1.4pt))
  draw.rect(P(666, 434), P(695, 452), fill: rgb("#6a7a80"), stroke: (paint: INK, thickness: 1.2pt))
  // 网口椭圆与锥形网袋（半透明深灰青）
  let mouth = range(0, 41).map(i => { let a = i / 40 * 2 * calc.pi; (905 + 28 * calc.cos(a), 395 + 66 * calc.sin(a)) })
  let cone = ((905, 329), (1180, 420), (1238, 458), (1242, 482), (1205, 500), (905, 461))
  poly(cone, fill: rgb("#4a6572").transparentize(38%), th: 1.6pt, stroke: rgb("#22343e"))
  draw.line(..mouth.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#5c8f96").transparentize(30%), stroke: (paint: rgb("#22343e"), thickness: 1.8pt))
  // 网袋纵向与环向网线
  for k in range(0, 5) {
    let yy = 336 + k * 30
    draw.line(..cr(((905, yy), (1080, yy + 20), (1230, yy + 110))).map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#2a4048"), thickness: 0.8pt))
  }
  for k in range(0, 5) {
    let xx = 960 + k * 55
    let y0 = 345 + k * 20
    let y1 = 460 + k * 8
    draw.line(..cr(((xx, y0), (xx + 12, (y0 + y1) / 2), (xx + 8, y1))).map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#2a4048"), thickness: 0.8pt))
  }
  // 网袋内鱼群
  for f in ((945, 382, 0.55, 1), (958, 420, 0.55, 1), (972, 450, 0.55, 1), (1008, 396, 0.6, 1), (1028, 430, 0.55, 1), (1060, 470, 0.55, 1), (1088, 442, 0.55, 1), (1140, 472, 0.6, 1), (1168, 462, 0.55, 1), (1040, 462, 0.5, 1)) {
    sfish(f.at(0), f.at(1), s: f.at(2), flip: f.at(3), body: rgb("#2b4350"))
  }

  // ═════════════ 水体中自由游动的鱼群与小石子 ═════════════
  // 白色鱼
  sfish(676, 483, s: 0.85, flip: 1, body: rgb("#eef3f3"), belly: rgb("#9aa8aa"), ol: rgb("#22303a"), th: 1.2pt)
  sfish(646, 572, s: 0.85, flip: 1, body: rgb("#eef3f3"), belly: rgb("#9aa8aa"), ol: rgb("#22303a"), th: 1.2pt)
  // 深色鱼
  for f in ((720, 332, 0.55, 1), (833, 360, 0.55, 1), (817, 392, 0.5, 1), (778, 412, 0.5, 1), (851, 421, 0.5, 1), (828, 455, 0.5, 1), (932, 478, 0.6, 1), (1015, 530, 0.4, 1), (560, 585, 0.5, 1), (615, 575, 0.45, 1)) {
    sfish(f.at(0), f.at(1), s: f.at(2), flip: f.at(3))
  }
  for d in ((865, 326), (684, 392), (602, 415), (950, 505), (600, 485)) { ell(d.at(0), d.at(1), 5, 5, ang: 0, fill: rgb("#8ab4b8"), th: 0.8pt, stroke: rgb("#3a6a72")) }

  // ═════════════ 底部装置：潜水员、机器人、锚定采样器 ═════════════
  // 潜水员（水平游动，头朝左）
  draw.line(P(795, 602), P(905, 604), stroke: (paint: rgb("#2b4463"), thickness: 13 * px, cap: "round"))
  draw.line(P(905, 600), P(948, 578), stroke: (paint: rgb("#c9b96b"), thickness: 9 * px, cap: "round"))
  draw.line(P(905, 608), P(946, 628), stroke: (paint: rgb("#c9b96b"), thickness: 9 * px, cap: "round"))
  draw.rect(P(806, 580), P(858, 594), fill: rgb("#c9b96b"), stroke: (paint: INK, thickness: 1.5pt), radius: 0.05cm)
  ell(786, 600, 13, 13, ang: 0, fill: rgb("#f4c9a0"), th: 1.4pt, stroke: rgb("#1a1a1a"))
  poly(((772, 598), (788, 592), (790, 604), (774, 606)), fill: rgb("#a8d8dc"), th: 1.1pt, stroke: rgb("#1a1a1a"))
  draw.line(P(790, 612), P(806, 622), stroke: (paint: rgb("#f4c9a0"), thickness: 6 * px, cap: "round"))
  // 机器人采样器（右侧）
  draw.rect(P(1045, 606), P(1104, 650), fill: rgb("#52808f"), stroke: (paint: INK, thickness: 2.2pt))
  draw.rect(P(1057, 595), P(1067, 606), fill: rgb("#3a5560"), stroke: (paint: INK, thickness: 1.8pt))
  draw.rect(P(1086, 595), P(1096, 606), fill: rgb("#3a5560"), stroke: (paint: INK, thickness: 1.8pt))
  draw.rect(P(1057, 650), P(1067, 662), fill: rgb("#3a5560"), stroke: (paint: INK, thickness: 1.8pt))
  draw.rect(P(1086, 650), P(1096, 662), fill: rgb("#3a5560"), stroke: (paint: INK, thickness: 1.8pt))
  draw.line(P(1075, 650), P(1075, 662), stroke: (paint: INK, thickness: 2pt))
  // 锚定自动采样器（左下）：缆绳 + 两个小浮块 + 大采样箱
  draw.line(P(156, 640), P(156, 660), stroke: (paint: INK, thickness: 1.8pt))
  draw.rect(P(150, 655), P(167, 676), fill: rgb("#3f7a84"), stroke: (paint: INK, thickness: 2pt))
  draw.line(P(156, 676), P(156, 806), stroke: (paint: INK, thickness: 1.8pt))
  draw.rect(P(142, 806), P(167, 845), fill: rgb("#3f7a84"), stroke: (paint: INK, thickness: 2pt))
  draw.line(..cr(((156, 845), (156, 900), (163, 934), (188, 940))).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.8pt))
  draw.rect(P(188, 872), P(253, 950), fill: rgb("#2f6a78"), stroke: (paint: INK, thickness: 2.6pt))

  // ═════════════ 鳃组织放大镜 ═════════════
  // 小红圈（位于网箱底部）与粗珊瑚色手柄，连到大圆
  draw.line(P(405, 612), P(486, 678), stroke: (paint: CORAL, thickness: 3.4pt, cap: "round"))
  draw.circle(P(380, 576), radius: 38 * u, fill: rgb("#bfe4ea").transparentize(40%), stroke: (paint: CORAL, thickness: 2.6pt))
  // 大圆（浅灰底 + 珊瑚色粗环）
  draw.circle(P(560, 750), radius: 109 * u, fill: rgb("#d7dddd"), stroke: (paint: CORAL, thickness: 3.0pt))
  // 鳃组织灰色小室（多边形碎块 + 点纹）
  for g in (
    ((462, 700), (505, 655), (540, 660), (520, 705), (478, 725)),
    ((530, 690), (575, 665), (612, 680), (600, 720), (555, 735)),
    ((462, 760), (500, 730), (528, 760), (505, 805), (466, 790)),
    ((545, 750), (590, 725), (630, 750), (610, 795), (560, 800)),
    ((585, 700), (630, 690), (652, 730), (630, 775), (600, 750)),
    ((470, 820), (520, 795), (560, 820), (540, 855), (490, 850)),
  ) {
    poly(cr(g, n: 5), fill: rgb("#8d9d9d"), th: 1.2pt, stroke: rgb("#5c6e6e"))
  }
  for k in range(0, 26) {
    let ang = k * 137.5 * 1deg
    let rr = 30 + calc.rem(k * 23, 62)
    let cxx = 560 + rr * calc.cos(ang)
    let cyy = 750 + rr * calc.sin(ang)
    ell(cxx, cyy, 3.2, 2.4, ang: k * 31, fill: rgb("#637676"), th: 0.4pt, stroke: rgb("#637676"))
  }
  // 4 个白色寄生虫/卵（椭圆）
  ell(500, 678, 27, 18, ang: -25, fill: rgb("#f4f1ec"), th: 1.6pt, stroke: rgb("#3a4a4a"))
  ell(547, 664, 30, 19, ang: 10, fill: rgb("#f4f1ec"), th: 1.6pt, stroke: rgb("#3a4a4a"))
  ell(500, 752, 28, 17, ang: -15, fill: rgb("#f4f1ec"), th: 1.6pt, stroke: rgb("#3a4a4a"))
  ell(562, 765, 30, 18, ang: -20, fill: rgb("#f4f1ec"), th: 1.6pt, stroke: rgb("#3a4a4a"))

  // ═════════════ 标注文字与引线 ═════════════
  // Direct Collection（顶部黑色）+ 括号线
  draw.line(..((524, 14), (524, 25), (600, 25), (600, 14)).map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#0d0d0d"), thickness: 1.6pt))
  blab(635, 8, [直接采集], size: 9.6pt)
  // Seine net / Drag net + 下方竖条
  blab(1040, 174, [围网], size: 9.8pt)
  blab(1040, 220, [拖网], size: 9.8pt)
  draw.line(P(1113, 265), P(1113, 397), stroke: (paint: rgb("#0d0d0d"), thickness: 2.4pt))
  // Aquaculture Net
  draw.line(P(248, 626), P(262, 660), stroke: (paint: WHITE, thickness: 1.6pt))
  wlab(190, 662, [养殖网], size: 9.2pt)
  // Robot samplers + 箭头线
  wlab(975, 506, [机器人])
  wlab(975, 545, [采样器])
  draw.line(P(1035, 562), P(1048, 597), stroke: (paint: WHITE, thickness: 1.6pt))
  // Direct collection through diving
  draw.line(P(852, 640), P(862, 702), stroke: (paint: WHITE, thickness: 1.6pt))
  wlab(855, 750, [潜水])
  wlab(855, 791, [直接采集])
  // Anchored Automated Sampler
  draw.line(P(262, 1050), P(286, 1076), stroke: (paint: WHITE, thickness: 1.6pt))
  wlab(296, 1058, [锚定])
  wlab(296, 1103, [自动])
  wlab(296, 1148, [采样器])
})
