// ============================================================
// 图 9.4 Trim & Fill 漏斗图（左：全部研究；右：剔除离群研究）
// 原图：ch09_ch09-0089... 实际文件 ch09_ch09-0152_0_unnamed-chunk-228-1.png（2304×960）
// 灰色轮廓显著性区域 + 漏斗虚线 + 18 个研究点（左）与 14 个点（右）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 2304
#let H = 960
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 18 项研究 (效应量, 标准误)
#let studies = (
  (0.1825, 0.1178), (0.4219, 0.1448), (0.2840, 0.1680), (0.1036, 0.1947),
  (0.3549, 0.1964), (0.6300, 0.1960), (0.5287, 0.2105), (0.7249, 0.2247),
  (0.6126, 0.2267), (0.3884, 0.2308), (0.5407, 0.2443), (0.6000, 0.2490),
  (0.4262, 0.2579), (0.7091, 0.2608), (1.4797, 0.3153), (1.2751, 0.3372),
  (0.5154, 0.3513), (1.7912, 0.3456),
)
#let outliers = (14, 15, 17, 16) // Shapiro/Kang/Danitz/Ratanasiripong 等

#let panel(ox, title, removed: false) = {
  let x0 = ox + 397
  let xs = 242
  let y0 = 139
  let ys = 800
  let px(x) = x0 + x * xs
  let py(se) = y0 + se * ys
  // 标题
  txt(ox + 457, 84, title, size: 14pt, weight: "bold")

  // 背景灰色区域
  draw.rect(P(ox + 28, 185), P(ox + 888, 735), fill: rgb("#f0f0f0"), stroke: none)

  // 白色楔形与两侧灰色轮廓带（顶点约在 x=ox+392）
  let ax = ox + 392
  draw.line(P(ax, 190), P(ox + 360, 735), P(ox + 450, 735), close: true, fill: rgb("#d0d0d0"), stroke: none)
  draw.line(P(ax, 190), P(ox + 385, 735), P(ox + 430, 735), close: true, fill: rgb("#9e9e9e"), stroke: none)
  draw.line(P(ax, 190), P(ox + 390, 735), P(ox + 445, 735), close: true, fill: white, stroke: none)
  draw.line(P(ax, 190), P(ox + 480, 735), P(ox + 560, 735), close: true, fill: rgb("#d0d0d0"), stroke: none)
  draw.line(P(ax, 190), P(ox + 462, 735), P(ox + 520, 735), close: true, fill: rgb("#9e9e9e"), stroke: none)
  draw.line(P(ax, 190), P(ox + 465, 735), P(ox + 505, 735), close: true, fill: white, stroke: none)

  // 漏斗虚线（中心约 0.52）
  let fx = px(0.52)
  draw.line(P(fx, 175), P(px(0.05), 720), stroke: st(ink, 0.7pt), dash: (2pt, 2pt))
  draw.line(P(fx, 175), P(px(1.05), 720), stroke: st(ink, 0.7pt), dash: (2pt, 2pt))
  draw.line(P(fx, 175), P(fx, 720), stroke: st(ink, 0.7pt), dash: (1.4pt, 2pt))
  draw.line(P(px(0.55), 175), P(px(0.55), 720), stroke: st(ink, 0.7pt), dash: (0.8pt, 2pt))

  // 研究点
  for i in range(studies.len()) {
    let (g, se) = studies.at(i)
    if removed and i in outliers { continue }
    let filled = g > 0.3
    dot(px(g), py(se), 9.5,
      fill: if filled { rgb("#a8a8a8") } else { white },
      stroke: st(rgb("#222222"), 0.9pt))
  }

  // 图例
  draw.rect(P(ox + 680, 205), P(ox + 875, 320), fill: white, stroke: st(ink, 0.9pt))
  draw.rect(P(ox + 700, 215), P(ox + 718, 232), fill: rgb("#a8a8a8"), stroke: st(ink, 0.7pt))
  draw.rect(P(ox + 700, 242), P(ox + 718, 259), fill: white, stroke: st(ink, 0.7pt))
  draw.rect(P(ox + 700, 269), P(ox + 718, 286), fill: white, stroke: st(ink, 0.7pt))
  txt(ox + 726, 223, [p < 0.1], size: 11pt, anchor: "west", font: "Courier New")
  txt(ox + 726, 250, [p < 0.05], size: 11pt, anchor: "west", font: "Courier New")
  txt(ox + 726, 277, [p < 0.01], size: 11pt, anchor: "west", font: "Courier New")

  // 边框
  draw.rect(P(ox + 28, 150), P(ox + 885, 754), fill: none, stroke: st(ink, 1.0pt))
  // 刻度
  for (v, lab) in ((-1.5, "-1.5"), (-1.0, "-1.0"), (-0.5, "-0.5"), (0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0"), (1.5, "1.5"), (2.0, "2.0")) {
    let x = px(v)
    ln((x, 754), (x, 775), stroke: st(ink, 0.9pt))
    txt(x, 806, lab, size: 11pt)
  }
  for (se, lab) in ((0.05, "0.05"), (0.15, "0.15"), (0.25, "0.25"), (0.35, "0.35")) {
    let y = py(se)
    ln((ox + 8, y), (ox + 28, y), stroke: st(ink, 0.9pt))
    txt(ox - 14, y, lab, size: 11pt, angle: -90deg)
  }
  txt(ox - 62, 420, [Standard Error], size: 12pt, angle: -90deg)
  txt(ox + 457, 905, [Standardised Mean Difference], size: 12pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(0, [Funnel Plot (Trim & Fill Method)])
  panel(1152, [Funnel Plot (Trim & Fill Method) - Outliers Removed], removed: true)
})
