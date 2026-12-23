// =====================================================================
// 图 6.9 —— 计算机辅助分子设计（CAMD）与过程设计的集成优化框架
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_9.png（1040×573 px）
//
// 左栏（绿色 CAMD）：个人资料数据库 → σ-势能面直方图（S1–S6 分段）→
//   GC 型号 → 反应速率 QSPR（log k = Σ a_i S_i）；
// 右侧：工艺流程图（环戊二烯 + 丙烯醛 Diels–Alder 反应，骨架式用
//   typed-smiles）、最佳溶剂（异丙醇，typed-smiles）、成本模型、优化（最大
//   利润）、GC 型号（关键物性）。
// 所有坐标均按原图像素实测（左上原点、y 向下），P(x,y) 换算为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 1040×573，宽 20 cm
#let W = 20
#let u = W / 1040
#let H = 573
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn", cjk-latin-spacing: none)

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u

// 颜色（取自原图像素）
#let c-ink = rgb("#1f1d1e")
#let c-green = rgb("#92d050")
#let c-blue = rgb("#00b0f0")
#let c-yel = rgb("#fdbd29")
#let c-cyan = rgb("#29a9e2")
#let c-egreen = rgb("#89c763")
#let c-cyl = rgb("#6d6e70")
#let c-grid = rgb("#939597")
#let c-red = rgb("#ed1c24")

// ---------------------------------------------------------------------
// 通用构件
// ---------------------------------------------------------------------

// 粗黑箭头（原图的大号“V”形箭头），尖端 (x1,y1)，从 (x0,y0) 出发
#let big-arrow(x0, y0, x1, y1, w: 37, h: 22, sw: 4.8pt) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  draw.line(P(x0, y0), P(x1 - ux * 6, y1 - uy * 6), stroke: sw + c-ink)
  // 两翼（粗 V 头）
  for sgn in (-1, 1) {
    draw.line(
      P(x1, y1),
      P(x1 - ux * h - sgn * uy * w / 2, y1 - uy * h + sgn * ux * w / 2),
      stroke: sw + c-ink,
    )
  }
}

// 曲线粗箭头：二次贝塞尔 (x0,y0) → 控制点 (cx,cy) → (x1,y1)
#let curve-arrow(x0, y0, cx, cy, x1, y1, w: 34, h: 24, steps: 20, sw: 4.6pt) = {
  let pts = ()
  for i in range(steps + 1) {
    let t = i / steps
    let bx = (1 - t) * (1 - t) * x0 + 2 * (1 - t) * t * cx + t * t * x1
    let by = (1 - t) * (1 - t) * y0 + 2 * (1 - t) * t * cy + t * t * y1
    pts.push(P(bx, by))
  }
  draw.line(..pts, stroke: sw + c-ink, join: "round")
  // 末端切线方向
  let tx = x1 - cx
  let ty = y1 - cy
  let n = calc.sqrt(tx * tx + ty * ty)
  let ux = tx / n
  let uy = ty / n
  for sgn in (-1, 1) {
    draw.line(
      P(x1, y1),
      P(x1 - ux * h - sgn * uy * w / 2, y1 - uy * h + sgn * ux * w / 2),
      stroke: sw + c-ink,
    )
  }
}

// 细开放箭头（工艺流程图管线箭头）
#let open-arrow(x0, y0, x1, y1, w: 16, h: 10, st: 1.0pt + c-ink) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  draw.line(P(x0, y0), P(x1 - ux * 1, y1 - uy * 1), stroke: st)
  for sgn in (-1, 1) {
    draw.line(
      P(x1, y1),
      P(x1 - ux * h - sgn * uy * w / 2, y1 - uy * h + sgn * ux * w / 2),
      stroke: st,
    )
  }
}

// 小号实线箭头（成本模型图标间的粗箭头）
#let small-arrow(x0, y0, x1, y1, w: 10, h: 9, sw: 1.6pt) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  draw.line(P(x0, y0), P(x1 - ux * 5, y1 - uy * 5), stroke: sw + c-ink)
  for sgn in (-1, 1) {
    draw.line(
      P(x1, y1),
      P(x1 - ux * h - sgn * uy * w / 2, y1 - uy * h + sgn * ux * w / 2),
      stroke: sw + c-ink,
    )
  }
}

// 顶部圆角填充带（功能区黄色标题带 / 白色标题框）
#let topband(x0, y0, x1, y1, rt, fc) = {
  let pts = ()
  for i in range(0, 9) {
    let a = 180deg + 90deg * i / 8
    pts.push(P(x0 + rt + rt * calc.cos(a), y0 + rt + rt * calc.sin(a)))
  }
  for i in range(0, 9) {
    let a = 270deg + 90deg * i / 8
    pts.push(P(x1 - rt + rt * calc.cos(a), y0 + rt + rt * calc.sin(a)))
  }
  pts.push(P(x1, y1))
  pts.push(P(x0, y1))
  draw.line(..pts, close: true, fill: fc, stroke: none)
}

// 黄色圆角功能区：白底 + 细黄边 + 顶部黄色标题带 + 可选白色标题框
// band: 顶部黄带（含上边框）高度；cut: 白色标题框 (x0, x1) 或 none；
// tx/ty: 标题文字中心；size: 标题字号
#let ybox(x0, y0, x1, y1, title, band: 28, cut: none, tx: 0, ty: 0, size: 10pt) = {
  let r = 8
  draw.rect(P(x0 + 1.5, y0 + 1.5), P(x1 - 1.5, y1 - 1.5), radius: L(r), fill: white, stroke: 1.6pt + c-yel)
  topband(x0 + 1.5, y0 + 1.5, x1 - 1.5, y0 + band, r, c-yel)
  if cut != none {
    topband(cut.at(0), y0 + 2.5, cut.at(1), y0 + band, 2, white)
  }
  draw.content(P(tx, ty), anchor: "center", text(size: size, fill: c-ink, title))
}

// 实心黄色圆角框（o-个人资料 GC 型号 / 优化）
#let sbox(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: L(9), fill: c-yel, stroke: none)
}

// 椭圆（36 段折线近似；CeTZ 0.5.3 无 draw.ellipse），rot 为像素坐标系旋转角
#let oval(cx, cy, rx, ry, fill-c: none, stroke-c: none, rot: 0deg) = {
  let pts = ()
  for i in range(40) {
    let a = 360deg * i / 40
    let dx = rx * calc.cos(a)
    let dy = ry * calc.sin(a)
    let ca = calc.cos(rot)
    let sa = calc.sin(rot)
    pts.push(P(cx + dx * ca - dy * sa, cy + dx * sa + dy * ca))
  }
  draw.line(..pts, close: true, fill: fill-c, stroke: stroke-c)
}

// 圆柱带（数据库图标的一段弧面）：上、下边界均为下凸椭圆弧
#let cylband(cx, uy, ly, rx, ry) = {
  let pts = ()
  pts.push(P(cx - rx, uy))
  pts.push(P(cx - rx, ly))
  for i in range(1, 24) {
    let t = 180deg - 180deg * i / 24
    pts.push(P(cx + rx * calc.cos(t), ly + ry * calc.sin(t)))
  }
  pts.push(P(cx + rx, ly))
  pts.push(P(cx + rx, uy))
  for i in range(1, 24) {
    let t = 180deg * i / 24
    pts.push(P(cx + rx * calc.cos(t), uy + ry * calc.sin(t)))
  }
  draw.line(..pts, close: true, fill: c-cyl, stroke: none)
}

// 灰色数据库圆柱：ycap 顶部椭圆中心；slabs 为各弧面 (上弧中心, 下弧中心)；
// dots 为弧面右侧的白色指示点
#let cylinder(cx, ycap, rx, ry, slabs, dots) = {
  oval(cx, ycap, rx, ry, fill-c: c-cyl)
  for (uy, ly) in slabs {
    cylband(cx, uy, ly, rx, ry)
  }
  for (dx, dy) in dots {
    draw.circle(P(dx, dy), radius: L(2.1), fill: white, stroke: none)
  }
}

// 六边形（供成本模型分子图标使用，顶点带白色原子圈）
#let hexagon(cx, cy, r, sw) = {
  let pts = ()
  for i in range(6) {
    let a = 60deg * i + 30deg
    pts.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts, close: true, stroke: sw + c-ink)
  for i in range(6) {
    let a = 60deg * i + 30deg
    draw.circle(P(cx + r * calc.cos(a), cy - r * calc.sin(a)), radius: L(1.8), fill: white, stroke: sw + c-ink)
  }
}

// 绿色椭圆（GC 型号中的官能团标签）
#let egreen(cx, cy, rx, ry, label, rot: 0deg, size: 9.5pt) = {
  oval(cx, cy, rx, ry, fill-c: c-egreen, rot: rot)
  draw.content(P(cx, cy), anchor: "center", text(size: size, fill: c-ink, rotate(rot, reflow: true, label)))
}

// typed-smiles 骨架式：以 bond-px 像素为键长，原点 (cx, cy) 为分子布局中心
// 说明：draw.scale 只缩放坐标，字号/键宽按原值直接给出（否则会被放大）
#let mol(smiles, cx, cy, bond-px, font-pt: 9pt, rot: 0deg, mir: none, sw: 0.85pt, extra: (:)) = {
  let s = bond-px * u
  draw.scale(s, origin: P(cx, cy))
  smiles-cetz(
    smiles,
    origin: P(cx, cy),
    color: false,
    font-size: font-pt,
    bond-stroke: sw,
    rotation: rot,
    mirror: mir,
    ..extra,
  )
  draw.set-transform(none)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1040, H), fill: white, stroke: none)

  // ===================================================================
  // 一、两大功能区外框与标题页签
  // ===================================================================
  draw.rect(P(12, 13), P(511, 559), radius: L(12), fill: none, stroke: 3.2pt + c-green)
  draw.rect(P(12, 13), P(200, 73), radius: L(10), fill: c-green, stroke: none)
  draw.rect(P(12, 55), P(200, 73), fill: c-green, stroke: none)
  draw.content(P(106, 44), anchor: "center", text(size: 13pt, weight: "bold", fill: c-ink)[CAMD])

  draw.rect(P(528, 13), P(1027, 560), radius: L(12), fill: none, stroke: 3.2pt + c-blue)
  draw.rect(P(528, 13), P(716, 73), radius: L(10), fill: c-blue, stroke: none)
  draw.rect(P(528, 55), P(716, 73), fill: c-blue, stroke: none)
  draw.content(P(586, 50), anchor: "center", text(size: 15pt, weight: "bold", fill: c-ink)[过程设计])

  // ===================================================================
  // 二、CAMD 左栏：数据库 → 直方图 → GC 型号 → QSPR
  // ===================================================================
  // 数据库 1（个人资料）：顶部椭圆中心 y=104，三个弧面与 3 个白点
  cylinder(97, 104, 35, 9.5, ((110, 129), (135, 155), (161, 180)), ((122.5, 126), (122.5, 151.5), (122.5, 176.5)))
  // 文字左对齐（原图两行左缘约 x=61–64）
  draw.content(P(62, 210.5), anchor: "west", text(size: 8pt, fill: c-ink)[o-个人资料])
  draw.content(P(61, 232.5), anchor: "west", text(size: 8pt, fill: c-ink)[数据库])
  // 数据库 → 直方图 的拱形粗箭头
  curve-arrow(132, 95, 162, 64, 203, 121, w: 38, h: 30, sw: 4.2pt)

  // ---- σ-势能面直方图（211,133)-(482,339)，y=0..14，x=-0.03..0.03 ----
  let gx0 = 211.0
  let gx1 = 482.0
  let gy0 = 133.0
  let gy1 = 339.0
  // y 映射：0 → 329.5，14 → 135.5（线性）
  let GY(v) = 329.5 - v * 13.86
  // 水平网格（2,4,...,14，原图为中灰 1.5–2 px）
  for k in range(1, 8) {
    draw.line(P(gx0, GY(2 * k)), P(gx1, GY(2 * k)), stroke: 1.0pt + c-grid)
  }
  // 分段竖向虚线 S1–S6 边界（原图为深色 2 px、约 16 px 实 / 8 px 空）
  for xd in (274, 305, 346, 387, 419) {
    for k in range(9) {
      draw.line(P(xd, 132 + 24 * k), P(xd, 148 + 24 * k), stroke: 1.05pt + c-ink)
    }
  }
  // 曲线下方灰色填充 + 青色折线（由原图逐点量取）
  let prof = (
    (211, 0.11), (298, 0.11), (303, 0.6), (308, 1.12), (311, 2.99), (314, 5.59),
    (317, 8.26), (320, 10.28), (323, 10.5), (326, 10.28), (329, 9.7), (332, 10.21),
    (335, 12.23), (338, 13.6), (341, 13.24), (344, 12.23), (347, 7.9), (350, 5.3),
    (353, 3.14), (356, 2.13), (359, 1.62), (362, 1.19), (365, 0.83), (368, 0.9),
    (371, 1.12), (374, 1.05), (377, 0.9), (380, 0.61), (383, 0.61), (386, 0.83),
    (389, 0.97), (392, 1.05), (395, 1.12), (398, 1.48), (401, 2.27), (404, 3.14),
    (407, 3.79), (410, 3.72), (413, 3.43), (416, 2.78), (419, 1.9), (422, 1.33),
    (425, 0.69), (428, 0.25), (431, 0.11), (482, 0.11),
  )
  // 填充多边形
  let fill-pts = (P(gx0, GY(0.11)),)
  for (x, v) in prof { fill-pts.push(P(x, GY(v))) }
  fill-pts.push(P(gx1, GY(0.11)))
  draw.line(..fill-pts, close: true, fill: rgb("#dfe3e6"), stroke: none)
  // 曲线
  let line-pts = ()
  for (x, v) in prof { line-pts.push(P(x, GY(v))) }
  draw.line(..line-pts, stroke: 1.6pt + c-cyan, join: "round")

  // 坐标框
  draw.rect(P(gx0, gy0), P(gx1, gy1), fill: none, stroke: 1.0pt + c-ink)
  // y 轴刻度与标签（0..14，9 pt，右缘约 x=205）
  for k in range(8) {
    let v = 2 * k
    let y = GY(v)
    draw.line(P(gx0, y), P(gx0 - 4, y), stroke: 0.9pt + c-ink)
    draw.content(P(gx0 - 6, y), anchor: "east", text(size: 9pt, fill: c-ink, str(v)))
  }
  // x 轴刻度与标签（-0.03..0.03，刻度 x 按原图实测）
  let xt = ((-0.03, 223, 219.5), (-0.02, 264, 262.5), (-0.01, 305, 304.5), (0, 346.5, 348), (0.01, 387.5, 387.5), (0.02, 428.5, 428.5), (0.03, 469.5, 471))
  for (v, x, lx) in xt {
    draw.line(P(x, gy1), P(x, gy1 + 4), stroke: 0.9pt + c-ink)
    let lab = if v == 0 { "0.00" } else { str(v) }
    draw.content(P(lx, 350.5), anchor: "center", text(size: 9pt, fill: c-ink, lab))
  }
  // 轴标题（9 pt）
  draw.content(P(178, 237), anchor: "center", text(size: 9pt, fill: c-ink, rotate(-90deg, reflow: true)[p(σ)]))
  draw.content(P(349, 369.5), anchor: "center", text(size: 9pt, fill: c-ink)[σ [e/Å²]])
  // 分段标记 S1–S6（原图 S 约 9.5 pt，下标约 8 pt 并下沉）
  let slabel(cx, cy, idx) = {
    draw.content(P(cx, cy), anchor: "center", text(size: 9.5pt, fill: c-ink)[S#text(size: 8pt, baseline: -2pt)[#idx]])
  }
  slabel(253, 315, [1])
  slabel(287, 315, [2])
  slabel(319, 150, [3])
  slabel(365, 288, [4])
  slabel(401.5, 262, [5])
  slabel(446, 315, [6])

  // 实心黄框：o-个人资料 GC 型号
  sbox(24, 289, 163, 342)
  draw.content(P(96, 306), anchor: "center", text(size: 9pt, fill: c-ink)[o-个人资料])
  draw.content(P(82, 330.5), anchor: "center", text(size: 9.5pt, fill: c-ink)[GC 型号])
  // GC 型号 → QSPR 的粗弧形箭头（原图箭身很粗，指向 QSPR 左上角）
  curve-arrow(134, 344, 139, 388, 193, 406, w: 27, h: 24, sw: 4.6pt)

  // 数据库 2（实验反应速率）：顶部椭圆中心 y=415，两个弧面与 2 个白点
  cylinder(97, 415, 35, 10, ((421, 441), (447, 465)), ((122.5, 437.5), (122.5, 463)))
  // 原图第一行“實驗”较大（约 9 pt），第二行“反应速率”较小（约 7 pt），均左对齐
  draw.content(P(46, 520), anchor: "west", text(size: 9pt, fill: c-ink)[實驗])
  draw.content(P(45, 540), anchor: "west", text(size: 7pt, fill: c-ink)[反应速率])
  big-arrow(131, 461, 197, 470, w: 34, h: 24)

  // ---- 反应速率 QSPR 框（顶部为实心黄带，标题直接印在黄带上） ----
  ybox(204, 396, 466, 525, [反应速率QSPR], band: 34, tx: 305.5, ty: 418, size: 9pt)
  draw.content(P(285, 478), anchor: "center", text(size: 14pt, fill: c-ink)[log(k) =])
  draw.content(P(355.5, 477), anchor: "center", text(size: 27pt, fill: c-ink)[∑])
  draw.content(P(357.5, 443.5), anchor: "center", text(size: 8pt, fill: c-ink)[6])
  draw.content(P(357, 510), anchor: "center", text(size: 8pt, fill: c-ink)[i=1])
  draw.content(P(400.5, 478), anchor: "center", text(size: 14pt, fill: c-ink)[a#sub[i] S#sub[i]])

  // QSPR → 优化（最大利润）的粗箭头
  curve-arrow(467, 507, 528, 513, 592, 502, w: 32, h: 30, sw: 4.6pt)
  draw.content(P(505, 490), anchor: "center", text(size: 8pt, weight: "bold", fill: c-ink)[最大 k])

  // ===================================================================
  // 三、过程设计（右栏）
  // ===================================================================
  // ---- 工艺流程图 ----
  ybox(536, 90, 823, 291, [工艺流程图], band: 28, cut: (596, 765), tx: 644.5, ty: 109, size: 10pt)
  let pfd = 1.05pt + c-ink
  // 反应器：顶半球 + 直壁 + 底弧的胶囊形釜体（x 592.5–633.5, y 184.5–240）
  let vpts = ()
  for i in range(0, 17) {
    let a = 180deg + 180deg * i / 16
    vpts.push(P(613 + 20.5 * calc.cos(a), 205 + 20.5 * calc.sin(a)))
  }
  vpts.push(P(633.5, 228))
  for i in range(1, 13) {
    let a = 180deg * i / 12
    vpts.push(P(613 + 20.5 * calc.cos(a), 228 + 12 * calc.sin(a)))
  }
  draw.line(..vpts, close: true, fill: white, stroke: pfd)
  // 夹套（外 U 形，x=590 / 636，底部弧至 y≈242）
  let jpts = (P(590, 211), P(590, 226))
  for i in range(0, 13) {
    let a = 180deg - 180deg * i / 12
    jpts.push(P(613 + 23 * calc.cos(a), 226 + 16 * calc.sin(a)))
  }
  jpts.push(P(636, 226))
  jpts.push(P(636, 211))
  draw.line(..jpts, stroke: pfd)
  // 顶置电机与搅拌轴
  draw.rect(P(607, 148), P(619, 159), radius: L(1.5), fill: white, stroke: pfd)
  draw.line(P(607, 152.5), P(619, 152.5), stroke: 0.8pt + c-ink)
  draw.line(P(607, 155.5), P(619, 155.5), stroke: 0.8pt + c-ink)
  draw.line(P(613, 159), P(613, 220), stroke: pfd)
  // 搅拌桨（U 形）
  draw.line(P(603, 211), P(603, 219), P(623, 219), P(623, 211), stroke: pfd, join: "round")
  // 进料管线（自左边界，y=209）带右向箭头
  open-arrow(545, 209, 590, 209, w: 13, h: 8, st: pfd)
  // 反应器 → 换热器
  open-arrow(634, 209, 681, 209, w: 16, h: 9, st: pfd)
  // 换热器（圆 + 内部折线）
  draw.circle(P(692.5, 209.5), radius: L(13.5), fill: white, stroke: pfd)
  draw.line(P(684, 214), P(688, 204), P(692.5, 214), P(697, 204), P(701, 214), stroke: 1.0pt + c-ink)
  // 换热器 → 精馏塔
  open-arrow(706, 209, 746, 209, w: 16, h: 9, st: pfd)
  // 精馏塔（x 747–767, y 159–259，内 14 层塔板）
  draw.rect(P(747, 159), P(767, 259), radius: L(5), fill: white, stroke: pfd)
  for k in range(14) {
    let yy = 173 + k * 5.67
    draw.line(P(748.5, yy), P(765.5, yy), stroke: 0.7pt + c-ink)
  }
  // 塔顶蒸气 → 冷凝器（x=757 向上后右向箭头进入冷凝器）
  draw.line(P(757, 159), P(757, 148), stroke: pfd)
  draw.line(P(757, 148), P(765, 148), stroke: pfd)
  draw.line(P(772, 148), P(766, 143), stroke: pfd)
  draw.line(P(772, 148), P(766, 153), stroke: pfd)
  // 冷凝器（圆心 787,147.5，r=10），斜穿箭头指向右上
  draw.circle(P(787, 147.5), radius: L(10), fill: white, stroke: pfd)
  let dcx = 0.7071
  draw.line(P(778, 156.5), P(796, 138.5), stroke: pfd)
  draw.line(P(800, 134.5), P(793.4, 136.4), stroke: pfd)
  draw.line(P(800, 134.5), P(798.1, 141.2), stroke: pfd)
  // 冷凝液下箭头（进入回流线 y=167）
  draw.line(P(787, 157.5), P(787, 161), stroke: pfd)
  draw.line(P(787, 165.5), P(782, 159.8), stroke: pfd)
  draw.line(P(787, 165.5), P(792, 159.8), stroke: pfd)
  // 顶部大循环：y=127 自 x=562 至 811 → 下至 y=167 → 左行回流至塔顶
  draw.line(P(562, 127), P(811, 127), P(811, 167), P(767, 167), stroke: pfd, join: "round")
  draw.line(P(767, 167), P(773.5, 162.2), stroke: pfd)
  draw.line(P(767, 167), P(773.5, 171.8), stroke: pfd)
  // 循环自 (562,127) 下行至进料管线（y=209），带下向箭头
  draw.line(P(562, 127), P(562, 204.5), stroke: pfd)
  draw.line(P(562, 209), P(557, 203), stroke: pfd)
  draw.line(P(562, 209), P(567, 203), stroke: pfd)
  // 塔底出口 → 再沸器
  draw.line(P(757, 259), P(757, 268), P(772, 268), stroke: pfd, join: "round")
  draw.circle(P(782.5, 268.5), radius: L(9.7), fill: white, stroke: pfd)
  // 再沸器斜穿箭头指向右上
  draw.line(P(774, 277), P(789.5, 262), stroke: pfd)
  draw.line(P(793, 258.5), P(786.5, 260.2), stroke: pfd)
  draw.line(P(793, 258.5), P(791.6, 265.2), stroke: pfd)
  // 再沸器 → 塔底回流（y=251）
  draw.line(P(782.5, 258.8), P(782.5, 251), P(767, 251), stroke: pfd, join: "round")
  draw.line(P(767, 251), P(773, 246.4), stroke: pfd)
  draw.line(P(767, 251), P(773, 255.6), stroke: pfd)
  // 塔底产品（右向）
  open-arrow(792, 268, 813, 268, w: 14, h: 8, st: pfd)

  // 底部反应式：环戊二烯 + 丙烯醛 → 降冰片烯甲醛（typed-smiles 骨架式）
  mol("C1=CCC=C1", 571.5, 259.5, 12.2, rot: 216deg, sw: 0.9pt)
  draw.content(P(593, 260), anchor: "center", text(size: 10pt, fill: c-ink)[+])
  mol("O=CC=C", 618.3, 257.7, 15.2, font-pt: 9.5pt, rot: 11deg, mir: "vertical", sw: 0.9pt)
  draw.line(P(642, 261), P(654, 261), stroke: 1.0pt + c-ink)
  draw.line(P(662, 261), P(655, 255.6), stroke: 1.0pt + c-ink)
  draw.line(P(662, 261), P(655, 266.4), stroke: 1.0pt + c-ink)
  mol("O=CC1CC2C=CC1C2", 692, 260, 13.3, font-pt: 9.5pt, rot: 130deg, mir: "vertical", sw: 0.9pt)

  // ---- 最佳溶剂 ----
  ybox(827, 90, 1019, 291, [最佳溶剂], band: 28, cut: (846, 1002), tx: 880, ty: 108.5, size: 9pt)
  // 异丙醇（typed-smiles）：OH 朝上，两个甲基朝下两侧；原图中心碳标注“C”
  mol("C(C)(C)O", 922.5, 180.5, 36, font-pt: 12pt, rot: 65deg, sw: 1.2pt, extra: (show-h: (1, 2)))
  draw.rect(P(914, 172), P(931, 189), fill: white, stroke: none)
  draw.content(P(922.5, 180.5), anchor: "center", text(size: 10.5pt, fill: c-ink)[C])
  draw.content(P(924, 224), anchor: "center", text(size: 9.4pt, fill: c-ink)[Isopropanol])
  draw.content(P(908, 262), anchor: "center", text(size: 9.2pt, fill: c-ink)[>利润+22.6%])

  // ---- 工艺流程图 → 成本模型 → 优化 ----
  big-arrow(671, 292, 671, 330, w: 37, h: 22)
  ybox(590, 333, 751, 423, [成本模型], band: 29, cut: (619, 724), tx: 655.5, ty: 353, size: 10pt)

  // 成本模型内部图标：火焰、油桶、4 个指向钞票的箭头、钞票、输电塔、分子
  // 火焰（实心）
  let flame = (
    (612, 388), (608.5, 387), (605.5, 384), (604, 380), (604.5, 376), (606.5, 372.5),
    (608.5, 375), (609.5, 371), (611, 367), (613, 365), (615, 366.5), (617.5, 370),
    (619, 375), (619.5, 380), (618, 384.5), (615, 387.5),
  )
  let fpts = ()
  for (fx, fy) in flame { fpts.push(P(fx, fy)) }
  draw.line(..fpts, close: true, fill: c-ink, stroke: none)
  // 油桶（带 X 交叉）
  oval(611, 395.5, 7, 2.5, fill-c: white, stroke-c: 1.0pt + c-ink)
  draw.line(P(604, 395.5), P(604, 412), stroke: 1.0pt + c-ink)
  draw.line(P(618, 395.5), P(618, 412), stroke: 1.0pt + c-ink)
  let bpts = ()
  for i in range(0, 13) {
    let a = 180deg * i / 12
    bpts.push(P(611 + 7 * calc.cos(a), 412 + 3 * calc.sin(a)))
  }
  draw.line(..bpts, stroke: 1.0pt + c-ink)
  draw.line(P(604, 399), P(618, 399), stroke: 0.9pt + c-ink)
  draw.line(P(604, 408.5), P(618, 408.5), stroke: 0.9pt + c-ink)
  draw.line(P(605, 400), P(617, 409.5), stroke: 0.9pt + c-ink)
  draw.line(P(617, 400), P(605, 409.5), stroke: 0.9pt + c-ink)
  // 四个指向钞票的粗箭头（左上 / 左下 / 右上 / 右下）
  small-arrow(629, 387.5, 645, 374.5, w: 10, h: 9, sw: 1.8pt)
  small-arrow(629, 410, 645, 397, w: 10, h: 9, sw: 1.8pt)
  small-arrow(714, 375, 698, 388, w: 10, h: 9, sw: 1.8pt)
  small-arrow(714, 410, 698, 397, w: 10, h: 9, sw: 1.8pt)
  // 钞票（前票 + 后票斜边）
  draw.line(P(657, 386), P(688, 379), P(691, 385), P(660, 392), close: true, fill: white, stroke: 0.8pt + c-ink)
  draw.rect(P(651, 387), P(691, 404), radius: L(2), fill: white, stroke: 1.1pt + c-ink)
  draw.rect(P(654, 390), P(688, 401), radius: L(1), fill: none, stroke: 0.8pt + c-ink)
  draw.content(P(661, 395.5), anchor: "center", text(size: 7pt, fill: c-ink)[\$])
  oval(671, 395.5, 3.4, 3.6, fill-c: c-ink)
  draw.content(P(681, 395.5), anchor: "center", text(size: 7pt, fill: c-ink)[\$])
  // 输电塔
  draw.line(P(732, 367), P(724, 388), stroke: 1.1pt + c-ink)
  draw.line(P(732, 367), P(740, 388), stroke: 1.1pt + c-ink)
  draw.line(P(732, 367), P(732, 382), stroke: 0.9pt + c-ink)
  draw.line(P(725, 371.5), P(739, 371.5), stroke: 1.0pt + c-ink)
  draw.line(P(723.5, 376.5), P(740.5, 376.5), stroke: 1.0pt + c-ink)
  draw.line(P(724.5, 381.5), P(739.5, 381.5), stroke: 1.0pt + c-ink)
  draw.line(P(729.5, 371.5), P(734.5, 376.5), stroke: 0.8pt + c-ink)
  draw.line(P(734.5, 371.5), P(729.5, 376.5), stroke: 0.8pt + c-ink)
  draw.line(P(728, 376.5), P(731, 381.5), stroke: 0.8pt + c-ink)
  draw.line(P(736, 376.5), P(733, 381.5), stroke: 0.8pt + c-ink)
  // 分子（六元环 + 顶点原子圈 + 两根外伸键）
  draw.line(P(726, 399.5), P(721.5, 396.5), stroke: 1.0pt + c-ink)
  draw.line(P(726.5, 411), P(723, 413.5), stroke: 1.0pt + c-ink)
  draw.line(P(732.5, 412.5), P(732.5, 417), stroke: 1.0pt + c-ink)
  hexagon(732.5, 405, 7, 1.0pt)

  // 成本模型 → 优化
  big-arrow(671, 424, 671, 452, w: 34, h: 22)

  // 优化（实心黄框）
  sbox(592, 454, 752, 523)
  draw.content(P(640, 479), anchor: "center", text(size: 10pt, weight: "bold", fill: c-ink)[优化])
  draw.content(P(663, 506), anchor: "center", text(size: 12pt, weight: "bold", fill: c-ink)[最大利润])

  // 优化 → 最佳溶剂（原图大弧形粗箭头自优化左上上行至最佳溶剂下方）
  curve-arrow(748, 453, 795, 360, 842, 327, w: 36, h: 28, sw: 4.8pt)

  // ---- GC 型号 ----
  ybox(789, 417, 1019, 548, [GC 型号], band: 26, cut: (855, 956), tx: 886, ty: 436, size: 9pt)
  // 5 个绿色官能团椭圆（带倾角，与椭圆同向倾斜的文字）
  egreen(814.5, 464.5, 17.5, 11.8, [CH#sub[3]], rot: -10deg)
  egreen(875, 465.5, 17, 11.8, [CH#sub[2]], rot: -16deg)
  egreen(832.5, 494.5, 32, 11.8, [HC=CH], rot: -5deg)
  egreen(871, 525, 24.5, 13.5, [HC=O], rot: -24deg)
  egreen(817.5, 528.5, 18, 11, [OH], rot: -4deg)
  // 红色小圆点（椭圆端点）
  for (rx, ry) in ((879.5, 453.5), (818.2, 476.6), (870.8, 476.8), (865.7, 488.9), (798.1, 500), (865.2, 536.2), (817, 541)) {
    draw.circle(P(rx, ry), radius: L(2.1), fill: c-red, stroke: none)
  }
  // 扇形箭头（自物性清单左侧一点扇出，指向 4 行物性）
  for (tx, ty) in ((937, 459), (937, 484), (937, 507), (937, 528)) {
    small-arrow(903, 492, tx, ty, w: 11, h: 9, sw: 1.7pt)
  }
  // 右侧物性文字
  draw.content(P(943, 458), anchor: "west", text(size: 9.5pt, fill: c-ink)[T#sub[关键] p#sub[关键]])
  draw.content(P(943, 484), anchor: "west", text(size: 9.5pt, fill: c-ink)[T#sub[毒危] V#sub[liq]])
  draw.content(P(943, 507), anchor: "west", text(size: 9.5pt, fill: c-ink)[H#sub[vap], C#sub[p]])
  draw.content(P(943, 532), anchor: "west", text(size: 9.5pt, fill: c-ink)[Y#sub[i]])

  // GC 型号 → 优化（粗箭头向左）
  big-arrow(789, 498, 753, 498, w: 34, h: 22)
})
