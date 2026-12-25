// ============================================================
// 图 3.3 标准化均数差为 1（两组正态分布，标准差与样本量相等）
// 原图：ch03_ch03-0142_0_smd_sep.png（2544×1217）
// 两条等宽正态曲线、均值虚线、SMD 与 s1/s2/spooled 标注。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray

#let W = 2544
#let H = 1217
#let k = kit(W, H, wcm: 14.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let arr = k.arr
#let vline = k.vline

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 几何参数（原图像素坐标）
#let base-y = 1101
#let peak-y = 253
#let mu1 = 1126
#let mu2 = 1369
#let sigma = 300
// 正态曲线采样
#let gauss(mu) = range(0, 240).map(i => {
  let x = 80 + i * 10
  let y = base-y - (base-y - peak-y) * calc.exp(-((x - mu) * (x - mu)) / (2 * sigma * sigma))
  (x, y)
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 两条正态分布曲线 ----
  let c1 = gauss(mu1)
  let c2 = gauss(mu2)
  draw.line(..c1.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#808080"), 1.2pt))
  draw.line(..c2.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#808080"), 1.2pt))

  // ---- 基线（带箭头） ----
  arr((110, base-y), (2520, base-y), t: 1.3pt, scale: 0.7)

  // ---- 均值处竖直点线 ----
  vline(mu1, 105, base-y, col: rgb("#444444"), t: 0.9pt, dash: (0.6pt, 1.6pt))
  vline(mu2, 105, base-y, col: rgb("#444444"), t: 0.9pt, dash: (0.6pt, 1.6pt))

  // ---- SMD = 1.0 双箭头（顶部） ----
  arr((mu1, 88), (mu2, 88), t: 0.9pt, scale: 0.55, both: true)
  txt((mu1 + mu2) / 2, 62, [$italic("SMD") = 1.0$], size: 11pt)

  // ---- s1 / s2 / spooled 双向箭头（中部） ----
  let ymid = 578
  arr((832, ymid), (mu1, ymid), t: 1.0pt, scale: 0.6, both: true)
  arr((mu2, ymid), (1722, ymid), t: 1.0pt, scale: 0.6, both: true)
  txt(950, 618, [$s_1$], size: 10pt)
  txt(1605, 618, [$s_2$], size: 10pt)
  txt((mu1 + mu2) / 2, 618, [$s_1 = s_2 = s_("pooled")$], size: 10pt)

  // ---- 基线下方均值标注 ----
  txt(mu1, 1152, [$overline(x)_1$], size: 10pt)
  txt(mu2, 1152, [$overline(x)_2$], size: 10pt)
})
