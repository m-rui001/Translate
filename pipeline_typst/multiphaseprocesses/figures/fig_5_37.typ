// =====================================================================
// 图 5.37 —— 服务相（Service Phase）与颗粒相之间多组分传质/传热/动量通量示意
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_37.png（755×521 px）
//
// 内容：
//   * (a) 左侧大服务相（橙）内嵌一灰色颗粒液滴（含蓝色内部区域），
//     标注 j_Aα、α∈SPC\SPC^(b)、q̇_A、w_t、τ_A、j_Aβ、β∈SPC^(b)、
//     g、r_v、f_v 等通量与区域符号；
//   * (b) 右侧两个相互作用的颗粒（橙 a 相、灰 b 相），分别标注
//     带上标的同类量，并以一对粗箭头表示相间交换 j^(a,b)、q̇^(a,b)。
// 坐标沿用原图像素（左上原点、y 向下），经 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布按原图比例 755 : 521，宽 16 cm
#let u = 16 / 755
#set page(width: 16cm, height: 521 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 1 px 对应的磅值（线宽换算）
#let pt-per-px = (16 / 755 * 72 / 2.54) * 1pt // ≈ 0.60 pt/px

// 调色板
#let c-ink    = rgb("#1A1A1A")
#let c-orange = rgb("#FDBD29") // 服务相 / a 相
#let c-gray   = rgb("#BBBDC0") // 颗粒相 / b 相
#let c-blue   = rgb("#0EAEE5") // 颗粒内蓝色区域
#let c-cyan   = rgb("#00A6CC") // 各相界面轮廓线与分隔线

// 线型
#let phase-st = stroke(paint: c-cyan, thickness: 2 * pt-per-px, join: "round")
#let flux-st  = stroke(paint: c-ink, thickness: 1.7 * pt-per-px, cap: "round")
#let thin-st  = stroke(paint: c-ink, thickness: 1.4 * pt-per-px, join: "round")

// ---------------------------------------------------------------------
// 绘图函数
// ---------------------------------------------------------------------
// Catmull-Rom 平滑闭合曲线：节点像素坐标 → 黑色/青色轮廓 + 填充
#let smooth-closed(pts, fill: none, stroke: none, samples: 8) = {
  let out = ()
  let p = pts + (pts.first(),)
  let n = pts.len()
  // 首尾各补一个周期端点
  let ext = (p.at(n - 1), ..p, p.at(1))
  for i in range(1, n + 1) {
    let (p0, p1, p2, p3) = (ext.at(i - 1), ext.at(i), ext.at(i + 1), ext.at(i + 2))
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    for k in range(0, samples) {
      let t = k / samples
      let s = 1 - t
      let bx = s * s * s * p1.at(0) + 3 * s * s * t * c1.at(0) + 3 * s * t * t * c2.at(0) + t * t * t * p2.at(0)
      let by = s * s * s * p1.at(1) + 3 * s * s * t * c1.at(1) + 3 * s * t * t * c2.at(1) + t * t * t * p2.at(1)
      out.push(P(bx, by))
    }
  }
  draw.line(..out, close: true, fill: fill, stroke: stroke)
}

// 箭头：自 (x1,y1) 到尖端 (x2,y2)
#let arr(x1, y1, x2, y2, head: 8, half: 26deg) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: flux-st)
  let dx = x2 - x1
  let dy = y2 - y1
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let ca = calc.cos(half)
  let sa = calc.sin(half)
  draw.line(P(x2, y2), P(x2 - head * (ux * ca + uy * sa), y2 - head * (uy * ca - ux * sa)), stroke: flux-st)
  draw.line(P(x2, y2), P(x2 - head * (ux * ca - uy * sa), y2 - head * (uy * ca + ux * sa)), stroke: flux-st)
}

// 竖直双箭头（细线 + 两端箭翼），用于 f_v
#let dbl-v(x, y1, y2, head: 8) = {
  let a = 22deg
  let hx = head * calc.sin(a)
  let hy = head * calc.cos(a)
  draw.line(P(x, y1), P(x, y2), stroke: flux-st)
  draw.line(P(x, y1), P(x - hx, y1 + hy), stroke: flux-st)
  draw.line(P(x, y1), P(x + hx, y1 + hy), stroke: flux-st)
  draw.line(P(x, y2), P(x - hx, y2 - hy), stroke: flux-st)
  draw.line(P(x, y2), P(x + hx, y2 - hy), stroke: flux-st)
}

// 内部蓝色区域中的混合/通量小箭头：四支自四角指向中心（避开中央的 r_v 文字）
#let mix-arrows(cx, cy, r: 12) = {
  arr(cx - r, cy - r, cx - 4, cy - 4, head: 5, half: 24deg)
  arr(cx + r, cy - r, cx + 4, cy - 4, head: 5, half: 24deg)
  arr(cx - r, cy + r, cx - 4, cy + 4, head: 5, half: 24deg)
  arr(cx + r, cy + r, cx + 4, cy + 4, head: 5, half: 24deg)
}

// 文字快捷函数
#let txt(body, x, y, size: 12pt, anchor: "base-west", fill: c-ink) = draw.content(
  P(x, y), anchor: anchor, text(size: size, fill: fill, body),
)

// ---------------------------------------------------------------------
// 相区轮廓（像素坐标，按行解算得到的边界点）
// ---------------------------------------------------------------------
// (a) 大服务相（橙）
#let blob-orange-a = (
  (63, 63), (34, 73), (29, 83), (30, 93), (33, 103), (37, 113), (41, 123),
  (46, 133), (52, 143), (58, 153), (64, 163), (70, 173), (77, 183), (84, 193),
  (92, 203), (99, 213), (107, 223), (115, 233), (124, 243), (133, 253),
  (142, 263), (151, 273), (162, 283), (173, 293), (185, 303), (200, 313),
  (226, 323), (254, 323), (274, 313), (284, 303), (292, 293), (298, 283),
  (303, 273), (307, 263), (311, 253), (315, 243), (318, 233), (321, 223),
  (324, 213), (327, 203), (330, 193), (333, 183), (335, 173), (336, 163),
  (337, 153), (335, 143), (327, 133), (306, 123), (279, 113), (256, 103),
  (230, 93), (198, 83), (159, 73), (95, 63),
)
// (a) 灰色颗粒
#let blob-gray-a = (
  (204, 131), (232, 140), (244, 151), (252, 161), (255, 171), (256, 181),
  (254, 191), (247, 201), (240, 211), (234, 221), (229, 231), (220, 242),
  (192, 247), (170, 231), (160, 221), (153, 211), (145, 201), (141, 191),
  (139, 181), (138, 171), (143, 161), (156, 152), (176, 142), (190, 134),
)
// (a) 蓝色内部区
#let blob-blue-a = (
  (210, 135), (232, 143), (243, 154), (244, 165), (238, 177), (214, 181),
  (191, 176), (189, 165), (190, 154), (192, 145), (201, 138),
)
// (b) 橙色 a 相
#let blob-orange-b = (
  (478, 237), (505, 246), (517, 256), (526, 266), (529, 277), (530, 287),
  (527, 297), (520, 307), (513, 317), (508, 327), (503, 337), (492, 349),
  (461, 348), (445, 337), (435, 327), (428, 317), (420, 307), (416, 297),
  (412, 287), (412, 277), (420, 267), (440, 260), (460, 248),
)
// (b) 灰色 b 相
#let blob-gray-b = (
  (616, 378), (641, 380), (657, 388), (667, 398), (674, 408), (675, 418),
  (676, 428), (674, 438), (667, 448), (672, 458), (657, 468), (650, 478),
  (644, 490), (618, 495), (597, 489), (577, 478), (576, 468), (573, 458),
  (563, 448), (562, 438), (559, 428), (558, 418), (560, 406), (564, 392),
  (590, 382),
)
// (b) 两块蓝色内部区
#let blob-blue-b1 = (
  (485, 240), (505, 242), (514, 250), (517, 260), (517, 270), (512, 282),
  (490, 284), (466, 281), (464, 270), (465, 260), (465, 250), (466, 244),
)
#let blob-blue-b2 = (
  (633, 382), (652, 390), (659, 400), (663, 412), (658, 423), (652, 432),
  (622, 428), (611, 420), (610, 410), (611, 400), (614, 390),
)

// ---------------------------------------------------------------------
// 绘制
// ---------------------------------------------------------------------
#canvas({
  // 白色满幅底
  draw.rect((0, 0), (16, -521 * u), fill: white, stroke: none)

  // ===================================================================
  // (a) 左侧大服务相
  // ===================================================================
  smooth-closed(blob-orange-a, fill: c-orange, stroke: phase-st)
  smooth-closed(blob-gray-a, fill: c-gray, stroke: phase-st)
  smooth-closed(blob-blue-a, fill: c-blue, stroke: phase-st)

  // 面板标号圆圈 (a)
  draw.circle(P(32, 31), radius: 15 * u, fill: none, stroke: thin-st)
  txt([#text(style: "italic", weight: "bold", size: 14pt)[a]], 32, 36, size: 14pt, anchor: "base")

  // 各通量箭头
  arr(184, 52, 197, 131) // j_Aα → 蓝区左上
  arr(247, 67, 231, 131) // q̇_A → 蓝区顶部
  arr(282, 98, 266, 136) // w_t → 蓝区右上
  arr(322, 111, 262, 158) // τ_A → 蓝区右侧
  arr(272, 218, 243, 192) // j_Aβ ← 灰区右侧
  // 受力 f_v：灰区内黑点 + 竖直双箭头
  draw.circle(P(199.3, 186.3), radius: 4 * u, fill: c-ink, stroke: none)
  dbl-v(199.3, 191, 233)

  // 蓝色区混合箭头与 r_v
  mix-arrows(216, 159, r: 11)
  txt([$r_v$], 216, 171, size: 10.5pt, anchor: "base")

  // 文字标注
  txt([Service], 52, 92, size: 14pt)
  txt([Phase (b)], 52, 114, size: 14pt)
  txt([$j_("A",alpha)$], 142, 27, size: 11.5pt)
  txt([$alpha in$ SPC \\ SPC#super[(b)]], 95, 58, size: 11pt)
  txt([$dot(q)_A$], 223, 80, size: 11.5pt)
  txt([$w_t$], 267, 99, size: 11.5pt)
  txt([$tau_A$], 310, 106, size: 11.5pt)
  txt([$g$], 124, 169, size: 11.5pt)
  txt([$f_v$], 209, 210, size: 11.5pt)
  txt([$j_("A",beta)$], 250, 239, size: 11.5pt)
  txt([$beta in$ SPC#super[(b)]], 237, 262, size: 11pt)

  // 分隔斜线（青色）
  draw.line(P(258, 351), P(448, 83), stroke: stroke(paint: c-cyan, thickness: 2 * pt-per-px))

  // ===================================================================
  // (b) 右侧两相互作用
  // ===================================================================
  smooth-closed(blob-orange-b, fill: c-orange, stroke: phase-st)
  smooth-closed(blob-blue-b1, fill: c-blue, stroke: phase-st)
  smooth-closed(blob-gray-b, fill: c-gray, stroke: phase-st)
  smooth-closed(blob-blue-b2, fill: c-blue, stroke: phase-st)

  // 面板标号圆圈 (b)
  draw.circle(P(467, 147), radius: 15 * u, fill: none, stroke: thin-st)
  txt([#text(style: "italic", weight: "bold", size: 14pt)[b]], 467, 152, size: 14pt, anchor: "base")

  // 橙色 a 相各通量箭头
  arr(402, 214, 444, 257) // j_Aα^(a)
  arr(481, 217, 471, 238) // q̇_A^(a)
  arr(517, 217, 506, 238) // w_t^(a)
  arr(554, 241, 520, 266) // τ_A^(a)
  // 灰色 b 相各通量箭头
  arr(636, 360, 630, 381) // w_t^(b)
  arr(677, 395, 649, 413) // τ_A^(b)
  arr(700, 432, 665, 423) // q̇_A^(b)
  arr(691, 465, 651, 444) // j_Aβ^(b)

  // f_v：(a) 相与 (b) 相
  draw.circle(P(472.7, 292.3), radius: 4 * u, fill: c-ink, stroke: none)
  dbl-v(472.7, 297, 340)
  draw.circle(P(618.7, 434.3), radius: 4 * u, fill: c-ink, stroke: none)
  dbl-v(618.7, 439, 482)

  // 蓝色区混合箭头与 r_v
  mix-arrows(489, 262, r: 10)
  txt([$r_v^((a))$], 489, 270, size: 11pt, anchor: "base")
  mix-arrows(636, 407, r: 10)
  txt([$r_v^((b))$], 636, 415, size: 11pt, anchor: "base")

  // 相间交换：一对平行粗箭头
  arr(506, 363, 562, 397, head: 10)
  arr(563, 409, 505, 375, head: 10)

  // 文字标注
  txt([$j_("A",alpha)^((a))$], 377, 203, size: 11.5pt)
  txt([$alpha in$ SPC#super[(a)]], 363, 236, size: 11pt)
  txt([$dot(q)_A^((a))$], 457, 211, size: 11.5pt)
  txt([$w_t^((a))$], 500, 211, size: 11.5pt)
  txt([$tau_A^((a))$], 537, 239, size: 11.5pt)
  txt([$g^((a))$], 535, 298, size: 11.5pt)
  txt([$f_v^((a))$], 482, 320, size: 11.5pt)
  txt([$j^((a,b))$], 447, 389, size: 11.5pt)
  txt([$dot(q)^((a,b))$], 483, 421, size: 11.5pt)
  txt([$w_t^((b))$], 620, 380, size: 10.5pt)
  txt([$tau_A^((b))$], 668, 410, size: 10.5pt)
  txt([$dot(q)_A^((b))$], 704, 440, size: 10.5pt)
  txt([$j_("A",beta)^((b))$], 676, 482, size: 10.5pt)
  txt([$beta in$ SPC#super[(b)]], 657, 508, size: 10.5pt)
  txt([$g^((b))$], 550, 498, size: 11pt)
  txt([$f_v^((b))$], 630, 470, size: 10.5pt)
})
