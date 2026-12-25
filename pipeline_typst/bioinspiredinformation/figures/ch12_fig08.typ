// =====================================================================
//  图 ch12_fig08 —— 声学传感器闭环结构框图与微悬臂梁显微图
//  声压 F_ext → MEMS 悬臂梁（偏转 x）；热作动 θ 反馈；压阻读出与信号处理
//  （前置放大 u_s、高通滤波 u_AC）；下方为叉指电极显微图（矢量示意）
//  原图：figures/ch12_fig08.png（685×389）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray

#let kit = kit(685, 389, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 14.0cm, height: 389 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let bluec = rgb("#5b9bd5")
#let redc = rgb("#d96b6b")
#let boxc(body, size: 7.5pt) = box(width: 100%, align(center, text(size: size, body)))
#let blk(x, y, w, h, body, dash: none, col: ink) = {
  rect(x, y, x + w, y + h, fill: white, stroke: if dash == none { st(col, 0.8pt) } else { st(col, 0.8pt, dash: dash) }, radius: 1pt)
  txt(x + w / 2, y + h / 2, body, size: 7.5pt)
}

#context canvas({
  draw.rect(P(0, 0), P(685, 389), fill: white, stroke: none)

  // ---------- 顶部标题与输入输出 ----------
  txt(35, 28, [声音 F_ext], size: 9pt, style: "italic")
  arr((110, 50), (150, 50), col: ink, t: 0.8pt, scale: 0.4)
  txt(660, 70, [传感器信号], size: 9pt, anchor: "east")
  // 虚线外框：MEMS cantilever
  rect(150, 40, 288, 86, fill: none, stroke: st(ink, 0.8pt, dash: (3pt, 2pt)), radius: 1pt)
  txt(219, 34, [MEMS 悬臂], size: 8pt)
  blk(160, 52, 120, 28, [挠度 x], col: bluec)
  blk(160, 88, 120, 28, [热驱动 θ], col: redc)

  // 压阻读出与信号处理虚线框
  rect(315, 40, 610, 108, fill: none, stroke: st(ink, 0.8pt, dash: (3pt, 2pt)), radius: 1pt)
  txt(462, 34, [压阻读出与信号], size: 8pt)
  blk(322, 52, 120, 28, [前置放大 u_s], col: bluec)
  blk(470, 52, 130, 28, [高通滤波 u_AC], col: bluec)
  blk(408, 90, 120, 28, [反馈信号 u_act], col: redc)

  // 连线与箭头
  arr((280, 66), (322, 66), col: bluec, t: 0.9pt, scale: 0.4)
  arr((442, 66), (470, 66), col: bluec, t: 0.9pt, scale: 0.4)
  arr((600, 66), (648, 66), col: bluec, t: 0.9pt, scale: 0.4)
  // 反馈：u_AC -> u_act -> θ
  arr((535, 80), (535, 90), col: redc, t: 0.9pt, scale: 0.4)
  arr((408, 104), (288, 104), col: redc, t: 0.9pt, scale: 0.4)

  // 红色虚线连接（显微图来源）
  draw.line(P(348, 120), P(348, 160), stroke: st(redc, 0.9pt, dash: (3pt, 2pt)))
  draw.line(P(368, 114), P(368, 160), stroke: st(redc, 0.9pt, dash: (3pt, 2pt)))

  // ---------- 下方显微图（矢量示意） ----------
  rect(10, 162, 675, 386, fill: rgb("#2a2a3a"), stroke: st(rgb("#111111"), 0.8pt))
  // 紫色基底结构
  draw.line(P(55, 250), P(105, 205), P(170, 205), P(200, 240), P(640, 240), P(680, 275), P(680, 315), P(640, 350), P(210, 350), P(185, 386), P(105, 386), P(55, 330), stroke: st(rgb("#8a5aa8"), 1.5pt), fill: rgb("#3a2a4a"), close: true)
  // 左侧大块紫色电极区
  draw.line(P(80, 262), P(110, 228), P(168, 228), P(192, 258), P(192, 332), P(160, 364), P(105, 364), P(80, 332), stroke: st(rgb("#b08ad0"), 1.2pt), fill: rgb("#6a4a88"), close: true)
  // 红色叉指电极（多圈）
  for i in range(7) {
    let y = 264 + i * 12
    draw.line(P(218, y), P(430, y), stroke: st(rgb("#e04040"), 5pt))
  }
  // 蛇形连接
  draw.line(P(430, 264), P(430, 336), stroke: st(rgb("#e04040"), 5pt))
  draw.line(P(218, 336), P(230, 336), stroke: st(rgb("#e04040"), 5pt))
  // 右侧绿色小悬臂
  rect(470, 260, 620, 340, fill: rgb("#1f8a4a"), stroke: st(rgb("#0c5a2a"), 1pt))
  for i in range(3) {
    draw.line(P(486, 274 + i * 20), P(604, 274 + i * 20), stroke: st(rgb("#60e0a0"), 3pt))
  }
  draw.circle(P(636, 300), radius: 8 * u, fill: rgb("#d04030"), stroke: st(ink, 0.8pt))
  // 缺陷/纹理点
  let rf(k) = calc.rem((k + 1) * 1103515245 + 12345, 2147483647) / 2147483647
  for i in range(90) {
    let x = 60 + rf(i * 2) * 610
    let y = 210 + rf(i * 2 + 1) * 165
    draw.circle(P(x, y), radius: 1.1 * u, fill: rgb("#55556a"), stroke: none)
  }
})