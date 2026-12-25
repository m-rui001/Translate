// =====================================================================
// 图 ch15_fig05 —— 舰船特征提取流程（F5 → CNN → F5M → 最大池化 → F6 → 展平）
// 原图 727×238：a 输入特征立方体 19×19×512；b F5M 19×19×N；
// c F6 [19/S]×[19/S]×N；d 输入向量（蓝色节点）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 727
#let H = 238
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 立方体：正面 (x0,y0)-(x1,y1)，右上偏移 d
#let cube(x0, y0, x1, y1, facefill, topfill, sidefill, d: 20) = {
  poly(((x0, y0), (x0 + d, y0 - d), (x1 + d, y0 - d), (x1, y0)), fill: topfill, stroke: rgb("#555555"))
  poly(((x1, y0), (x1 + d, y0 - d), (x1 + d, y1 - d), (x1, y1)), fill: sidefill, stroke: rgb("#555555"))
  rect(x0, y0, x1, y1, fill: facefill, stroke: rgb("#555555"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // a 输入立方体（浅蓝）
  cube(18, 62, 112, 156, rgb("#dce6f0"), rgb("#f0f6fa"), rgb("#c8dce8"), d: 26)
  txt(64, 110, [$bold("F")_5$], size: 13pt)
  txt(64, 186, [$19 times 19 times 512$], size: 10pt)
  txt(64, 224, [a], size: 10pt)

  // 灰色粗箭头 1 + CNN (1×1×N)
  arr((146, 116), (214, 116), stroke: 7pt, fill: rgb("#909090"), scale: 1.0)
  txt(180, 58, [CNN], size: 10pt, weight: "bold")
  txt(180, 76, [$(1 times 1 times N)$], size: 9pt)

  // b F5M（浅橙立方体）
  cube(228, 62, 322, 156, rgb("#f8d8b8"), rgb("#fce8d0"), rgb("#f0c8a0"), d: 26)
  txt(276, 28, [$bold("F")_5M$], size: 13pt)
  txt(276, 186, [$19 times 19 times N$], size: 10pt)
  txt(276, 224, [b], size: 10pt)

  // 灰色粗箭头 2 + 最大池化 (S×S)
  arr((360, 116), (440, 116), stroke: 7pt, fill: rgb("#909090"), scale: 1.0)
  txt(400, 58, [最大池化], size: 10pt, weight: "bold")
  txt(400, 76, [$(S times S)$], size: 9pt)

  // c F6（小橙色立方体）
  cube(452, 88, 500, 132, rgb("#f8d8b8"), rgb("#fce8d0"), rgb("#f0c8a0"), d: 14)
  txt(478, 44, [$bold("F")_6$], size: 13pt)
  txt(486, 160, [$[19 \/ S] times [19 \/ S] times N$], size: 10pt)
  txt(486, 224, [c], size: 10pt)

  // 灰色粗箭头 3 + 展平
  arr((542, 110), (622, 110), stroke: 7pt, fill: rgb("#909090"), scale: 1.0)
  txt(580, 82, [展平], size: 10pt, weight: "bold")

  // d 输入向量（蓝色节点列 + 省略号）
  txt(676, 22, [输入向量], size: 10pt, weight: "bold")
  let blue = rgb("#4a7ec8")
  for i in range(5) {
    circ(676, 44 + i * 26, 10, fill: blue, stroke: none)
  }
  for dy in range(3) {
    circ(676, 178 + dy * 7, 1.8, fill: black, stroke: none)
  }
  circ(676, 214, 10, fill: blue, stroke: none)
  txt(676, 234 - 2, [d], size: 10pt)
})
