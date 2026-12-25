// ============================================================
//  图：5-羟色胺的清除（FoN_OER_13-6_Serotonin-Termination，1281x761）
//  5-羟色胺经 5-羟色胺转运体（SERT）回收，被 MAO 降解；
//  突触后膜分布有 5-羟色胺受体。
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

  monoamine-panel(u, "Serotonin", "Serotonin transporter (SERT)")

  // 5-羟色胺结构式（吲哚环：苯环 + 含 NH 的五元环；5 位 OH；乙胺侧链）
  T(P(790, 510), [5-羟色胺], size: 10.5pt)
  let (cx, cy) = (755, 610)
  let R = 32
  let pts = range(6).map(i => P(cx + R * calc.cos(60deg * i - 90deg), cy + R * calc.sin(60deg * i - 90deg)))
  draw.line(..pts, close: true, stroke: 1.2pt + black, fill: none)
  draw.line(P(cx - 22, cy - 22), P(cx + 2, cy - 30), stroke: 0.9pt + black)
  draw.line(P(cx + 25, cy - 8), P(cx + 25, cy + 14), stroke: 0.9pt + black)
  // 五元环（吲哚）
  draw.line(P(cx + 25, cy - 14), P(cx + 52, cy - 24), P(cx + 62, cy + 2), P(cx + 36, cy + 22), P(cx + 25, cy + 14), close: true, stroke: 1.1pt + black, fill: none)
  T(P(cx + 62, cy + 8), [NH], size: 8.5pt)
  // 5 位羟基
  draw.line(P(cx - 25, cy - 14), P(cx - 42, cy - 26), stroke: 1.1pt + black)
  T(P(cx - 54, cy - 34), [HO], size: 8.5pt)
  // 乙胺侧链
  draw.line(P(cx + 52, cy - 24), P(cx + 76, cy - 38), stroke: 1.1pt + black)
  draw.line(P(cx + 76, cy - 38), P(cx + 96, cy - 22), stroke: 1.1pt + black)
  T(P(cx + 112, cy - 18), [NH#sub[2]], size: 8.5pt)

  // 图例
  draw.circle(P(110, 80), radius: 0.10, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
  T(P(145, 80), [神经递质], size: 10pt, anchor: "start")
  draw.rect(P(100, 112), P(120, 150), fill: LORANGE, stroke: 1.1pt + ORANGE, radius: 0.04)
  T(P(145, 130), [受体], size: 10pt, anchor: "start")

  T(P(480, 720), [突触前膜], size: 10pt)
  T(P(870, 730), [带受体的突触后膜], size: 10pt)
})
