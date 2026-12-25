// =====================================================================
// 图 4.8 —— 带永久支撑结构的最终歧管设计（两视图）
// 原图：figures/fig4.8.jpg（610×359）
// 结构：左右两幅灰色歧管，底部有蓝色支撑底座/支撑层；右图左下角
//       有蓝色的小坐标轴。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 610
#let H = 359
#let kit = kit(W, H, wcm: 12.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let grey = rgb("#9a9a9a")
#let grey2 = rgb("#666666")
#let grey3 = rgb("#c0c0c0")
#let grey4 = rgb("#d8d8d8")
#let blue = rgb("#3f7ab8")
#let blue2 = rgb("#2a5a90")

#let manifold3(cx, kind: 0) = {
  // ---- 蓝色底座/支撑 ----
  if kind == 0 {
    draw.rect(P(cx + 108, 292), P(cx + 240, 314), fill: blue, stroke: 0.6pt + blue2)
    draw.rect(P(cx + 108, 292), P(cx + 168, 318), fill: blue2, stroke: none)
    ell(cx + 142, 292, 20, 7, fill: rgb("#5a9ad0"), stroke: 0.5pt + blue2)
    // 左侧弯管下小支撑
    draw.rect(P(cx + 90, 270), P(cx + 118, 306), fill: blue, stroke: 0.6pt + blue2)
  } else {
    // 左图：主立管下方大圆盘 + 右侧小支撑
    ell(cx + 148, 316, 42, 12, fill: blue2, stroke: 0.6pt + blue2)
    ell(cx + 148, 306, 42, 13, fill: blue, stroke: 0.6pt + blue2)
    draw.rect(P(cx + 78, 262), P(cx + 106, 300), fill: blue, stroke: 0.6pt + blue2)
    draw.rect(P(cx + 220, 280), P(cx + 246, 306), fill: blue, stroke: 0.6pt + blue2)
  }

  // ---- 歧管实体（灰色）----
  // 右后立管
  draw.rect(P(cx + 200, 42), P(cx + 226, 274), fill: grey3, stroke: 0.7pt + grey2)
  ell(cx + 213, 42, 13, 7, fill: grey4, stroke: 0.6pt + grey2)
  ell(cx + 213, 42, 7, 3.5, fill: rgb("#4a4a4a"), stroke: none)
  // 斜向管
  pl(((cx + 170, 44), (cx + 198, 38), (cx + 222, 100), (cx + 216, 158), (cx + 196, 154), (cx + 198, 102)), close: true, fill: grey, stroke: 0.7pt + grey2)
  // 中央立管
  draw.rect(P(cx + 112, 36), P(cx + 180, 310), fill: grey, stroke: 0.7pt + grey2)
  ell(cx + 146, 36, 34, 14, fill: grey3, stroke: 0.7pt + grey2)
  ell(cx + 146, 36, 24, 9, fill: rgb("#3a3a3a"), stroke: 0.5pt + grey2)
  ell(cx + 146, 310, 34, 12, fill: grey2, stroke: 0.7pt + grey2)
  // 左弯管
  pl(((cx + 42, 140), (cx + 62, 116), (cx + 84, 124), (cx + 98, 150), (cx + 98, 302), (cx + 72, 302), (cx + 72, 160), (cx + 56, 146)), close: true, fill: grey, stroke: 0.7pt + grey2)
  ell(cx + 98, 276, 12, 6, fill: grey3, stroke: 0.6pt + grey2)
  // 右侧水平支管三根
  for k in range(3) {
    let y = 102 + k * 40
    draw.rect(P(cx + 180, y), P(cx + 262, y + 26), fill: grey, stroke: 0.7pt + grey2)
    ell(cx + 262, y + 13, 9, 13, fill: grey2, stroke: 0.7pt + grey2)
    ell(cx + 262, y + 13, 5, 7, fill: rgb("#3a3a3a"), stroke: none)
    ell(cx + 180, y + 13, 6, 14, fill: grey3, stroke: 0.5pt + grey2)
  }
  // 左前支管
  draw.rect(P(cx + 50, 174), P(cx + 118, 208), fill: grey, stroke: 0.7pt + grey2)
  ell(cx + 68, 191, 22, 19, fill: grey3, stroke: 0.7pt + grey2)
  ell(cx + 68, 191, 15, 12, fill: rgb("#3a3a3a"), stroke: 0.5pt + grey2)
  // 左后短支管
  draw.rect(P(cx + 38, 136), P(cx + 80, 158), fill: grey3, stroke: 0.7pt + grey2)
  ell(cx + 38, 147, 8, 11, fill: grey, stroke: 0.6pt + grey2)
  // 下部支管
  draw.rect(P(cx + 148, 228), P(cx + 188, 244), fill: grey, stroke: 0.6pt + grey2)
  ell(cx + 148, 236, 7, 9, fill: grey2, stroke: 0.5pt + grey2)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  manifold3(8, kind: 0)
  manifold3(300, kind: 1)
  // 左下角蓝色小坐标轴
  draw.line(P(8, 340), P(30, 340), stroke: st(rgb("#c83a2a"), 1.4pt))
  draw.line(P(8, 340), P(8, 318), stroke: st(rgb("#3a9a3a"), 1.4pt))
  draw.line(P(8, 340), P(-2, 346), stroke: st(rgb("#3a5ac8"), 1.4pt))
})
