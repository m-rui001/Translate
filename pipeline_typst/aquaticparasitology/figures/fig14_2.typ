// 图 14.2 来自水生生态系统的环境样品从采集到分类鉴定的标准化工作流程（6 步）
// 原图 1670 × 1263 px。左上为水生环境等轴测小场景 + 珊瑚色放大圈（水体中的鱼/寄生虫细胞）；
// 中央为裂体吸虫（Schistosoma）成虫手绘与分类信息框；周围为 6 个步骤（1 样品采集、
// 2 DNA 提取、3 eDNA 扩增、4 DNA 测序、5 生物信息学、6 分类鉴定）及离心管、PCR 仪、测序仪、电脑图标。
#set page(width: 15.0cm, height: 11.344cm, margin: 0pt)
#set text(font: ("Segoe UI", "Arial"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1263
#let u = 15.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let px = 15.0cm / W

#let INK = rgb("#141414")
#let CORAL = rgb("#e16968")
#let TEALC = rgb("#1bb7b2")
#let WTOP = rgb("#bfe4ea")
#let CIRC = rgb("#63a9ac")

// ───────────── 基础助手 ─────────────
#let poly(pts, fill: none, stroke: INK, th: 1.2pt, close: true) = draw.line(
  ..pts.map(p => P(p.at(0), p.at(1))), close: close, fill: fill, stroke: (paint: stroke, thickness: th, join: "round"),
)
#let ell(cx, cy, rx, ry, ang: 0, fill: white, th: 1.2pt, stroke: INK) = {
  let rad = ang * 1deg
  let pts = range(0, 36).map(i => {
    let t = i / 36 * 2 * calc.pi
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
#let lerp(a, b, t) = (a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t)
#let sfish(x, y, s: 1.0, flip: 1, body: rgb("#2b9e88"), belly: white, ol: rgb("#16323a"), th: 1.1pt) = {
  let M(pts) = pts.map(q => (x + q.at(0) * s * flip, y + q.at(1) * s))
  draw.line(..M(((46, -3), (64, -13), (57, 0), (64, 13), (46, 3))).map(p => P(p.at(0), p.at(1))), close: true, fill: body, stroke: (paint: ol, thickness: th))
  draw.line(..M(((0, 0), (12, -8), (34, -10), (48, -3), (48, 3), (34, 10), (12, 8))).map(p => P(p.at(0), p.at(1))), close: true, fill: body, stroke: (paint: ol, thickness: th))
  draw.line(..M(((9, 2), (24, 6), (40, 3))).map(p => P(p.at(0), p.at(1))), stroke: (paint: belly, thickness: 2.4 * s * px, cap: "round"))
  ell(x + 11 * s * flip, y - 2 * s, 2.4 * s, 2.4 * s, ang: 0, fill: white, th: 0.4pt, stroke: white)
}

// 空心三角箭头（用于折线箭头末端）：tip 尖端，base 底边两角
#let tri(tip, b1, b2) = draw.line(P(tip.at(0), tip.at(1)), P(b1.at(0), b1.at(1)), P(b2.at(0), b2.at(1)), close: true, fill: white, stroke: (paint: INK, thickness: 1.8pt))
#let path(pts, th: 1.8pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: th, join: "round"))

// 离心管：cx 中心，yt 管缘顶，rimw 缘宽，len 总长，cap 为 "open"（开盖）或 "closed"
#let tube(cx, yt, rimw, len, cap: "closed", liq: 100, tw: 62) = {
  let hw = rimw / 2
  let half = tw / 2
  let yb = yt + len
  let ycon = yt + len - 58
  // 管身（白底黑边）
  poly(((cx - half, yt + 12), (cx + half, yt + 12), (cx + half, ycon), (cx, yb), (cx - half, ycon)), fill: white, th: 2.4pt)
  // 青色液体
  let lq = yt + liq
  poly(((cx - half + 3, lq), (cx + half - 3, lq), (cx + half - 3, ycon), (cx, yb - 6), (cx - half + 3, ycon)), fill: TEALC, th: 1.4pt)
  // 管缘（圆角横条）
  draw.rect(P(cx - hw, yt), P(cx + hw, yt + 16), fill: white, stroke: (paint: INK, thickness: 2.4pt), radius: 0.04cm)
  // 刻度线
  for k in range(0, 4) {
    draw.line(P(cx - half + 5, yt + 30 + k * 14), P(cx - half + 22, yt + 30 + k * 14), stroke: (paint: INK, thickness: 1.4pt))
  }
  // 管中符号（+ / ×，多色）
  let sy = yt + 60
  draw.content(P(cx - 8, sy), text(size: 7pt, weight: "bold", fill: rgb("#2a6fb0"))[+])
  draw.content(P(cx - 22, sy + 16), text(size: 7pt, weight: "bold", fill: rgb("#3e4c80"))[×])
  draw.content(P(cx + 2, sy + 26), text(size: 7pt, weight: "bold", fill: rgb("#db6e69"))[×])
  draw.content(P(cx - 12, sy + 42), text(size: 6.6pt, weight: "bold", fill: white)[+])
  draw.content(P(cx + 4, sy + 58), text(size: 7pt, weight: "bold", fill: rgb("#fdd07d"))[×])
  draw.content(P(cx - 4, sy + 74), text(size: 6.6pt, weight: "bold", fill: rgb("#7a5da8"))[×])
  // 管盖
  if cap == "open" {
    // 开盖：位于管口左上方，两段倾斜矩形
    poly(((cx - hw - 28, yt - 112), (cx - hw - 6, yt - 124), (cx - hw + 8, yt - 92), (cx - hw - 14, yt - 80)), fill: white, th: 2.0pt)
    poly(((cx - hw - 16, yt - 86), (cx - hw - 6, yt - 90), (cx - hw + 2, yt - 68), (cx - hw - 8, yt - 64)), fill: white, th: 2.0pt)
  } else {
    let capy = yt - 18
    draw.rect(P(cx - hw, capy), P(cx + hw, yt), fill: white, stroke: (paint: INK, thickness: 2.4pt), radius: 0.04cm)
    draw.line(P(cx - hw, capy + 8), P(cx + hw, capy + 8), stroke: (paint: INK, thickness: 1.4pt))
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect((0pt, 0pt), (15.0cm, -11.344cm), fill: white, stroke: none)

  // ═════════════ 左上：环境样品采集场景（等轴测小地块，x 0..537，y 0..447） ═════════════
  // 顶面（水面）
  poly(((0, 20), (537, 2), (537, 150), (400, 185), (0, 80)), fill: WTOP, th: 0pt, stroke: WTOP)
  // 右上绿色岸坡
  poly(((360, 0), (537, 0), (537, 96), (430, 118)), fill: rgb("#3fab95"), th: 0pt, stroke: rgb("#3fab95"))
  // 左侧水体剖面（浅→深青 6 层）
  let wcols = (rgb("#9ad1ce"), rgb("#84c0c2"), rgb("#66a8b0"), rgb("#3d8f9b"), rgb("#1c7483"), rgb("#0b6473"))
  let L = (0, 80)
  let F = (400, 185)
  let L2 = (0, 300)
  let F2 = (400, 447)
  for i in range(0, 6) {
    let t0 = i / 6
    let t1 = (i + 1) / 6
    poly((lerp(L, L2, t0), lerp(F, F2, t0), lerp(F, F2, t1), lerp(L, L2, t1)), fill: wcols.at(i), th: 0pt, stroke: wcols.at(i))
  }
  // 右侧沉积地层剖面
  let R = (537, 150)
  let R2 = (537, 402)
  let scols = (rgb("#213d45"), rgb("#542d30"), rgb("#6a4238"), rgb("#3a1a1e"))
  for i in range(0, 4) {
    let t0 = i / 4
    let t1 = (i + 1) / 4
    poly((lerp(F, F2, t0), lerp(R, R2, t0), lerp(R, R2, t1), lerp(F, F2, t1)), fill: scols.at(i), th: 0pt, stroke: scols.at(i))
  }
  for seg in ((L, F), (F, R), (F, F2), (L, L2), (R, R2), (L2, F2), (F2, R2)) {
    draw.line(P(seg.at(0).at(0), seg.at(0).at(1)), P(seg.at(1).at(0), seg.at(1).at(1)), stroke: (paint: rgb("#173038"), thickness: 1.2pt))
  }
  // 网箱（左上）
  ell(84, 44, 66, 15, ang: 0, fill: none, th: 1.4pt, stroke: rgb("#2a3a44"))
  ell(84, 44, 59, 12, ang: 0, fill: none, th: 1.0pt, stroke: rgb("#2a3a44"))
  for k in range(0, 13) {
    draw.line(P(24 + k * 10, 50), P(24 + k * 10, 110 + 6 * calc.sin(k * 0.3)), stroke: (paint: rgb("#3a4a54"), thickness: 0.7pt))
  }
  draw.line(..cr(((20, 56), (40, 100), (84, 118), (128, 100), (148, 56))).map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#2a3a44"), thickness: 1.3pt))
  // 小红船（船身 + 驾驶舱 + 两个白圈）
  poly(((286, 74), (300, 104), (386, 106), (396, 72)), fill: CORAL, th: 1.4pt, stroke: rgb("#1a1a1a"))
  draw.rect(P(330, 52), P(372, 74), fill: rgb("#4a6c8e"), stroke: (paint: rgb("#1a1a1a"), thickness: 1.3pt))
  ell(343, 63, 4.5, 4.5, ang: 0, fill: rgb("#cbe9ec"), th: 0.8pt, stroke: rgb("#1a1a1a"))
  ell(357, 63, 4.5, 4.5, ang: 0, fill: rgb("#cbe9ec"), th: 0.8pt, stroke: rgb("#1a1a1a"))
  for k in range(0, 7) { draw.line(P(300 + k * 12, 82), P(300 + k * 12, 100), stroke: (paint: rgb("#ffffff").transparentize(40%), thickness: 0.8pt)) }
  // 水中鱼群
  for f in ((18, 150, 0.6), (28, 185, 0.6), (52, 205, 0.55), (34, 240, 0.55), (66, 262, 0.55), (20, 280, 0.5), (80, 228, 0.6), (100, 250, 0.55)) {
    sfish(f.at(0), f.at(1), s: f.at(2), flip: -1, body: rgb("#2b3d48"), belly: rgb("#9ab4b8"), ol: rgb("#0f1c22"), th: 0.8pt)
  }
  for f in ((132, 168, 1.0, -1), (188, 238, 1.1, -1), (240, 224, 1.15, -1), (250, 318, 1.0, -1), (150, 310, 0.9, 1)) {
    sfish(f.at(0), f.at(1), s: f.at(2), flip: f.at(3), body: rgb("#2fb8a8"), belly: rgb("#eaf5f5"), ol: rgb("#143038"), th: 1.2pt)
  }
  // 小鱿鱼（白色外套膜 + 青色触腕）
  ell(172, 196, 13, 18, ang: 10, fill: rgb("#eef4f4"), th: 1.2pt, stroke: rgb("#143038"))
  for k in range(0, 4) { draw.line(P(164 + k * 6, 212), P(160 + k * 7, 238), stroke: (paint: rgb("#2fb8a8"), thickness: 3.0 * px, cap: "round")) }
  // 珊瑚色小取样圈（圈住网箱旁水样）+ 放大引线
  draw.circle(P(129, 80), radius: 25 * u, fill: none, stroke: (paint: CORAL, thickness: 3.0pt))
  draw.line(P(152, 92), P(493, 190), stroke: (paint: CORAL, thickness: 3.6pt, cap: "round"))

  // ═════════════ 珊瑚色放大圈（圆心 665,228，半径 193；圈内鱼与寄生虫/浮游细胞） ═════════════
  draw.circle(P(665, 228), radius: 193 * u, fill: CIRC, stroke: (paint: CORAL, thickness: 4.2pt))
  // 深色小鱼群
  for f in ((478, 188, 0.62, -1), (560, 98, 0.62, -1), (612, 158, 0.6, -1), (626, 232, 0.6, -1), (638, 300, 0.6, -1), (772, 222, 0.6, -1), (776, 112, 0.58, -1), (786, 294, 0.58, -1), (705, 160, 0.62, -1)) {
    sfish(f.at(0), f.at(1), s: f.at(2), flip: f.at(3), body: rgb("#2b3d48"), belly: rgb("#9ab4b8"), ol: rgb("#0f1c22"), th: 0.9pt)
  }
  // 白色大鱼
  sfish(650, 152, s: 0.9, flip: -1, body: rgb("#eef3f3"), belly: rgb("#9aa8aa"), ol: rgb("#22303a"), th: 1.2pt)
  // 青色鱼（圈内左上与左下）
  sfish(490, 212, s: 1.25, flip: 1, body: rgb("#2fb8a8"), belly: rgb("#eaf5f5"), ol: rgb("#143038"), th: 1.3pt)
  sfish(535, 348, s: 1.15, flip: 1, body: rgb("#2fb8a8"), belly: rgb("#eaf5f5"), ol: rgb("#143038"), th: 1.3pt)
  // 白色 Y 形细胞（3 条臂）
  for yc in ((522, 250, 1.25, -70), (786, 322, 1.25, -80), (918, 212, 1.15, -60)) {
    let cx = yc.at(0)
    let cy = yc.at(1)
    let s = yc.at(2)
    let a = yc.at(3) * 1deg
    for k in range(0, 3) {
      let th = a + k * 120 * 1deg
      draw.line(P(cx, cy), P(cx + 30 * s * calc.cos(th), cy + 30 * s * calc.sin(th)), stroke: (paint: rgb("#173038"), thickness: 17 * s * px, cap: "round"))
      draw.line(P(cx, cy), P(cx + 30 * s * calc.cos(th), cy + 30 * s * calc.sin(th)), stroke: (paint: white, thickness: 12 * s * px, cap: "round"))
    }
    ell(cx, cy, 11 * s, 11 * s, ang: 0, fill: white, th: 1.4pt, stroke: rgb("#173038"))
  }
  // 白色圆/椭圆细胞与棒状体
  ell(630, 158, 14, 12, ang: 0, fill: white, th: 1.3pt, stroke: rgb("#173038"))
  ell(912, 192, 12, 12, ang: 0, fill: white, th: 1.2pt, stroke: rgb("#173038"))
  ell(912, 192, 5.5, 5.5, ang: 0, fill: TEALC, th: 0.7pt, stroke: rgb("#173038"))
  ell(836, 82, 11, 11, ang: 0, fill: white, th: 1.2pt, stroke: rgb("#173038"))
  ell(576, 194, 15, 10, ang: -15, fill: rgb("#bfe4ea"), th: 1.1pt, stroke: rgb("#173038"))
  ell(848, 248, 11, 9, ang: 20, fill: rgb("#a6d9d6"), th: 1.1pt, stroke: rgb("#173038"))
  for r in ((576, 224, 30, 9, 70), (666, 242, 15, 5.5, 20), (520, 130, 13, 5.5, 80), (700, 360, 14, 5.5, 30)) {
    let rad = r.at(4) * 1deg
    let c = calc.cos(rad)
    let sn = calc.sin(rad)
    let pts = ((-r.at(2) / 2, -r.at(3) / 2), (r.at(2) / 2, -r.at(3) / 2), (r.at(2) / 2, r.at(3) / 2), (-r.at(2) / 2, r.at(3) / 2)).map(q => (r.at(0) + q.at(0) * c - q.at(1) * sn, r.at(1) + q.at(0) * sn + q.at(1) * c))
    poly(pts, fill: white, th: 1.1pt, stroke: rgb("#173038"))
  }

  // ═════════════ 中央：裂体吸虫（Schistosoma）成虫手绘 + 分类信息框 ═════════════
  // 雄虫：粗大白色弯曲虫体（黑描边 + 白填充）
  let male = ((630, 470), (596, 500), (590, 568), (614, 632), (668, 676), (748, 702), (800, 742), (812, 792), (780, 836), (716, 868), (652, 862), (606, 828), (590, 782), (612, 736), (666, 708), (730, 672))
  draw.line(..cr(male).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 72 * px, cap: "round", join: "round"))
  draw.line(..cr(male).map(p => P(p.at(0), p.at(1))), stroke: (paint: white, thickness: 62 * px, cap: "round", join: "round"))
  // 雄虫抱雌沟内的青色管道
  let canal = ((704, 672), (688, 704), (698, 742), (718, 780), (708, 806))
  draw.line(..cr(canal).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 26 * px, cap: "round", join: "round"))
  draw.line(..cr(canal).map(p => P(p.at(0), p.at(1))), stroke: (paint: TEALC, thickness: 19 * px, cap: "round", join: "round"))
  // 雌虫：青色细长虫体（上部穿入雄虫体壁后在下部弯成钩状）
  let female = ((748, 466), (730, 500), (724, 548), (738, 592), (762, 632), (790, 660), (822, 676), (856, 702), (890, 742), (916, 770), (932, 786))
  draw.line(..cr(female).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 30 * px, cap: "round", join: "round"))
  draw.line(..cr(female).map(p => P(p.at(0), p.at(1))), stroke: (paint: TEALC, thickness: 22 * px, cap: "round", join: "round"))
  // 雄虫体表的横纹（3 条小弧线）与吸盘
  for k in range(0, 3) {
    draw.line(..cr(((616 + k * 26, 606 - k * 4), (612 + k * 26, 622 - k * 4), (618 + k * 26, 634 - k * 4))).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.4pt, cap: "round"))
  }
  ell(640, 478, 16, 12, ang: -30, fill: white, th: 1.7pt, stroke: INK)
  ell(668, 522, 11, 9, ang: 20, fill: white, th: 1.6pt, stroke: INK)
  // 分类信息框（覆盖虫体右部，与原图遮挡关系一致）
  draw.rect(P(782, 516), P(1302, 688), fill: white, stroke: (paint: INK, thickness: 2.8pt))
  let field(y, k, val) = {
    draw.content(P(821, y), text(size: 8.2pt, weight: "bold", font: "Arial", fill: INK)[#k], anchor: "north-west")
    draw.content(P(968, y + 2), text(size: 8.5pt, style: "italic", font: "Times New Roman", fill: INK)[#val], anchor: "north-west")
  }
  field(536, [科：], [Schistosomatidae])
  field(572, [属：], [Schistosoma])
  field(608, [种：], [Schistosoma mansoni])

  // ═════════════ 步骤 1：Sample Collection ═════════════
  draw.content(P(305, 503), text(size: 19pt, weight: "bold", fill: INK)[1], anchor: "north-west")
  draw.content(P(358, 537), text(size: 9.2pt, fill: INK)[样本], anchor: "north-west")
  draw.content(P(357, 579), text(size: 9.2pt, fill: INK)[采集], anchor: "north-west")
  // 场景下方垂直箭头（空心三角头向下）
  path(((232, 446), (232, 460)))
  tri((232, 522), (197, 458), (267, 458))
  // 开盖离心管（管缘 y=660，管尖 y=880）
  tube(222, 660, 90, 220, cap: "open", liq: 68, tw: 76)

  // ═════════════ 步骤 2：DNA Extraction ═════════════
  draw.content(P(305, 1126), text(size: 19pt, weight: "bold", fill: INK)[2], anchor: "north-west")
  draw.content(P(360, 1164), text(size: 9.2pt, fill: INK)[DNA], anchor: "north-west")
  draw.content(P(360, 1206), text(size: 9.2pt, fill: INK)[提取], anchor: "north-west")
  // 折线箭头：向下再向右，空心三角头指右
  path(((232, 942), (232, 1073), (510, 1073)))
  tri((548, 1073), (508, 1052), (508, 1094))
  // 提取管 + 扩增管（管缘分别 y=958 / y=956）
  tube(632, 958, 72, 171, cap: "closed", liq: 54, tw: 58)
  tube(1038, 956, 70, 170, cap: "closed", liq: 53, tw: 58)
  // DNA 双链示意（上/下黑色梳齿条）
  draw.rect(P(733, 939), P(953, 947), fill: INK, stroke: none)
  draw.rect(P(733, 1069), P(953, 1077), fill: INK, stroke: none)
  for k in range(0, 11) {
    let x = 737 + k * 20.5
    draw.line(P(x, 947), P(x, 962), stroke: (paint: INK, thickness: 2.4pt))
    draw.line(P(x, 1054), P(x, 1069), stroke: (paint: INK, thickness: 2.4pt))
  }
  // 引物/探针短链：左上珊瑚红斜链、左下珊瑚红横链、右上青色横链、右下青色斜链
  for k in range(0, 4) { draw.line(P(716 + k * 9, 992 - k * 6), P(716 + k * 9, 1004 - k * 6), stroke: (paint: CORAL, thickness: 2.4pt)) }
  for k in range(0, 4) { draw.line(P(742 + k * 16, 1024), P(742 + k * 16, 1038), stroke: (paint: CORAL, thickness: 2.4pt)) }
  for k in range(0, 4) { draw.line(P(876 + k * 14, 984), P(876 + k * 14, 972), stroke: (paint: TEALC, thickness: 2.4pt)) }
  for k in range(0, 4) { draw.line(P(852 + k * 12, 1012 + k * 1), P(848 + k * 12, 1000 + k * 1), stroke: (paint: TEALC, thickness: 2.4pt)) }

  // ═════════════ 步骤 3：eDNA amplification ═════════════
  draw.content(P(674, 1127), text(size: 19pt, weight: "bold", fill: INK)[3], anchor: "north-west")
  draw.content(P(729, 1160), text(size: 9.2pt, fill: INK)[eDNA 扩增], anchor: "north-west")
  draw.content(P(729, 1202), text(size: 9.2pt, fill: INK)[（靶向或非靶向方法）], anchor: "north-west")

  // ═════════════ 步骤 4：DNA Sequencing ═════════════
  draw.content(P(1345, 1128), text(size: 19pt, weight: "bold", fill: INK)[4], anchor: "north-west")
  draw.content(P(1407, 1162), text(size: 9.2pt, fill: INK)[DNA 测序], anchor: "north-west")
  // 测序仪：左侧小面板 + 主机 + 青色显示屏（不规则白峰）+ 旋钮
  draw.rect(P(1358, 760), P(1467, 895), fill: white, stroke: (paint: INK, thickness: 2.6pt))
  draw.line(P(1372, 790), P(1452, 790), stroke: (paint: INK, thickness: 1.8pt))
  draw.rect(P(1373, 830), P(1452, 852), fill: none, stroke: (paint: INK, thickness: 1.8pt))
  draw.rect(P(1467, 697), P(1661, 895), fill: white, stroke: (paint: INK, thickness: 2.6pt))
  draw.rect(P(1522, 742), P(1646, 826), fill: TEALC, stroke: (paint: INK, thickness: 2.2pt))
  let wave = range(0, 61).map(i => {
    let t = i / 60
    let ph = t * 3.0 * 2 * calc.pi
    (1528 + t * 112, 786 - 8 * calc.sin(ph) - 3 * calc.sin(2.7 * ph + 0.5))
  })
  draw.line(..wave.map(p => P(p.at(0), p.at(1))), stroke: (paint: white, thickness: 1.6pt))
  draw.circle(P(1628, 858), radius: 14 * u, fill: white, stroke: (paint: INK, thickness: 2.2pt))
  // 扩增 → 测序 折线箭头（向右再向上，空心三角头指上）
  path(((1133, 1075), (1530, 1075), (1530, 980)))
  tri((1530, 940), (1510, 980), (1550, 980))

  // ═════════════ 步骤 5：Bioinformatics ═════════════
  draw.content(P(1357, 397), text(size: 19pt, weight: "bold", fill: INK)[5], anchor: "north-west")
  draw.content(P(1420, 431), text(size: 9.2pt, fill: INK)[生物信息学], anchor: "north-west")
  // 主机塔（x 1360..1474）+ 显示器（x 1474..1659）
  draw.rect(P(1360, 128), P(1474, 370), fill: white, stroke: (paint: INK, thickness: 2.6pt))
  draw.line(P(1378, 150), P(1432, 150), stroke: (paint: INK, thickness: 1.8pt))
  draw.rect(P(1388, 175), P(1445, 205), fill: none, stroke: (paint: INK, thickness: 1.8pt))
  draw.rect(P(1388, 235), P(1445, 270), fill: none, stroke: (paint: INK, thickness: 1.8pt))
  draw.circle(P(1420, 335), radius: 15 * u, fill: white, stroke: (paint: INK, thickness: 2.2pt))
  draw.rect(P(1474, 170), P(1659, 300), fill: white, stroke: (paint: INK, thickness: 2.6pt))
  draw.rect(P(1487, 182), P(1640, 288), fill: none, stroke: (paint: INK, thickness: 1.8pt))
  draw.rect(P(1524, 202), P(1612, 270), fill: white, stroke: (paint: INK, thickness: 2.0pt))
  draw.rect(P(1524, 202), P(1612, 218), fill: TEALC, stroke: (paint: INK, thickness: 1.6pt))
  draw.circle(P(1532, 210), radius: 2.6 * u, fill: white, stroke: none)
  draw.circle(P(1540, 210), radius: 2.6 * u, fill: white, stroke: none)
  draw.content(P(1531, 232), text(font: "DejaVu Sans Mono", size: 2.8pt, fill: INK)[ATGAGGGCATGCC])
  draw.rect(P(1524, 300), P(1556, 352), fill: white, stroke: (paint: INK, thickness: 2.4pt))
  draw.rect(P(1492, 352), P(1588, 366), fill: white, stroke: (paint: INK, thickness: 2.4pt))
  // 测序仪 → 生物信息学 竖直向上箭头
  path(((1532, 663), (1532, 565)))
  tri((1532, 523), (1511, 565), (1553, 565))
  // 生物信息学 → 鉴定结果 折线箭头（向左再向下，空心三角头指下）
  path(((1326, 316), (963, 316), (963, 405)))
  tri((963, 453), (933, 405), (993, 405))

  // ═════════════ 步骤 6：Taxonomic Identification ═════════════
  draw.content(P(999, 165), text(size: 19pt, weight: "bold", fill: INK)[6], anchor: "north-west")
  draw.content(P(1059, 153), text(size: 9.2pt, fill: INK)[分类], anchor: "north-west")
  draw.content(P(1060, 194), text(size: 9.2pt, fill: INK)[鉴定], anchor: "north-west")
})
