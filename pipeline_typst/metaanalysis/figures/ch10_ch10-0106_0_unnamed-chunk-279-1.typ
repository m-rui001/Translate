// ============================================================
// 图 10.3 研究间异质性 I² 分布图（三水平方差分解）
// 原图：ch10_ch10-0106_0_unnamed-chunk-279-1.png（960×960）
// 左侧为总方差与非抽样误差方差，右侧为 Level 2 / Level 3 的 I² 占比。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 960
#let H = 960
#let k = kit(W, H, wcm: 10.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 10.5cm, height: 10.5cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左栏（抽样误差 + 不可归因方差） ----
  draw.rect(P(157, 77), P(482, 858), fill: rgb("#00a2e8"), stroke: st(ink, 0.8pt))
  draw.rect(P(157, 77), P(482, 87), fill: rgb("#1f5f8b"), stroke: st(ink, 0.8pt))
  // ---- 右栏（Level 2 / Level 3 / Level 1） ----
  draw.rect(P(482, 397), P(812, 858), fill: rgb("#9ae08a"), stroke: st(ink, 0.8pt))
  draw.rect(P(482, 77), P(812, 397), fill: rgb("#1f6c9e"), stroke: st(ink, 0.8pt))
  draw.rect(P(482, 77), P(812, 85), fill: rgb("#4a7040"), stroke: st(ink, 0.8pt))
  // 中缝竖线
  ln((482, 77), (482, 858), stroke: st(ink, 0.8pt))

  // ---- 标题与说明 ----
  txt(480, 42, [Total Variance: 0.302], size: 16pt)
  txt(312, 66, [Sampling Error Variance:], size: 11pt)
  txt(312, 99, [0.004], size: 12pt)
  txt(655, 66, [Level 1:], size: 11pt)
  txt(655, 99, [1.25%], size: 12pt)

  // ---- 左栏文字 ----
  txt(322, 420, [Variance not attributable\ to sampling error:], size: 12pt)
  txt(322, 470, [0.298], size: 12pt)
  txt(322, 498, [$"Total" I^2: 98.75%$], size: 12pt, weight: "bold")

  // ---- 右栏文字 ----
  txt(650, 252, [$I^2_("Level2"): 39.53%$], size: 14pt)
  txt(650, 640, [$I^2_("Level3"): 59.22%$], size: 14pt)

  // ---- 纵轴刻度 ----
  for (pct, lab) in ((0, "0%"), (25, "25%"), (50, "50%"), (75, "75%"), (100, "100%")) {
    let y = 858 - pct / 100 * 781
    ln((145, y), (157, y), stroke: st(ink, 0.9pt))
    txt(126, y, lab, size: 13pt, anchor: "east")
  }
})
