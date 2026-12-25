// =====================================================================
// 图 4.3 —— 抽壳方块设计在两种不同打印取向下的所需支撑材料
// 原图：figures/fig4.3.jpg（510×367）
// 结构：两幅相同的灰色歧管轴测图，蓝色块状支撑材料分别位于不同
//       区域（左：竖向立管和水平支管下方；右：立管与侧管下方）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 367
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let grey = rgb("#9a9a9a")
#let grey2 = rgb("#666666")
#let grey3 = rgb("#c8c8c8")
#let grey4 = rgb("#dedede")
#let blue = rgb("#3f7ab8")
#let blue2 = rgb("#2a5a90")
#let blue3 = rgb("#6aa0d0")

// 单个歧管（按 cx 平移，支撑布置由 kind 控制）
#let manifold(cx, kind: 0) = {
  // ---- 蓝色支撑（先画，位于实体后方/下方）----
  if kind == 0 {
    // 左侧：两根方形支撑柱 + 底部大块
    draw.rect(P(cx + 8, 244), P(cx + 44, 328), fill: blue, stroke: 0.6pt + blue2)
    draw.rect(P(cx + 44, 258), P(cx + 122, 328), fill: blue, stroke: 0.6pt + blue2)
    draw.rect(P(cx + 70, 282), P(cx + 112, 328), fill: blue2, stroke: none)
    draw.rect(P(cx + 130, 306), P(cx + 160, 342), fill: blue, stroke: 0.6pt + blue2)
    // 顶部弯管下方的支撑
    draw.rect(P(cx + 26, 122), P(cx + 58, 196), fill: blue, stroke: 0.6pt + blue2)
  } else {
    // 右侧布置：三根水平支管下方大块 + 立管下方
    draw.rect(P(cx + 186, 236), P(cx + 232, 318), fill: blue, stroke: 0.6pt + blue2)
    draw.rect(P(cx + 138, 258), P(cx + 186, 336), fill: blue, stroke: 0.6pt + blue2)
    draw.rect(P(cx + 110, 280), P(cx + 138, 322), fill: blue2, stroke: none)
    // 立管下方圆环
    ell(cx + 150, 322, 30, 10, fill: blue, stroke: 0.6pt + blue2)
    // 右后方立管下方
    ell(cx + 206, 282, 20, 8, fill: blue, stroke: 0.6pt + blue2)
    // 左侧弯管下方小块
    draw.rect(P(cx + 132, 196), P(cx + 160, 244), fill: blue, stroke: 0.6pt + blue2)
  }

  // ---- 歧管实体（灰色）----
  // 后方立管（细）
  draw.rect(P(cx + 200, 60), P(cx + 224, 232), fill: grey3, stroke: 0.7pt + grey2)
  ell(cx + 212, 60, 12, 6, fill: grey4, stroke: 0.6pt + grey2)
  ell(cx + 212, 60, 6, 3, fill: grey, stroke: none)
  // 斜向管（上右）
  pl(((cx + 152, 42), (cx + 178, 38), (cx + 200, 96), (cx + 196, 150), (cx + 178, 148), (cx + 180, 98)), close: true, fill: grey, stroke: 0.7pt + grey2)
  // 中央主立管（粗）
  draw.rect(P(cx + 108, 46), P(cx + 172, 232), fill: grey, stroke: 0.7pt + grey2)
  ell(cx + 140, 46, 32, 13, fill: grey3, stroke: 0.7pt + grey2)
  ell(cx + 140, 46, 22, 8, fill: rgb("#3a3a3a"), stroke: 0.5pt + grey2)
  ell(cx + 140, 232, 32, 11, fill: grey2, stroke: 0.7pt + grey2)
  // 左上弯管
  pl(((cx + 96, 80), (cx + 116, 62), (cx + 134, 74), (cx + 132, 98), (cx + 112, 128), (cx + 84, 132), (cx + 84, 112), (cx + 96, 104)), close: true, fill: grey, stroke: 0.7pt + grey2)
  ell(cx + 90, 120, 12, 8, fill: grey3, stroke: 0.7pt + grey2)
  ell(cx + 90, 120, 6, 4, fill: rgb("#3a3a3a"), stroke: none)
  // 水平支管（朝右三根）
  for k in range(3) {
    let y = 110 + k * 32
    draw.rect(P(cx + 172, y), P(cx + 240, y + 22), fill: grey, stroke: 0.7pt + grey2)
    ell(cx + 240, y + 11, 8, 11, fill: grey2, stroke: 0.7pt + grey2)
    ell(cx + 240, y + 11, 4, 6, fill: rgb("#3a3a3a"), stroke: none)
    ell(cx + 172, y + 11, 5, 12, fill: grey3, stroke: 0.5pt + grey2)
  }
  // 左前水平支管（大，朝前）
  draw.rect(P(cx + 52, 150), P(cx + 118, 190), fill: grey, stroke: 0.7pt + grey2)
  ell(cx + 68, 170, 24, 20, fill: grey3, stroke: 0.7pt + grey2)
  ell(cx + 68, 170, 16, 13, fill: rgb("#3a3a3a"), stroke: 0.5pt + grey2)
  // 左后短管
  draw.rect(P(cx + 46, 96), P(cx + 86, 116), fill: grey3, stroke: 0.7pt + grey2)
  ell(cx + 46, 106, 7, 10, fill: grey, stroke: 0.6pt + grey2)
  // 底部支管（前下）
  draw.rect(P(cx + 160, 200), P(cx + 196, 214), fill: grey, stroke: 0.6pt + grey2)
  ell(cx + 160, 207, 6, 8, fill: grey2, stroke: 0.5pt + grey2)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  manifold(6, kind: 0)
  manifold(240, kind: 1)
})
