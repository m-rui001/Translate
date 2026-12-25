// =====================================================================
// 图 5.1 —— 三类常见简单对象的阶跃响应
// 原图：figures/fig5.1.png（1342×405）
// (a) 积分器：直线，斜率由 Δy/Δt 标出；
// (b) 积分器 + 一阶惯性：先平缓后线性，初始切线交于 T；
// (c) 一阶低通：指数上升至 y∞，初始切线交于 T。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1342
#let kit = kit(1342, 405, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 405 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cblue = rgb("#2b5da8")
#let cdot = rgb("#b0b3b8")
#let cdash = rgb("#c8c8c8")
#let cgray = rgb("#a8a8a8")

// 灰色圆点
#let gdot(x, y) = circle(x, y, 6, fill: cdot, stroke: none)
// 灰色虚线（辅助线）
#let gdash(a, b) = ln(a, b, stroke: st(cdash, 0.9pt, dash: (2pt, 2pt)))
// 双向尺寸箭头
#let darrow(a, b) = arr(a, b, col: ink, t: 0.8pt, scale: 0.42, both: true)
// 坐标轴（带箭头）
#let ax(ox, oy, xend, yend) = {
  arr((ox, oy), (xend, oy), col: ink, t: 1.0pt, scale: 0.55)
  arr((ox, oy), (ox, yend), col: ink, t: 1.0pt, scale: 0.55)
  // 原点小圆孔
  circle(ox, oy, 2.2, fill: white, stroke: st(ink, 0.9pt))
  txt(ox - 17, yend + 14, [$y$], size: 12pt)
  txt(xend - 14, oy - 18, [$t$], size: 12pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, 405), fill: white, stroke: none)

  // ================= (a) 积分器 =================
  ax(47, 305, 420, 12)
  pl(((47, 305), (258, 38)), stroke: st(cblue, 2.2pt))
  gdot(146, 183)
  gdot(222, 85)
  // 辅助虚线
  gdash((222, 91), (222, 183))
  gdash((152, 183), (222, 183))
  // Δt 水平双向箭头与标签
  darrow((146, 199), (222, 199))
  txt(184, 226, [$Δ t$], size: 12pt)
  // Δy 竖直双向箭头与标签
  darrow((244, 92), (244, 176))
  txt(270, 132, [$Δ y$], size: 12pt)
  txt(235, 378, [(a)], size: 12pt)

  // ================= (b) 积分器 + 一阶惯性 =================
  ax(490, 305, 862, 12)
  // 初始切线（灰色虚线）
  gdash((605, 300), (730, 148))
  // 响应曲线：先平后斜
  pl(
    ((490, 304), (510, 303), (530, 300), (550, 292), (570, 280), (590, 262), (610, 242), (630, 220), (650, 196), (670, 170), (690, 144), (712, 116), (734, 88), (756, 62), (780, 44), (805, 36), (821, 35)),
    stroke: st(cblue, 2.2pt),
  )
  // 切线在 t 轴上的截距点
  gdot(605, 300)
  gdot(730, 148)
  gdot(800, 60)
  // 辅助虚线
  gdash((605, 300), (605, 322))
  gdash((800, 60), (800, 148))
  gdash((730, 148), (808, 148))
  // T 水平箭头
  darrow((494, 320), (605, 320))
  txt(548, 345, [$T$], size: 12pt)
  // Δt、Δy
  darrow((732, 156), (800, 156))
  txt(766, 182, [$Δ t$], size: 12pt)
  darrow((820, 64), (820, 142))
  txt(850, 104, [$Δ y$], size: 12pt)
  txt(675, 378, [(b)], size: 12pt)

  // ================= (c) 一阶低通 =================
  ax(952, 305, 1330, 12)
  // 稳态渐近线 y∞
  gdash((990, 86), (1300, 86))
  // 指数响应曲线
  let curve-c = ()
  for i in range(0, 61) {
    let x = 952 + i * 6
    let yy = 305 - 217 * (1 - calc.exp(-(x - 952) / 62))
    curve-c.push((x, yy))
  }
  pl(curve-c, stroke: st(cblue, 2.2pt))
  // 初始切线（灰色虚线）
  gdash((952, 305), (1150, 92))
  // 圆点
  gdot(952, 305)
  gdot(1006, 218)
  gdot(1060, 160)
  gdot(1148, 90)
  gdot(1268, 88)
  // 辅助虚线
  gdash((1006, 218), (1006, 305))
  gdash((952, 322), (1006, 322))
  gdash((1060, 160), (1060, 72))
  gdash((1148, 90), (1148, 72))
  // Δt、Δy
  darrow((956, 322), (1004, 322))
  txt(980, 345, [$Δ t$], size: 12pt)
  darrow((1024, 224), (1024, 300))
  txt(1050, 262, [$Δ y$], size: 12pt)
  // T 水平箭头
  darrow((1064, 74), (1144, 74))
  txt(1104, 52, [$T$], size: 12pt)
  // y∞ 竖直箭头
  darrow((1268, 92), (1268, 300))
  txt(1296, 194, [$y_∞$], size: 12pt)
  txt(1113, 378, [(c)], size: 12pt)
})
