// =====================================================================
// 图 3.47 —— 低剂量照射（0.1–1.0 Gy）对免疫细胞与内皮细胞的影响
// 原图：pipeline_typst/radiobiology/figures/fig_3.47.png（933×538 px）
// 上部：巨噬细胞（活力与功能维持、IL-1β/TNF-α 与 iNOS/NO 下降）、
// 淋巴细胞（抗炎与凋亡上升）、多形核细胞（趋化/促炎因子下降）；
// 下部：内皮细胞单层（粘附分子改变、TGF-β↑、NF-κB↑、ROS↓、抗氧化↑）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 933
#set page(width: W * 1cm, height: 538 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 不规则绿色细胞（用多个圆叠加）
#let green-cell(cx, cy, s: 1) = {
  for (dx, dy, r) in ((0, 0, 32), (-22, -18, 22), (20, -20, 20), (-26, 16, 24), (24, 18, 22), (0, -30, 18), (0, 28, 20)) {
    draw.circle(P(cx + dx * s, cy + dy * s), radius: r * s * u, fill: rgb(120, 145, 105), stroke: none)
  }
  draw.circle(P(cx - 2 * s, cy - 4 * s), radius: 13 * s * u, fill: rgb(55, 85, 55), stroke: none)
}
// 闪电（灰色三角折线）
#let bolt(x0, y0, s: 1, ang: 0deg) = {
  let pts = ((0, 0), (12, 28), (2, 34), (64, 92), (30, 42), (44, 38), (10, 0))
  let p = ()
  for q in pts { p.push(P(x0 + q.at(0) * s, y0 + q.at(1) * s)) }
  draw.line(..p, fill: rgb(70, 70, 70), stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(933, 538), fill: white, stroke: none)

  // ================= 左右低剂量照射标题与闪电 =================
  draw.content(P(120, 24), text(size: 12pt, weight: "bold")[低剂量照射], anchor: "center")
  draw.content(P(120, 46), text(size: 12pt, weight: "bold")[(0.1 – 1.0 Gy)], anchor: "center")
  bolt(95, 62, s: 1.0)
  draw.content(P(800, 24), text(size: 12pt, weight: "bold")[低剂量照射], anchor: "center")
  draw.content(P(800, 46), text(size: 12pt, weight: "bold")[(0.1 – 1.0 Gy)], anchor: "center")
  bolt(700, 70, s: 1.05)

  // ================= 巨噬细胞 =================
  draw.content(P(348, 92), text(size: 10pt)[高活力与], anchor: "center")
  draw.content(P(348, 112), text(size: 10pt)[功能], anchor: "center")
  green-cell(410, 150, s: 1.0)
  green-cell(310, 245, s: 1.05)
  draw.content(P(272, 158), text(size: 10pt, weight: "bold")[巨噬细胞], anchor: "center")
  // 左侧下调指标
  draw.content(P(155, 192), text(size: 10pt)[↓ IL-1β, TNF-α], anchor: "center")
  draw.content(P(130, 232), text(size: 10pt)[↓ iNOS, NO], anchor: "center")
  draw.line(P(126, 165), P(126, 140), stroke: 2pt + black)
  draw.line(P(126, 140), P(122, 150), stroke: 2pt + black)
  draw.line(P(126, 140), P(130, 150), stroke: 2pt + black)

  // ================= 淋巴细胞 =================
  draw.content(P(612, 100), text(size: 10pt, weight: "bold")[淋巴细胞], anchor: "center")
  draw.circle(P(630, 145), radius: 38 * u, fill: rgb(225, 185, 80), stroke: rgb(180, 140, 50) + 1pt)
  draw.circle(P(635, 148), radius: 14 * u, fill: rgb(170, 120, 60), stroke: none)
  // 上箭头 + 抗炎/凋亡
  draw.line(P(505, 195), P(505, 165), stroke: 2pt + black)
  draw.line(P(505, 165), P(501, 173), stroke: 2pt + black)
  draw.line(P(505, 165), P(509, 173), stroke: 2pt + black)
  draw.content(P(560, 175), text(size: 10pt)[抗炎], anchor: "center")
  draw.content(P(560, 197), text(size: 10pt)[凋亡], anchor: "center")

  // ================= 多形核细胞 =================
  draw.circle(P(590, 258), radius: 38 * u, fill: rgb(230, 190, 190), stroke: rgb(210, 80, 80) + 2pt)
  draw.circle(P(590, 258), radius: 22 * u, fill: rgb(215, 90, 90), stroke: none)
  for a in (20deg, 140deg, 260deg) {
    draw.circle(P(590 + 10 * calc.sin(a), 258 - 10 * calc.cos(a)), radius: 10 * u, fill: rgb(225, 115, 110), stroke: none)
  }
  draw.content(P(635, 302), text(size: 10pt, weight: "bold")[多形核细胞], anchor: "center")
  draw.content(P(700, 238), text(size: 10pt)[趋化因子], anchor: "mid-west")
  draw.content(P(700, 262), text(size: 10pt)[促炎细胞因子], anchor: "mid-west")
  draw.content(P(700, 286), text(size: 10pt)[活化状态], anchor: "mid-west")
  // 右侧大向下箭头
  draw.line(P(882, 232), P(882, 300), stroke: 3pt + black)
  draw.line(P(882, 300), P(876, 286), stroke: 3pt + black)
  draw.line(P(882, 300), P(888, 286), stroke: 3pt + black)

  // ================= 内皮细胞单层 =================
  for i in range(12) {
    let x = 110 + i * 67
    draw.rect(P(x, 320), P(x + 58, 392), fill: rgb(105, 155, 200), stroke: rgb(150, 195, 225) + 1.4pt, radius: 10pt)
    draw.circle(P(x + 29, 344), radius: (9 * u, 14 * u), fill: rgb(65, 115, 165), stroke: none)
  }
  draw.content(P(526, 440), text(size: 11pt, weight: "bold")[内皮细胞], anchor: "center")
  draw.content(P(95, 305), text(size: 10pt)[黏附分子改变], anchor: "center")
  draw.content(P(526, 412), text(size: 10pt)[黏附分子改变], anchor: "center")
  // 左侧 TGF-β 上调
  draw.line(P(32, 352), P(32, 320), stroke: 2pt + black)
  draw.line(P(32, 320), P(28, 328), stroke: 2pt + black)
  draw.line(P(32, 320), P(36, 328), stroke: 2pt + black)
  draw.content(P(72, 337), text(size: 10pt)[TGF-β], anchor: "center")
  // 下方 NF-κB 上调
  draw.line(P(160, 405), P(160, 380), stroke: 2pt + black)
  draw.line(P(160, 380), P(156, 388), stroke: 2pt + black)
  draw.line(P(160, 380), P(164, 388), stroke: 2pt + black)
  draw.content(P(192, 405), text(size: 10pt)[NF-κB], anchor: "center")
  // 右侧 ROS 下调与抗氧化系统上调
  draw.content(P(894, 340), text(size: 10pt)[ROS], anchor: "center")
  draw.line(P(868, 342), P(858, 316), stroke: 2pt + black)
  draw.line(P(858, 316), P(856, 326), stroke: 2pt + black)
  draw.line(P(858, 316), P(866, 322), stroke: 2pt + black)
  draw.content(P(790, 415), text(size: 10pt)[抗氧化系统], anchor: "center")
  draw.line(P(902, 390), P(902, 420), stroke: 2pt + black)
  draw.line(P(902, 420), P(898, 412), stroke: 2pt + black)
  draw.line(P(902, 420), P(906, 412), stroke: 2pt + black)
})
