// ============================================================
// 图 9.2 轮廓增强漏斗图（Contour-Enhanced Funnel Plot）
// 原图：ch09_ch09-0059_0_unnamed-chunk-214-1.png（1536×1152）
// 灰色显著性等值区域（p<0.1 / 0.05 / 0.01）叠加漏斗虚线与 18 个研究点。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1536
#let H = 1152
#let k = kit(W, H, wcm: 13.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 13.0cm, height: 13.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let studies = (
  (0.1825, 0.1178), (0.4219, 0.1448), (0.2840, 0.1680), (0.1036, 0.1947),
  (0.3549, 0.1964), (0.6300, 0.1960), (0.5287, 0.2105), (0.7249, 0.2247),
  (0.6126, 0.2267), (0.3884, 0.2308), (0.5407, 0.2443), (0.6000, 0.2490),
  (0.4262, 0.2579), (0.7091, 0.2608), (1.4797, 0.3153), (1.2751, 0.3372),
  (0.5154, 0.3513), (1.7912, 0.3456),
)
#let x0 = 455
#let xs = 510
#let y0 = 190
#let ys = 2050

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(760, 88, [Contour-Enhanced Funnel Plot (Third Wave Psychotherapies)], size: 16pt, weight: "bold")

  // ---- 绘图区背景 ----
  draw.rect(P(158, 157), P(1455, 950), fill: white, stroke: st(ink, 1.0pt))
  draw.rect(P(205, 192), P(1408, 930), fill: rgb("#f2f2f2"), stroke: none)

  // ---- 轮廓显著性区域（左/右） ----
  // 左侧浅灰/深灰带（顶点 x=452）
  draw.line(P(452, 195), P(205, 530), P(205, 930), P(430, 930), close: true, fill: rgb("#d0d0d0"), stroke: none)
  draw.line(P(452, 195), P(205, 655), P(205, 930), P(330, 930), close: true, fill: rgb("#9e9e9e"), stroke: none)
  // 右侧浅灰/深灰带
  draw.line(P(452, 195), P(590, 930), P(880, 930), close: true, fill: rgb("#d0d0d0"), stroke: none)
  draw.line(P(452, 195), P(610, 930), P(715, 930), close: true, fill: rgb("#9e9e9e"), stroke: none)
  // 中部白色未显著区（顶点 452 → 930 底部 x 330..452 等）
  draw.line(P(452, 195), P(430, 930), P(330, 930), close: true, fill: white, stroke: none)

  // ---- 漏斗虚线与中心虚线 ----
  draw.line(P(718, 192), P(395, 928), stroke: st(ink, 1.0pt), dash: (3pt, 3pt))
  draw.line(P(718, 192), P(1270, 928), stroke: st(ink, 1.0pt), dash: (3pt, 3pt))
  draw.line(P(718, 192), P(718, 928), stroke: st(ink, 1.0pt), dash: (1.5pt, 3pt))

  // ---- 研究点 ----
  for (g, se) in studies {
    dot(x0 + g * xs, y0 + se * ys, 8.5, fill: rgb("#b0b0b0"), stroke: st(rgb("#222222"), 1.0pt))
  }

  // ---- 图例框 ----
  draw.rect(P(1215, 210), P(1440, 312), fill: white, stroke: st(ink, 1.0pt))
  draw.rect(P(1240, 218), P(1262, 238), fill: rgb("#9e9e9e"), stroke: st(ink, 1.0pt))
  draw.rect(P(1240, 246), P(1262, 266), fill: rgb("#d0d0d0"), stroke: st(ink, 1.0pt))
  draw.rect(P(1240, 274), P(1262, 294), fill: white, stroke: st(ink, 1.0pt))
  txt(1272, 228, [p < 0.1], size: 15pt, anchor: "west", font: "Courier New")
  txt(1272, 256, [p < 0.05], size: 15pt, anchor: "west", font: "Courier New")
  txt(1272, 284, [p < 0.01], size: 15pt, anchor: "west", font: "Courier New")

  // ---- 坐标刻度 ----
  for (x, lab) in ((197, "-0.5"), (455, "0.0"), (718, "0.5"), (976, "1.0"), (1235, "1.5"), (1495, "2.0")) {
    ln((x, 950), (x, 972), stroke: st(ink, 1.0pt))
    txt(x, 1010, lab, size: 11pt)
  }
  for (i, lab) in ((0, "0.00"), (1, "0.05"), (2, "0.10"), (3, "0.15"), (4, "0.20"), (5, "0.25"), (6, "0.30"), (7, "0.35")) {
    let y = 190 + i * 100.5
    ln((136, y), (158, y), stroke: st(ink, 1.0pt))
    txt(104, y, lab, size: 11pt, angle: -90deg)
  }
  txt(30, 560, [Standard Error], size: 12pt, angle: -90deg)
  txt(740, 1108, [Standardised Mean Difference], size: 12pt)
})
