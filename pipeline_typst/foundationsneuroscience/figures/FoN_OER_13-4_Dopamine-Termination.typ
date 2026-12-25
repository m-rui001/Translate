// ============================================================
//  图：多巴胺的清除（FoN_OER_13-4_Dopamine-Termination，1281x761）
//  多巴胺经多巴胺转运体（DAT）回收，被 MAO/COMT 降解；
//  突触后膜分布有多巴胺受体。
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

  monoamine-panel(u, "Dopamine", "Dopamine transporter (DAT)")

  // 多巴胺结构式（苯环 + 两个羟基 + 乙胺侧链）
  T(P(790, 520), [多巴胺], size: 10.5pt)
  let (cx, cy) = (760, 610)
  let R = 34
  let pts = range(6).map(i => P(cx + R * calc.cos(60deg * i - 90deg), cy + R * calc.sin(60deg * i - 90deg)))
  draw.line(..pts, close: true, stroke: 1.2pt + black, fill: none)
  // 芳香双键
  draw.line(P(cx - 22, cy - 22), P(cx + 2, cy - 30), stroke: 0.9pt + black)
  draw.line(P(cx + 25, cy - 8), P(cx + 25, cy + 14), stroke: 0.9pt + black)
  // 两个 OH
  draw.line(P(cx - 25, cy + 14), P(cx - 42, cy + 26), stroke: 1.1pt + black)
  T(P(cx - 54, cy + 34), [HO], size: 8.5pt)
  draw.line(P(cx + 2, cy + 30), P(cx - 4, cy + 52), stroke: 1.1pt + black)
  T(P(cx - 6, cy + 66), [OH], size: 8.5pt)
  // 侧链：CH2-CH2-NH2
  draw.line(P(cx + 25, cy - 14), P(cx + 55, cy - 30), stroke: 1.1pt + black)
  draw.line(P(cx + 55, cy - 30), P(cx + 78, cy - 14), stroke: 1.1pt + black)
  T(P(cx + 95, cy - 12), [NH#sub[2]], size: 8.5pt)

  // 图例
  draw.circle(P(110, 80), radius: 0.10, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
  T(P(145, 80), [神经递质], size: 10pt, anchor: "start")
  draw.rect(P(100, 112), P(120, 150), fill: LORANGE, stroke: 1.1pt + ORANGE, radius: 0.04)
  T(P(145, 130), [受体], size: 10pt, anchor: "start")

  T(P(480, 720), [突触前膜], size: 10pt)
  T(P(870, 730), [带受体的突触后膜], size: 10pt)
})
