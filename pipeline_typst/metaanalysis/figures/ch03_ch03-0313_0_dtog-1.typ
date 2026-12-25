// ============================================================
// 图 3.5 不同样本量下 0.2 的校正与未校正 SMD
// 原图：ch03_ch03-0313_0_dtog-1.png（768×384）
// 虚线：Uncorrected SMD（恒为 0.200）；实线：Hedges' g 随样本量上升。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 768
#let H = 384
#let k = kit(W, H, wcm: 9.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let vline = k.vline

#set page(width: 9.0cm, height: 9.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// Hedges' g 曲线采样点（原图像素坐标）
#let gpts = (
  (130, 278), (134, 200), (137, 120), (141, 80), (147, 58), (155, 46),
  (166, 38), (180, 33), (198, 29), (220, 26), (248, 24), (280, 23),
  (320, 22), (360, 22), (384, 22),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  ln((122, 12), (122, 294), stroke: st(ink, 0.9pt))
  ln((122, 294), (445, 294), stroke: st(ink, 0.9pt))

  // ---- 0.200 未校正（粗点线） ----
  ln((110, 26), (384, 26), stroke: st(rgb("#333333"), 1.8pt, dash: (0.1pt, 4pt)))

  // ---- Hedges' g 校正曲线 ----
  draw.line(..gpts.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#6b6b6b"), 1.6pt))

  // ---- 刻度 ----
  for (y, lab) in ((26, "0.200"), (87, "0.175"), (148, "0.150"), (210, "0.125")) {
    txt(112, y, lab, size: 9pt, anchor: "east")
  }
  for (x, lab) in ((122, "0"), (188, "25"), (253, "50"), (319, "75"), (384, "100")) {
    ln((x, 294), (x, 300), stroke: st(ink, 0.7pt))
    txt(x, 320, lab, size: 9pt)
  }
  txt(260, 356, [Sample Size], size: 11pt)

  // ---- 图例 ----
  ln((490, 152), (530, 152), stroke: st(rgb("#333333"), 1.8pt, dash: (0.1pt, 4pt)))
  txt(540, 152, [Uncorrected $italic("SMD")$], size: 10pt, anchor: "west")
  ln((490, 190), (530, 190), stroke: st(rgb("#6b6b6b"), 1.6pt))
  txt(540, 190, [Hedges' $g$], size: 10pt, anchor: "west")
})
