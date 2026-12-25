// =====================================================================
// 图 4.6 —— 方块歧管及熔化零件单层时的激光扫描过程示意
// 原图：figures/fig4.6.jpg（677×267）
// 结构：左：深灰方块（顶面大圆孔与两个小孔，侧面若干孔）；右：蓝灰
//       薄板，顶面布满蓝色斜向扫描线（填充图案），中央大圆孔与两
//       个小圆孔保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 267
#let kit = kit(W, H, wcm: 13.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let dg = rgb("#5a5a66")
#let dg2 = rgb("#3a3a44")
#let dg3 = rgb("#7a7a88")
#let hatchc = rgb("#3f5f9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：方块 =================
  // 顶面
  pl(((30, 62), (186, 16), (354, 66), (200, 116)), close: true, fill: dg3, stroke: 0.7pt + dg2)
  // 正面（左）
  pl(((30, 62), (200, 116), (200, 256), (30, 200)), close: true, fill: dg, stroke: 0.7pt + dg2)
  // 右侧面
  pl(((200, 116), (354, 66), (354, 200), (200, 256)), close: true, fill: dg2, stroke: 0.7pt + dg2)
  // 顶面大圆孔
  ell(196, 66, 40, 18, fill: rgb("#4a4a52"), stroke: 0.6pt + rgb("#2a2a30"))
  ell(196, 62, 32, 14, fill: rgb("#666670"), stroke: 0.5pt + rgb("#3a3a44"))
  // 顶面小孔
  ell(122, 56, 9, 4, fill: rgb("#4a4a52"), stroke: none)
  ell(286, 56, 9, 4, fill: rgb("#4a4a52"), stroke: none)
  // 正面小孔
  ell(120, 150, 10, 13, fill: rgb("#4a4a52"), stroke: 0.5pt + rgb("#2a2a30"))
  ell(152, 198, 8, 11, fill: rgb("#4a4a52"), stroke: 0.5pt + rgb("#2a2a30"))
  ell(86, 184, 8, 11, fill: rgb("#4a4a52"), stroke: 0.5pt + rgb("#2a2a30"))
  // 右侧面小孔
  ell(270, 140, 9, 13, fill: rgb("#2a2a34"), stroke: 0.5pt + rgb("#1a1a20"))
  ell(304, 176, 8, 11, fill: rgb("#2a2a34"), stroke: 0.5pt + rgb("#1a1a20"))
  ell(250, 206, 7, 9, fill: rgb("#2a2a34"), stroke: 0.5pt + rgb("#1a1a20"))

  // ================= 右：扫描层（薄板）=================
  // 顶面（浅蓝灰，带斜向扫描线）
  let top = ((400, 108), (504, 78), (660, 122), (562, 156))
  pl(top, close: true, fill: rgb("#9aa8bc"), stroke: 0.7pt + rgb("#5a6a80"))
  // 斜向扫描线（填充图案）
  // 用扫描线在顶面平行四边形内的裁剪：对每个 t 求与四边交点
  // 简化：沿 (400,108)->(562,156) 方向画若干平行线，用边界框限制
  for k in range(0, 44) {
    let yy = 80 + k * 1.8
    // 顶面近似范围：左边界 x 随 y 变化
    let xl = 400 + (yy - 108) / (156 - 108) * (562 - 400)
    let xr = 504 + (yy - 78) / (122 - 78) * (660 - 504)
    if xr > xl {
      ln((xl, yy), (xr, yy), stroke: st(hatchc, 0.55pt))
    }
  }
  // 红色激光点
  circle(566, 120, 3, fill: rgb("#d83a2a"), stroke: none)
  // 正面（左前侧面，深蓝灰）
  pl(((400, 108), (562, 156), (562, 186), (400, 138)), close: true, fill: dg, stroke: 0.7pt + dg2)
  // 右侧面
  pl(((562, 156), (660, 122), (660, 152), (562, 186)), close: true, fill: dg2, stroke: 0.7pt + dg2)
  // 顶面大圆孔（深灰）
  ell(540, 120, 34, 15, fill: dg, stroke: 0.6pt + dg2)
  ell(540, 117, 27, 11, fill: rgb("#4a4a54"), stroke: 0.5pt + rgb("#2a2a30"))
  // 顶面小孔
  ell(486, 94, 9, 4, fill: dg, stroke: 0.5pt + dg2)
  ell(606, 108, 9, 4, fill: dg, stroke: 0.5pt + dg2)

  // 小坐标轴（左下）
  draw.line(P(8, 248), P(28, 248), stroke: st(rgb("#c83a2a"), 1.2pt))
  draw.line(P(8, 248), P(8, 228), stroke: st(rgb("#3a9a3a"), 1.2pt))
  draw.line(P(8, 248), P(-2, 256), stroke: st(rgb("#3a5ac8"), 1.2pt))
})
