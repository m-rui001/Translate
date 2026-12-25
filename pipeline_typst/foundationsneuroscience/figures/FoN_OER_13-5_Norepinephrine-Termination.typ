// ============================================================
//  图：去甲肾上腺素的清除（FoN_OER_13-5_Norepinephrine-Termination，1281x761）
//  去甲肾上腺素经去甲肾上腺素转运体（NET）回收，由 MAO/COMT 降解；
//  突触后膜分布有相应受体。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 761 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 761), fill: white, stroke: none)

  monoamine-panel(u, "Norepinephrine", "Norepinephrine transporter (NET)")

  // 去甲肾上腺素结构式（儿茶酚环 + β-OH 侧链 + 乙胺）
  T(P(790, 505), [去甲肾上腺素], size: 10.5pt)
  let (cx, cy) = (755, 600)
  let R = 33
  let pts = range(6).map(i => P(cx + R * calc.cos(60deg * i - 90deg), cy + R * calc.sin(60deg * i - 90deg)))
  draw.line(..pts, close: true, stroke: 1.2pt + black, fill: none)
  draw.line(P(cx - 22, cy - 22), P(cx + 2, cy - 30), stroke: 0.9pt + black)
  draw.line(P(cx + 25, cy - 8), P(cx + 25, cy + 14), stroke: 0.9pt + black)
  draw.line(P(cx - 25, cy + 14), P(cx - 42, cy + 26), stroke: 1.1pt + black)
  T(P(cx - 54, cy + 34), [HO], size: 8.5pt)
  draw.line(P(cx + 2, cy + 30), P(cx - 4, cy + 52), stroke: 1.1pt + black)
  T(P(cx - 6, cy + 66), [HO], size: 8.5pt)
  // 侧链带 OH
  draw.line(P(cx + 25, cy - 14), P(cx + 55, cy - 30), stroke: 1.1pt + black)
  draw.line(P(cx + 55, cy - 30), P(cx + 78, cy - 14), stroke: 1.1pt + black)
  draw.line(P(cx + 55, cy - 30), P(cx + 58, cy - 54), stroke: 1.1pt + black)
  T(P(cx + 70, cy - 62), [OH], size: 8.5pt)
  T(P(cx + 95, cy - 12), [NH#sub[2]], size: 8.5pt)

  // 图例
  draw.circle(P(110, 80), radius: 0.10, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
  T(P(145, 80), [神经递质], size: 10pt, anchor: "start")
  draw.rect(P(100, 112), P(120, 150), fill: LORANGE, stroke: 1.1pt + ORANGE, radius: 0.04)
  T(P(145, 130), [受体], size: 10pt, anchor: "start")

  T(P(480, 720), [突触前膜], size: 10pt)
  T(P(870, 730), [带受体的突触后膜], size: 10pt)
})
