// =====================================================================
// 图 5.1 —— 固体地球对潮汐、气压及其他类型扰动的孔隙弹性响应及井中水位变化
// 原图：figures/fig-5-1.png（680×300）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 300
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 8.5pt, lang: "zh", region: "cn")
#let fs = 8.5pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部：行星引力
  circle(340, 58, 52, fill: ink, stroke: none)
  txt(340, 58, [行星引力], size: fs + 1pt, fill: white, weight: "bold")

  // 三类扰动载荷
  rect(18, 152, 190, 212, fill: white, stroke: st(ink, 0.9pt), radius: 4pt)
  txt(104, 182, [气压负荷], size: fs)
  rect(212, 152, 436, 212, fill: rgb("#dcecf5"), stroke: st(dblue, 0.9pt), radius: 4pt)
  txt(324, 182, [海洋潮汐], size: fs)
  rect(458, 142, 650, 214, fill: rgb("#f2e3b3"), stroke: st(ocher, 0.9pt), radius: 26pt)
  txt(554, 178, [固体地球潮汐], size: fs - 0.5pt)

  // 顶部向海洋潮汐与固体地球潮汐的箭头
  arr((312, 96), (300, 146), col: ink, t: 1.2pt, scale: 0.55)
  arr((370, 96), (440, 138), col: ink, t: 1.2pt, scale: 0.55)

  // 向下进入井中水位
  arr((104, 216), (104, 250), col: ink, t: 1.6pt, scale: 0.55)
  arr((324, 216), (324, 250), col: ink, t: 1.6pt, scale: 0.55)
  arr((554, 218), (554, 250), col: ink, t: 1.6pt, scale: 0.55)

  rect(18, 254, 650, 292, fill: rgb("#e8f1f7"), stroke: st(dblue, 1pt), radius: 3pt)
  txt(334, 273, [井中水位变化], size: fs + 1pt, weight: "bold")

  // 右侧影响因素注记
  txt(606, 104, [岩石弹性性质], size: fs - 1pt, fill: dred)
  txt(606, 120, [岩石各向异性], size: fs - 1pt, fill: dred)
  txt(606, 234, [孔隙弹性响应], size: fs - 1pt, fill: dred)
  txt(606, 250, [渗透率评估], size: fs - 1pt, fill: dred)
})
