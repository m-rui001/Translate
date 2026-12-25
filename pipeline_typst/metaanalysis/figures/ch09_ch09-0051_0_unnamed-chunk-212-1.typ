// ============================================================
// 图 9.1 漏斗图（Funnel Plot: Third Wave Psychotherapies）
// 原图：ch09_ch09-0051_0_unnamed-chunk-212-1.png（1536×1152）
// 18 项研究的效应量–标准误散点、漏斗虚线（±1.96 SE）与中心效应虚线。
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

// 18 项研究：(名称, 效应量, 标准误)
#let studies = (
  ([de Vibe et al.], 0.1825, 0.1178), ([Frazier et al.], 0.4219, 0.1448),
  ([Hintz et al.], 0.2840, 0.1680), ([Kuhlmann et al.], 0.1036, 0.1947),
  ([Cavanagh et al.], 0.3549, 0.1964), ([Frogeli et al.], 0.6300, 0.1960),
  ([Hazlett-Stevens & Oren], 0.5287, 0.2105), ([Gallego et al.], 0.7249, 0.2247),
  ([Song & Lindquist], 0.6126, 0.2267), ([Lever Taylor et al.], 0.3884, 0.2308),
  ([Phang et al.], 0.5407, 0.2443), ([Warnecke et al.], 0.6000, 0.2490),
  ([Rasanen et al.], 0.4262, 0.2579), ([Call et al.], 0.7091, 0.2608),
  ([Shapiro et al.], 1.4797, 0.3153), ([Kang et al.], 1.2751, 0.3372),
  ([Ratanasiripong], 0.5154, 0.3513), ([DanitzOrsillo], 1.7912, 0.3456),
)
#let x0 = 455
#let xs = 510
#let y0 = 190
#let ys = 2050
#let xp(v) = x0 + v * xs
#let yp(se) = y0 + se * ys

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(740, 88, [Funnel Plot (Third Wave Psychotherapies)], size: 17pt, weight: "bold")

  // ---- 绘图区边框 ----
  draw.rect(P(158, 157), P(1455, 950), fill: none, stroke: st(ink, 1.0pt))

  // ---- 漏斗虚线与中心实线 ----
  draw.line(P(718, 190), P(395, 928), stroke: st(ink, 1.0pt), dash: (3pt, 3pt))
  draw.line(P(718, 190), P(1270, 928), stroke: st(ink, 1.0pt), dash: (3pt, 3pt))
  draw.line(P(718, 190), P(718, 928), stroke: st(ink, 1.0pt), dash: (1.5pt, 3pt))

  // ---- 研究点与标签 ----
  for s in studies {
    let (nm, g, se) = s
    let x = xp(g)
    let y = yp(se)
    dot(x, y, 8.5, fill: rgb("#b0b0b0"), stroke: st(rgb("#333333"), 1.0pt))
    txt(x - 22, y - 2, nm, size: 9.2pt, anchor: "east")
  }

  // ---- 坐标轴刻度 ----
  for (x, lab) in ((197, "-0.5"), (455, "0.0"), (718, "0.5"), (976, "1.0"), (1235, "1.5"), (1495, "2.0")) {
    ln((x, 950), (x, 970), stroke: st(ink, 1.0pt))
    txt(x, 1008, lab, size: 11pt)
  }
  for (i, lab) in ((0, "0.00"), (1, "0.05"), (2, "0.10"), (3, "0.15"), (4, "0.20"), (5, "0.25"), (6, "0.30"), (7, "0.35")) {
    let y = 190 + i * 100.5
    ln((136, y), (158, y), stroke: st(ink, 1.0pt))
    txt(104, y, lab, size: 11pt, angle: -90deg)
  }
  txt(30, 560, [Standard Error], size: 12pt, angle: -90deg)
  txt(740, 1108, [Standardised Mean Difference], size: 12pt)
})
