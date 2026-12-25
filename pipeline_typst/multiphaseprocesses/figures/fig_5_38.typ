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

// 闭合平滑曲线：控制点按 Catmull-Rom 过点插值后闭合填充
#let blob(pts, fill: none, st: thin) = {
  draw.catmull(
    ..pts.map(p => P(p.at(0), p.at(1))),
    close: true, fill: fill, stroke: st,
  )
}

// 竖直径向双箭头（用于 f_v）
#let dbl-v(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y2), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  arrow((x, y1), (x, y1 - 7), st: stroke(paint: c-ink, thickness: 1.2pt), hl: 6, hw: 3)
  arrow((x, y2), (x, y2 + 7), st: stroke(paint: c-ink, thickness: 1.2pt), hl: 6, hw: 3)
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
  // 白色满幅底板，固定画布边界（原稿缺少此底板导致整页向左偏移约 8.5 px）
  draw.rect(P(0, 0), P(755, 998), fill: white, stroke: none)

  // ===================================================================
  // 分图 a：多阶段流体单元（橙色外包 + 灰相 + 蓝色核心）
  // 几何与原图（及图 5.37）完全一致；此页为中文版，仅两处文字为“服务 / B相”
  // ===================================================================
  panel-tag(24, 28, [a])

  // 橙色区域（服务 B 相）：按图 5.37 实测轮廓点平滑闭合
  blob(((63, 63), (34, 73), (29, 83), (30, 93), (33, 103), (37, 113), (41, 123), (46, 133), (52, 143), (58, 153), (64, 163), (70, 173), (77, 183), (84, 193), (92, 203), (99, 213), (107, 223), (115, 233), (124, 243), (133, 253), (142, 263), (151, 273), (162, 283), (173, 293), (185, 303), (200, 313), (226, 323), (254, 323), (274, 313), (284, 303), (292, 293), (298, 283), (303, 273), (307, 263), (311, 253), (315, 243), (318, 233), (321, 223), (324, 213), (327, 203), (330, 193), (333, 183), (335, 173), (336, 163), (337, 153), (335, 143), (327, 133), (306, 123), (279, 113), (256, 103), (230, 93), (198, 83), (159, 73), (95, 63)), fill: c-orange, st: stroke(paint: c-cyan, thickness: 1.2pt))
  // 灰色 B 相
  blob(((204, 131), (232, 140), (244, 151), (252, 161), (255, 171), (256, 181), (254, 191), (247, 201), (240, 211), (234, 221), (229, 231), (220, 242), (192, 247), (170, 231), (160, 221), (153, 211), (145, 201), (141, 191), (139, 181), (138, 171), (143, 161), (156, 152), (176, 142), (190, 134)), fill: c-gray, st: thin)
  // 蓝色核心区
  blob(((210, 135), (232, 143), (243, 154), (244, 165), (238, 177), (214, 181), (191, 176), (189, 165), (190, 154), (192, 145), (201, 138)), fill: c-blue, st: thin)

  // 两条青色斜分隔线
  draw.line(P(258, 351), P(448, 83), stroke: stroke(paint: c-cyan, thickness: 1.4pt))

  // 标注与通量箭头（无波浪号，原图 j 为普通斜体）
  T(137, 22, sz: 10pt)[#math.equation(block: false, $j_(A,alpha)$)]
  T(168, 58, sz: 9pt)[α ∈ SPC ∖ SPC#super[(b)]]
  T(56, 80, sz: 11pt)[服务]
  T(56, 104, sz: 11pt)[B相]
  T(238, 84, sz: 10pt)[#math.equation(block: false, $dot(q)_A$)]
  T(280, 102, sz: 10pt)[w#sub[t]]
  T(332, 108, sz: 10pt)[τ#sub[A]]
  arrow((185, 54), (197, 128), st: thin, hl: 7, hw: 3.5)
  arrow((248, 67), (231, 127), st: thin, hl: 7, hw: 3.5)
  arrow((283, 98), (266, 134), st: thin, hl: 7, hw: 3.5)
  arrow((322, 112), (262, 157), st: thin, hl: 7, hw: 3.5)
  T(120, 164, sz: 10pt)[g]
  T(212, 162, sz: 9pt)[r#sub[v]]
  T(250, 232, sz: 10pt)[#math.equation(block: false, $j_(A,beta)$)]
  T(236, 257, sz: 9pt)[β ∈ SPC#super[(b)]]
  T(210, 207, sz: 9pt)[f#sub[v]]
  // f_v 黑点与竖直双箭头
  draw.circle(P(199.3, 186.3), radius: 4 * u, fill: c-ink, stroke: none)
  dbl-v(199.3, 191, 233)
  arrow((266, 212), (244, 195), st: thin, hl: 7, hw: 3.5)
  // 蓝色区内的 r_v 双向小箭头
  arrow((205, 148), (214, 156), st: thin, hl: 5, hw: 2.5)
  arrow((228, 148), (220, 156), st: thin, hl: 5, hw: 2.5)
  arrow((205, 170), (214, 163), st: thin, hl: 5, hw: 2.5)
  arrow((228, 170), (220, 163), st: thin, hl: 5, hw: 2.5)

  // ===================================================================
  // 分图 b：上、下两阶段及其耦合
  // ===================================================================
  panel-tag(467, 147, [b])

  // 阶段 (a)：橙色 + 蓝色核心（与图 5.37 同一组实测轮廓）
  blob(((478, 237), (505, 246), (517, 256), (526, 266), (529, 277), (530, 287), (527, 297), (520, 307), (513, 317), (508, 327), (503, 337), (492, 349), (461, 348), (445, 337), (435, 327), (428, 317), (420, 307), (416, 297), (412, 287), (412, 277), (420, 267), (440, 260), (460, 248)), fill: c-orange, st: stroke(paint: c-cyan, thickness: 1.2pt))
  blob(((485, 240), (505, 242), (514, 250), (517, 260), (517, 270), (512, 282), (490, 284), (466, 281), (464, 270), (465, 260), (465, 250), (466, 244)), fill: c-blue, st: thin)
  // 阶段 (b)：灰色 + 蓝色核心
  blob(((616, 378), (641, 380), (657, 388), (667, 398), (674, 408), (675, 418), (676, 428), (674, 438), (667, 448), (672, 458), (657, 468), (650, 478), (644, 490), (618, 495), (597, 489), (577, 478), (576, 468), (573, 458), (563, 448), (562, 438), (559, 428), (558, 418), (560, 406), (564, 392), (590, 382)), fill: c-gray, st: thin)
  blob(((633, 382), (652, 390), (659, 400), (663, 412), (658, 423), (652, 432), (622, 428), (611, 420), (610, 410), (611, 400), (614, 390)), fill: c-blue, st: thin)

  // 相间交换：一对平行开叉箭头
  arrow((506, 345), (562, 379), st: stroke(paint: c-ink, thickness: 1.1pt), hl: 9, hw: 4)
  arrow((563, 391), (505, 357), st: stroke(paint: c-ink, thickness: 1.1pt), hl: 9, hw: 4)

  // 橙色 a 相各通量箭头
  arrow((402, 214), (444, 250), st: thin, hl: 7, hw: 3.5)
  arrow((481, 208), (471, 232), st: thin, hl: 7, hw: 3.5)
  arrow((517, 208), (506, 232), st: thin, hl: 7, hw: 3.5)
  arrow((554, 232), (520, 258), st: thin, hl: 7, hw: 3.5)
  // 灰色 b 相各通量箭头
  arrow((636, 348), (630, 377), st: thin, hl: 7, hw: 3.5)
  arrow((677, 380), (649, 402), st: thin, hl: 7, hw: 3.5)
  arrow((700, 420), (665, 416), st: thin, hl: 7, hw: 3.5)
  arrow((691, 443), (651, 424), st: thin, hl: 7, hw: 3.5)

  // f_v 黑点与竖直双箭头
  draw.circle(P(472.7, 292.3), radius: 4 * u, fill: c-ink, stroke: none)
  dbl-v(472.7, 297, 340)
  draw.circle(P(618.7, 434.3), radius: 4 * u, fill: c-ink, stroke: none)
  dbl-v(618.7, 439, 482)

  // 蓝色区内的 r_v 径向小箭头
  for (cx, cy, r) in ((489, 262, 10), (636, 407, 10)) {
    arrow((cx - r, cy - r), (cx - 4, cy - 4), st: thin, hl: 5, hw: 2.5)
    arrow((cx + r, cy - r), (cx + 4, cy - 4), st: thin, hl: 5, hw: 2.5)
    arrow((cx - r, cy + r), (cx - 4, cy + 4), st: thin, hl: 5, hw: 2.5)
    arrow((cx + r, cy + r), (cx + 4, cy + 4), st: thin, hl: 5, hw: 2.5)
  }
  T(489, 268, sz: 9pt)[#math.equation(block: false, $r_v^((a))$)]
  T(636, 413, sz: 9pt)[#math.equation(block: false, $r_v^((b))$)]

  // 文字标注（与图 5.37 相同；不带不存在的波浪号）
  T(400, 200, sz: 10pt)[#math.equation(block: false, $j_(A,alpha)^((a))$)]
  T(385, 232, sz: 9pt)[α ∈ SPC#super[(a)]]
  T(470, 204, sz: 10pt)[#math.equation(block: false, $dot(q)_A^((a))$)]
  T(513, 203, sz: 10pt)[w#sub[t]#super[(a)]]
  T(558, 232, sz: 10pt)[τ#sub[A]#super[(a)]]
  T(548, 292, sz: 10pt)[g#super[(a)]]
  T(500, 316, sz: 10pt)[f#sub[v]#super[(a)]]
  T(467, 381, sz: 10pt)[#math.equation(block: false, $j^((a,b))$)]
  T(503, 413, sz: 10pt)[#math.equation(block: false, $dot(q)^((a,b))$)]
  T(620, 343, sz: 9pt)[w#sub[t]#super[(b)]]
  T(668, 371, sz: 9pt)[τ#sub[A]#super[(b)]]
  T(704, 401, sz: 9pt)[#math.equation(block: false, $dot(q)_A^((b))$)]
  T(696, 440, sz: 9pt)[#math.equation(block: false, $j_(A,beta)^((b))$)]
  T(686, 465, sz: 9pt)[β ∈ SPC#super[(b)]]
  T(550, 462, sz: 9pt)[g#super[(b)]]
  T(642, 451, sz: 9pt)[f#sub[v]#super[(b)]]

  // ===================================================================
  // 图注
  // ===================================================================
  draw.content(P(8, 556), text(size: 10.5pt, fill: c-ink)[#text(weight: "bold")[图5.37: EPF方法中对多个阶段的考虑。]], anchor: "west")
  draw.content(P(8, 583), text(size: 10pt, fill: c-ink)[对多个流体单元进行严格建模，并考虑α方面的相互作用], anchor: "west")
  draw.content(P(8, 609), text(size: 10.5pt, fill: c-ink)[（改编自[219]）。], anchor: "west")

  // ===================================================================
  // 左下：CDF / 概率密度与分位数示意（坐标按原图实测：y 轴 x=106、x 轴 y=950）
  // ===================================================================
  draw.line(P(106, 950), P(456, 950), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(106, 950), P(106, 706), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  arrow((452, 950), (466, 950), st: stroke(paint: c-ink, thickness: 1.2pt), hl: 8, hw: 4)
  arrow((106, 710), (106, 700), st: stroke(paint: c-ink, thickness: 1.2pt), hl: 8, hw: 4)
  T(97, 691, sz: 12pt, style: "italic")[O]
  T(62, 810, sz: 11pt)[E(o∣D)]
  T(421, 941, sz: 12pt, style: "italic")[θ]
  T(166, 963, sz: 11pt)[Var (o∣D)]

  // 曲线 p_o(o∣D)：左上→右凸→左下，参考线 E(o∣D)=810
  draw.catmull(
    P(130, 716), P(155, 738), P(182, 762), P(200, 790), P(205, 815),
    P(197, 838), P(170, 855), P(140, 865), P(106, 878),
    stroke: curve-st,
  )
  T(195, 735, sz: 11pt)[ρ#sub[o] (o|D)]
  // 曲线 h(θ,D)：自左下平滑上升至左上方
  draw.catmull(
    P(106, 902), P(150, 895), P(205, 880), P(255, 845), P(290, 805),
    P(308, 760), P(316, 714),
    stroke: curve-st,
  )
  T(332, 772, sz: 11pt)[h(θ,D)]
  // 曲线 ρ_θ(θ)：钟形（峰 (285,866)，底 205..365）
  draw.catmull(
    P(205, 950), P(225, 930), P(250, 895), P(285, 866), P(320, 895),
    P(345, 930), P(365, 950),
    stroke: curve-st,
  )
  T(322, 898, sz: 11pt)[ρ#sub[θ] (θ)]
  // 贯穿左右两图的 E(o|D)=810 实线
  draw.line(P(30, 810), P(690, 810), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  // 水平虚线 O2/O0/O1（y=775 / 822 / 852）
  for (oy, lab) in ((775, [O#sub[2]]), (822, [O#sub[0]]), (852, [O#sub[1]])) {
    draw.line(P(106, oy), P(320, oy), stroke: stroke(paint: c-ink, thickness: 0.9pt, dash: (4pt, 3pt)))
    T(92, oy, lab, sz: 11pt)
  }
  // 竖直虚线 θ1/θ0/θ2（x=258 / 285 / 310）
  for (vx, y0, y1, lab) in ((258, 852, 950, [θ#sub[1]]), (285, 810, 950, [θ#sub[0]]), (310, 775, 950, [θ#sub[2]])) {
    draw.line(P(vx, y0), P(vx, y1), stroke: stroke(paint: c-ink, thickness: 0.9pt, dash: (4pt, 3pt)))
    T(vx, 967, lab, sz: 11pt)
  }
  // x=205 的分位指示线：上端向下箭头、下端向上箭头
  draw.line(P(205, 790), P(205, 950), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  arrow((205, 826), (205, 836), st: thin, hl: 7, hw: 3)
  arrow((205, 858), (205, 848), st: thin, hl: 7, hw: 3)

  // ===================================================================
  // 右下：E(o) 与 Var(o) 关系（y 轴 x=494、x 轴 y=950）
  // ===================================================================
  draw.line(P(494, 950), P(702, 950), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(494, 950), P(494, 706), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  arrow((698, 950), (712, 950), st: stroke(paint: c-ink, thickness: 1.2pt), hl: 8, hw: 4)
  arrow((494, 710), (494, 700), st: stroke(paint: c-ink, thickness: 1.2pt), hl: 8, hw: 4)
  T(470, 694, sz: 12pt)[E(o)]
  T(660, 964, sz: 11pt)[Var (o)]
  // 曲线：由 (528,714) 陡降至 (545,810)，再缓降至 (700,878)
  draw.catmull(
    P(528, 714), P(539, 748), P(545, 785), P(545, 810), P(570, 838),
    P(610, 858), P(660, 870), P(700, 878),
    stroke: curve-st,
  )
  // 标定空心圆与竖直引线（落在 E(o|D)=810 上）
  draw.circle(P(545, 810), radius: 4 * u, stroke: curve-st, fill: white)
  draw.line(P(545, 810), P(545, 950), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  T(640, 800, sz: 11pt)[(Var (o∣D), E(o∣D))]
  // 分位指示
  T(463, 833, sz: 10pt)[分]
  arrow((472, 840), (472, 872), st: thin, hl: 7, hw: 3.5)
  T(602, 968, sz: 10pt)[分]
  arrow((590, 965), (562, 965), st: thin, hl: 8, hw: 3.5)
})
