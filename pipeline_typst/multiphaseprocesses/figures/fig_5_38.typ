// =====================================================================
// 图 5.37 —— EPF 方法中对多个阶段的考虑（a 多阶段流体单元；b 两阶段耦合）
//            以及底部两张变量分布 / 期望-方差关系示意
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_38.png（755×998 px）
//
// 分图 a：橙色“服务 B 相”、灰色“B 相”、蓝色核心区域；
//         标注 j、j̃、w_t、τ、f_v、g 等量及所属空间 α ∈ SPC\SPC^(b)、β ∈ SPC^(b)；
// 分图 b：上阶段 (a)（橙 + 蓝）与下阶段 (b)（灰 + 蓝）通过 j^(a,b)、q^(a,b) 耦合；
// 底部两图：左为 p_o(o∣D)、h(θ,D)、ρ_e(θ) 曲线及 O1/O2/O0、θ1/θ0/θ2 分位；
//            右为 E(o) 与 Var(o) 的关系曲线。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 755 : 998，宽 15 cm
#let u = 15 / 755
#set page(width: 15cm, height: 998 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-ink  = rgb("#1A1A1A")
#let c-orange = rgb("#FDBE3B") // 服务 B 相 / 阶段 (a)
#let c-gray = rgb("#B5B6B8") // B 相 / 阶段 (b)
#let c-blue = rgb("#22B4E8") // 核心区
#let c-cyan = rgb("#39B6D6") // 斜分隔线

#let thin = stroke(paint: c-ink, thickness: 0.9pt)
#let curve-st = stroke(paint: c-ink, thickness: 1.2pt, join: "round")

// 文字（默认居中）
#let T(x, y, body, sz: 8.5pt, anchor: "center", style: "normal") = {
  draw.content(P(x, y), text(size: sz, style: style, fill: c-ink, body), anchor: anchor)
}

// 箭头（线式）：从 a 到 b
#let arrow(a, b, st: thin, hl: 9, hw: 4) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / len, dy / len)
  let (px, py) = (-uy, ux)
  draw.line(
    P(b.at(0) - ux * hl + px * hw, b.at(1) - uy * hl + py * hw),
    P(b.at(0), b.at(1)),
    P(b.at(0) - ux * hl - px * hw, b.at(1) - uy * hl - py * hw),
    stroke: st,
  )
}

// 闭合曲线（平滑多边形近似）：用若干控制点画闭合折线
#let blob(pts, fill: none, st: thin) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: st)
}

// 三次贝塞尔采样
#let bez(a, b, c, d, n: 24) = {
  let pts = ()
  for i in range(0, n + 1) {
    let t = i / n
    let mt = 1 - t
    pts.push((
      mt * mt * mt * a.at(0) + 3 * mt * mt * t * b.at(0) + 3 * mt * t * t * c.at(0) + t * t * t * d.at(0),
      mt * mt * mt * a.at(1) + 3 * mt * mt * t * b.at(1) + 3 * mt * t * t * c.at(1) + t * t * t * d.at(1),
    ))
  }
  pts
}

// 分图编号
#let panel-tag(x, y, body) = {
  draw.circle(P(x, y), radius: 14 * u, stroke: stroke(paint: c-ink, thickness: 1.4pt), fill: white)
  draw.content(P(x, y), text(size: 11pt, style: "italic", weight: "bold", fill: c-ink, body), anchor: "center")
}

#canvas({
  // ===================================================================
  // 分图 a：多阶段流体单元（橙色外包 + 灰相 + 蓝色核心）
  // ===================================================================
  panel-tag(24, 28, [a])

  // 橙色区域（服务 B 相）：近似圆形/椭圆的多边形
  blob(((40, 75), (90, 62), (150, 68), (220, 85), (290, 110), (350, 150), (395, 210), (412, 250), (400, 290), (360, 310), (300, 318), (250, 312), (200, 290), (160, 260), (125, 215), (90, 170), (60, 130), (45, 100)), fill: c-orange, st: stroke(paint: c-cyan, thickness: 1.4pt))
  // 灰色 B 相
  blob(((165, 150), (200, 143), (240, 150), (280, 160), (310, 180), (330, 205), (348, 235), (350, 255), (330, 265), (300, 262), (270, 250), (240, 250), (210, 245), (190, 230), (175, 205), (165, 180)), fill: c-gray, st: thin)
  // 蓝色核心区
  blob(((230, 130), (260, 128), (290, 136), (300, 155), (298, 172), (280, 180), (255, 178), (235, 170), (228, 152)), fill: c-blue, st: thin)

  // 两条青色斜分隔线
  draw.line(P(35, 15), P(318, 196), stroke: stroke(paint: c-cyan, thickness: 1.6pt))
  draw.line(P(305, 352), P(525, 95), stroke: stroke(paint: c-cyan, thickness: 1.6pt))

  // 标注与箭头
  T(196, 30, sz: 9pt)[#math.equation(block: false, $tilde(j)_(A,alpha)$)]
  T(198, 56, sz: 9pt)[α ∈ SPC ∖ SPC#super[(b)]]
  T(82, 100, sz: 9pt)[服务]
  T(82, 124, sz: 9pt)[B相]
  T(270, 88, sz: 9pt)[#math.equation(block: false, $tilde(j)_A$)]
  T(320, 102, sz: 9pt)[w#sub[t]]
  T(372, 108, sz: 9pt)[τ#sub[A]]
  arrow((200, 62), (245, 122), st: thin)
  arrow((265, 100), (255, 122), st: thin)
  arrow((318, 115), (275, 135), st: thin)
  arrow((370, 120), (300, 148), st: thin)
  T(168, 160, sz: 9pt)[g]
  T(262, 168, sz: 8pt)[τ#sub[v]]
  T(302, 194, sz: 9pt)[#math.equation(block: false, $tilde(j)_(A,beta)$)]
  T(268, 220, sz: 9pt)[β ∈ SPC#super[(b)]]
  T(268, 205, sz: 9pt)[f#sub[v]]
  // 内部短箭头：蓝色区内的 τ_v 剪头、向下的 f_v 箭头
  arrow((262, 142), (285, 165), st: thin, hl: 7, hw: 3)
  arrow((268, 188), (268, 215), st: thin, hl: 8, hw: 3.5)
  arrow((310, 185), (322, 208), st: thin, hl: 8, hw: 3.5)

  // ===================================================================
  // 分图 b：上、下两阶段及其耦合
  // ===================================================================
  panel-tag(548, 140, [b])

  // 阶段 (a)：橙色 + 蓝色核心
  blob(((448, 250), (462, 222), (490, 200), (525, 190), (560, 196), (590, 215), (610, 245), (618, 275), (610, 300), (585, 315), (550, 318), (515, 310), (480, 295), (458, 275)), fill: c-orange, st: stroke(paint: c-cyan, thickness: 1.2pt))
  blob(((528, 220), (550, 214), (578, 220), (596, 236), (600, 256), (590, 270), (565, 274), (540, 268), (525, 250), (522, 234)), fill: c-blue, st: thin)

  // 阶段 (b)：灰色 + 蓝色核心
  blob(((660, 372), (675, 358), (700, 350), (730, 355), (743, 372), (749, 395), (752, 425), (746, 455), (733, 472), (710, 480), (685, 475), (668, 458), (658, 430), (655, 400)), fill: c-gray, st: thin)
  blob(((700, 392), (720, 388), (736, 396), (743, 412), (741, 430), (730, 442), (712, 444), (698, 430), (692, 414), (694, 400)), fill: c-blue, st: thin)

  // 耦合双箭头（斜向 ⇄）
  arrow((538, 350), (594, 392), st: stroke(paint: c-ink, thickness: 2pt), hl: 10, hw: 5)
  arrow((548, 342), (604, 384), st: stroke(paint: c-ink, thickness: 2pt), hl: 10, hw: 5)
  T(468, 205, sz: 8.5pt)[#math.equation(block: false, $tilde(j)_(A,alpha)^((a))$)]
  T(442, 230, sz: 8.5pt)[α ∈ SPC#super[(a)]]
  T(560, 202, sz: 8.5pt)[#math.equation(block: false, $tilde(j)_A^((a))$)]
  T(608, 188, sz: 8.5pt)[w#sub[t]#super[(a)]]
  T(646, 214, sz: 8.5pt)[τ#sub[A]#super[(a)]]
  T(558, 290, sz: 8.5pt)[f#sub[v]#super[(a)]]
  T(626, 276, sz: 9pt)[g#super[(a)]]
  T(575, 345, sz: 8.5pt)[#math.equation(block: false, $tilde(j)^((a,b))$)]
  T(572, 382, sz: 8.5pt)[q#super[(a,b)]]
  T(692, 330, sz: 8.5pt)[w#sub[t]#super[(b)]]
  T(738, 350, sz: 8.5pt)[τ#sub[A]#super[(b)]]
  T(710, 406, sz: 8.5pt)[#math.equation(block: false, $tilde(j)_A^((b))$)]
  T(720, 436, sz: 8.5pt)[τ#sub[v]#super[(b)]]
  T(716, 470, sz: 8.5pt)[#math.equation(block: false, $tilde(j)_(A,beta)^((b))$)]
  T(722, 495, sz: 8.5pt)[β ∈ SPC#super[(b)]]
  T(688, 452, sz: 8.5pt)[f#sub[v]#super[(b)]]
  T(600, 436, sz: 9pt)[g#super[(b)]]
  // 各输入箭头（j̃, w, τ, q 等）
  arrow((500, 208), (530, 224), st: thin, hl: 8, hw: 3)
  arrow((600, 200), (588, 216), st: thin, hl: 8, hw: 3)
  arrow((640, 220), (604, 234), st: thin, hl: 8, hw: 3)
  arrow((478, 242), (512, 244), st: thin, hl: 8, hw: 3)
  arrow((655, 360), (680, 366), st: thin, hl: 8, hw: 3)
  arrow((728, 336), (732, 354), st: thin, hl: 8, hw: 3)
  arrow((752, 360), (738, 378), st: thin, hl: 8, hw: 3)
  arrow((734, 400), (738, 416), st: thin, hl: 8, hw: 3)
  arrow((694, 418), (696, 438), st: thin, hl: 8, hw: 3)
  arrow((690, 456), (692, 472), st: thin, hl: 8, hw: 3)
  arrow((630, 420), (660, 420), st: thin, hl: 8, hw: 3)

  // ===================================================================
  // 图注
  // ===================================================================
  draw.content(P(8, 556), text(size: 10.5pt, fill: c-ink)[#text(weight: "bold")[图5.37: EPF方法中对多个阶段的考虑。]], anchor: "west")
  draw.content(P(8, 583), text(size: 10pt, fill: c-ink)[对多个流体单元进行严格建模，并考虑c方面的相互作用], anchor: "west")
  draw.content(P(8, 609), text(size: 10.5pt, fill: c-ink)[（改编自[219]）。], anchor: "west")

  // ===================================================================
  // 左下：CDF / 概率密度与分位数示意
  // ===================================================================
  // 坐标轴：x 轴 (150,952)→(520,952)；y 轴 (150,952)→(150,700)
  draw.line(P(150, 952), P(520, 952), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(150, 952), P(150, 700), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  arrow((515, 952), (528, 952), st: stroke(paint: c-ink, thickness: 1.2pt), hl: 8, hw: 4)
  arrow((150, 706), (150, 694), st: stroke(paint: c-ink, thickness: 1.2pt), hl: 8, hw: 4)
  T(121, 708, sz: 12pt, style: "italic")[O]
  T(62, 808, sz: 11pt)[E(o∣D)]
  T(514, 962, sz: 12pt, style: "italic")[θ]
  T(196, 960, sz: 11pt)[Var (o∣D)]

  // 曲线 p_o(o∣D)：自左上下降、右凸后回到左下
  draw.line(..bez((196, 714), (290, 760), (310, 860), (190, 900)).map(p => P(p.at(0), p.at(1))), stroke: curve-st)
  T(268, 738, sz: 11pt)[ρ#sub[o] (o|D)]
  // 曲线 h(θ,D)：平滑上升
  draw.line(..bez((300, 862), (345, 830), (372, 790), (398, 742)).map(p => P(p.at(0), p.at(1))), stroke: curve-st)
  T(400, 732, sz: 11pt)[h(θ,D)]
  // 曲线 ρ_e(θ)：钟形
  draw.line(..bez((205, 950), (255, 950), (270, 872), (300, 872)).map(p => P(p.at(0), p.at(1))), stroke: curve-st)
  draw.line(..bez((300, 872), (330, 872), (350, 950), (398, 950)).map(p => P(p.at(0), p.at(1))), stroke: curve-st)
  T(362, 892, sz: 11pt)[ρ#sub[e] (θ)]
  // 水平虚线 O2/O0/O1
  for (oy, lab) in ((786, [O#sub[2]]), (820, [O#sub[0]]), (850, [O#sub[1]])) {
    let xs = if oy == 786 { 150 } else if oy == 820 { 150 } else { 150 }
    draw.line(P(150, oy), P(330, oy), stroke: stroke(paint: c-ink, thickness: 0.9pt, dash: (4pt, 3pt)))
    T(128, oy, lab, sz: 11pt)
  }
  // 竖直虚线 θ1/θ0/θ2
  for (vx, lab) in ((255, [θ#sub[1]]), (295, [θ#sub[0]]), (345, [θ#sub[2]])) {
    draw.line(P(vx, 952), P(vx, 860), stroke: stroke(paint: c-ink, thickness: 0.9pt, dash: (4pt, 3pt)))
    T(vx, 968, lab, sz: 11pt)
  }
  // 向下的指示箭头
  arrow((300, 748), (300, 790), st: thin, hl: 8, hw: 3.5)

  // ===================================================================
  // 右下：E(o) 与 Var(o) 关系
  // ===================================================================
  draw.line(P(490, 952), P(740, 952), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(490, 952), P(490, 700), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  arrow((735, 952), (748, 952), st: stroke(paint: c-ink, thickness: 1.2pt), hl: 8, hw: 4)
  arrow((490, 706), (490, 694), st: stroke(paint: c-ink, thickness: 1.2pt), hl: 8, hw: 4)
  T(474, 708, sz: 12pt)[E(o)]
  T(730, 962, sz: 11pt)[Var (o)]
  // 曲线
  draw.line(..bez((565, 700), (585, 760), (595, 790), (610, 800)).map(p => P(p.at(0), p.at(1))), stroke: curve-st)
  draw.line(..bez((610, 800), (650, 815), (700, 840), (745, 880)).map(p => P(p.at(0), p.at(1))), stroke: curve-st)
  // 标定点与文字
  draw.circle(P(600, 808), radius: 4 * u, stroke: curve-st, fill: white)
  T(678, 806, sz: 11pt)[(Var (o∣D), E(o∣D))]
  // 分位指示
  T(468, 890, sz: 10pt)[分]
  arrow((466, 905), (466, 925), st: thin, hl: 7, hw: 3.5)
  T(608, 962, sz: 10pt)[分]
  arrow((596, 958), (578, 958), st: thin, hl: 8, hw: 3.5)
})
