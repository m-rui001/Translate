// =====================================================================
// 图 10.3 —— 离散时间 ADRC/ESO 的另一种实现框图及其 C 代码
// 原图：figures/fig10.3.png（1368×576）
// 结构：r→k1/b0→求和→饱和→u_lim；二轴 ESO（β0/β1、γ0/γ1、α1/α2、两个 z⁻¹）
//       右侧 5 行 C 代码；橙色虚线把 f、x1、x2、u、u_lim 对应到代码。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1368
#let kit = kit(1368, 576, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 576 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let light = rgb("#e5ddc4")
#let orange = rgb("#e67e22")
#let fn = 0.9pt

// 画一个方框 + 居中数学标签
#let blk(x0, y0, x1, y1, body, size: 7.4pt) = {
  rect(x0, y0, x1, y1, fill: white, stroke: st(ink, fn))
  txt((x0 + x1) / 2, (y0 + y1) / 2 - 1, body, size: size)
}

#context canvas({
  draw.rect(P(0, 0), P(W, 576), fill: white, stroke: none)

  // ---------------- 背景框 ----------------
  rect(69, 30, 562, 525, fill: light, stroke: none, radius: 10pt)

  // ---------------- 输入与主通道 ----------------
  txt(28, 74, [$r$], size: 7.4pt)
  arr((16, 86), (137, 86), scale: 0.45)
  blk(137, 61, 187, 111, [$k_1 \/ b_0$], size: 7.2pt)
  arr((187, 86), (509, 86), scale: 0.45)

  // 顶部求和块（+ +）
  rect(509, 75, 537, 125, fill: white, stroke: st(ink, fn))
  txt(523, 90, [+], size: 6.4pt)
  txt(523, 112, [+], size: 6.4pt)
  // 饱和块
  arr((537, 100), (612, 100), scale: 0.45)
  txt(575, 88, [$u$], size: 7.4pt)
  rect(612, 53, 700, 145, fill: white, stroke: st(ink, fn))
  draw.line(P(622, 70), P(622, 128), stroke: st(ink, 0.5pt))
  draw.line(P(618, 100), P(668, 100), stroke: st(ink, 0.5pt))
  draw.catmull(P(624, 122), P(636, 122), P(640, 78), P(650, 78), P(658, 78), P(662, 78), P(662, 78), stroke: st(ink, 1.2pt))
  draw.catmull(P(640, 122), P(648, 122), P(654, 78), P(660, 78), stroke: st(ink, 1.2pt))
  txt(655, 18, [$u_("max")$], size: 6pt)
  txt(655, 38, [$u_("min")$], size: 6pt)
  // u_lim 与输出分支
  arr((700, 100), (815, 100), scale: 0.45)
  draw.circle(P(725, 100), radius: 3.5 * u, fill: ink, stroke: none)
  txt(755, 84, [$u_("lim")$], size: 7pt)

  // ---------------- 测量 y 与 β 支路 ----------------
  txt(28, 181, [$y$], size: 7.4pt)
  arr((16, 193), (137, 193), scale: 0.45)
  draw.circle(P(97, 193), radius: 3.5 * u, fill: ink, stroke: none)
  draw.line(P(97, 193), P(97, 286), stroke: st(ink, fn))
  arr((97, 286), (137, 286), scale: 0.45)
  blk(137, 168, 187, 218, [$β_0$])
  blk(137, 261, 187, 311, [$β_1$])
  // β0 输出 → f 求和块上端（−）
  draw.line(P(187, 193), P(230, 193), P(230, 125), P(387, 125), stroke: st(ink, fn))
  arr((364, 125), (387, 125), scale: 0.4)
  // β1 输出 → 中间求和块左端（−）
  arr((187, 286), (225, 286), scale: 0.45)

  // ---------------- 两个 z⁻¹ 与中间求和块 ----------------
  blk(257, 168, 307, 218, [$z^(-1)$], size: 7.2pt)
  blk(257, 354, 307, 404, [$z^(-1)$], size: 7.2pt)
  // z1 输出 → f 求和块下端（+）
  draw.line(P(282, 168), P(282, 150), P(387, 150), stroke: st(ink, fn))
  arr((364, 150), (387, 150), scale: 0.4)
  // f 求和块（− +）
  rect(387, 112, 416, 165, fill: white, stroke: st(ink, fn))
  txt(401, 126, [$-$], size: 7pt)
  txt(401, 151, [+], size: 6.4pt)
  // f 输出与分支节点
  draw.line(P(416, 138), P(468, 138), stroke: st(ink, fn))
  draw.circle(P(468, 138), radius: 3.5 * u, fill: ink, stroke: none)
  txt(432, 120, [$f$], size: 7pt, fill: orange, weight: "bold")
  // f 节点向上 → 顶部求和块下端（+）
  draw.line(P(468, 138), P(468, 112), P(537, 112), stroke: st(ink, fn))
  // f 节点向下作为观测器状态主干
  draw.line(P(468, 138), P(468, 473), stroke: st(ink, fn))
  // α1、α2
  blk(377, 261, 427, 311, [$α_1$])
  blk(377, 448, 427, 498, [$α_2$])
  arr((468, 286), (427, 286), scale: 0.45)
  arr((468, 473), (427, 473), scale: 0.45)
  draw.circle(P(468, 286), radius: 3 * u, fill: ink, stroke: none)
  draw.circle(P(468, 473), radius: 3 * u, fill: ink, stroke: none)

  // 中间求和块（− + + −），4 个输入
  rect(225, 264, 340, 308, fill: white, stroke: st(ink, fn))
  txt(240, 286, [$-$], size: 7pt)
  txt(272, 286, [+], size: 6.4pt)
  txt(296, 286, [+], size: 6.4pt)
  txt(324, 286, [$-$], size: 7pt)
  arr((427, 286), (340, 286), scale: 0.45)
  // 中间求和块输出向上 → z1 输入
  arr((282, 264), (282, 218), scale: 0.45)
  // z2 输出 → 中间求和块下端（+）
  draw.line(P(282, 354), P(282, 335), P(296, 335), P(296, 308), stroke: st(ink, fn))
  arr((296, 324), (296, 308), scale: 0.4)

  // ---------------- γ 支路与底部求和块 ----------------
  txt(45, 367, [$u_("lim")$], size: 7pt)
  arr((16, 379), (137, 379), scale: 0.45)
  draw.circle(P(97, 379), radius: 3.5 * u, fill: ink, stroke: none)
  draw.line(P(97, 379), P(97, 473), stroke: st(ink, fn))
  arr((97, 473), (137, 473), scale: 0.45)
  blk(137, 354, 187, 404, [$γ_0$])
  blk(137, 448, 187, 498, [$γ_1$])
  // γ0 输出 → 中间求和块下端（+）
  draw.line(P(187, 379), P(230, 379), P(230, 330), P(272, 330), P(272, 308), stroke: st(ink, fn))
  arr((272, 324), (272, 308), scale: 0.4)
  // γ1 输出 → 底部求和块左端（+）
  arr((187, 473), (240, 473), scale: 0.45)
  // 底部求和块（+ −）
  rect(240, 448, 315, 490, fill: white, stroke: st(ink, fn))
  txt(262, 469, [+], size: 6.4pt)
  txt(292, 469, [$-$], size: 7pt)
  arr((377, 473), (315, 473), scale: 0.45)
  // 底部求和块输出 → z2 输入
  arr((282, 448), (282, 404), scale: 0.45)

  // ---------------- u_lim 反馈到 γ 支路 ----------------
  draw.line(P(725, 100), P(725, 193), P(588, 193), P(588, 553), P(42, 553), P(42, 379), stroke: st(ink, fn))
  arr((42, 379), (137, 379), scale: 0.45)

  // ---------------- 右侧 C 代码 ----------------
  let code = (
    [f = x1 - beta0*y;],
    [u = k1_b0*r + f;],
    [u_lim = max(min(u, u_max), u_min);],
    [x1 = x2 - beta1*y + gamma0*u_lim - alpha1*f;],
    [x2 = gamma1*u_lim - alpha2*f;],
  )
  for (i, line) in code.enumerate() {
    draw.content(P(660, 262 + i * 47), text(font: ("DejaVu Sans Mono",), size: 5.0pt, line), anchor: "west")
  }

  // ---------------- 橙色符号与虚线 ----------------
  txt(382, 202, [$x_1$], size: 6.6pt, fill: orange, weight: "bold")
  txt(382, 384, [$x_2$], size: 6.6pt, fill: orange, weight: "bold")
  // f → 第一行代码
  draw.catmull(P(430, 126), P(500, 180), P(570, 240), P(630, 255), stroke: st(orange, 1.4pt, dash: "dashed"), mark: (end: "stealth", scale: 0.45, fill: orange))
  // u → 第二行代码（绕行后指回行尾）
  draw.catmull(P(570, 105), P(650, 200), P(800, 240), P(900, 270), P(935, 300), P(900, 310), stroke: st(orange, 1.4pt, dash: "dashed"), mark: (end: "stealth", scale: 0.45, fill: orange))
  // u_lim → 第三行代码
  draw.catmull(
    P(750, 95), P(880, 60), P(1050, 90), P(1180, 160),
    P(1275, 240), P(1290, 330), P(1240, 370), P(1160, 350),
    stroke: st(orange, 1.4pt, dash: "dashed"), mark: (end: "stealth", scale: 0.45, fill: orange),
  )
  // x1、x2 → 第四、五行代码
  draw.catmull(P(400, 208), P(470, 240), P(560, 330), P(620, 398), stroke: st(orange, 1.4pt, dash: "dashed"), mark: (end: "stealth", scale: 0.45, fill: orange))
  draw.catmull(P(400, 390), P(470, 420), P(570, 448), P(625, 450), stroke: st(orange, 1.4pt, dash: "dashed"), mark: (end: "stealth", scale: 0.45, fill: orange))
})
