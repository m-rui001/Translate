// =====================================================================
// 图 4.4 —— 针对金属 AM 优化设计后的所需支撑材料
// 原图：figures/fig4.4.jpg（610×358）
// 结构：两幅相同的金属歧管（立管 + 多根水平/弯管），底部小范围
//       蓝色支撑，以及 90° 旋转后的另一种姿态，支撑显著减少。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 610
#let H = 358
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

// 金属歧管（cx 平移；kind 控制支撑）
#let manifold2(cx, kind: 0) = {
  // ---- 蓝色支撑 ----
  if kind == 0 {
    // 立管底部小圆盘
    ell(cx + 140, 314, 22, 8, fill: blue, stroke: 0.6pt + blue2)
    ell(cx + 140, 304, 22, 8, fill: rgb("#5a9ad0"), stroke: 0.6pt + blue2)
  } else {
    // 底部小支撑脚
    ell(cx + 140, 318, 20, 7, fill: blue, stroke: 0.6pt + blue2)
    ell(cx + 212, 278, 12, 5, fill: blue, stroke: 0.6pt + blue2)
    draw.rect(P(cx + 62, 286), P(cx + 86, 312), fill: blue, stroke: 0.6pt + blue2)
    draw.rect(P(cx + 190, 294), P(cx + 214, 324), fill: blue, stroke: 0.6pt + blue2)
  }

  // ---- 实体（灰色金属）----
  // 右后立管
  draw.rect(P(cx + 198, 42), P(cx + 226, 278), fill: grey3, stroke: 0.7pt + grey2)
  ell(cx + 212, 42, 14, 7, fill: grey4, stroke: 0.6pt + grey2)
  ell(cx + 212, 42, 7, 3.5, fill: rgb("#4a4a4a"), stroke: none)
  // 斜向管
  pl(((cx + 170, 46), (cx + 198, 38), (cx + 222, 100), (cx + 216, 160), (cx + 196, 156), (cx + 198, 104)), close: true, fill: grey, stroke: 0.7pt + grey2)
  // 中央立管
  draw.rect(P(cx + 112, 36), P(cx + 178, 312), fill: grey, stroke: 0.7pt + grey2)
  ell(cx + 145, 36, 33, 14, fill: grey3, stroke: 0.7pt + grey2)
  ell(cx + 145, 36, 23, 9, fill: rgb("#3a3a3a"), stroke: 0.5pt + grey2)
  ell(cx + 145, 312, 33, 11, fill: grey2, stroke: 0.7pt + grey2)
  // 左弯管
  pl(((cx + 44, 146), (cx + 64, 122), (cx + 86, 130), (cx + 98, 156), (cx + 98, 306), (cx + 74, 306), (cx + 74, 166), (cx + 58, 152)), close: true, fill: grey, stroke: 0.7pt + grey2)
  ell(cx + 98, 280, 12, 6, fill: grey3, stroke: 0.6pt + grey2)
  // 水平支管（右三根）
  for k in range(3) {
    let y = 104 + k * 40
    draw.rect(P(cx + 178, y), P(cx + 260, y + 26), fill: grey, stroke: 0.7pt + grey2)
    ell(cx + 260, y + 13, 9, 13, fill: grey2, stroke: 0.7pt + grey2)
    ell(cx + 260, y + 13, 5, 7, fill: rgb("#3a3a3a"), stroke: none)
    ell(cx + 178, y + 13, 6, 14, fill: grey3, stroke: 0.5pt + grey2)
  }
  // 左前支管（大，斜向左下）
  draw.rect(P(cx + 52, 178), P(cx + 120, 212), fill: grey, stroke: 0.7pt + grey2)
  ell(cx + 70, 195, 22, 19, fill: grey3, stroke: 0.7pt + grey2)
  ell(cx + 70, 195, 15, 12, fill: rgb("#3a3a3a"), stroke: 0.5pt + grey2)
  // 左后短支管
  draw.rect(P(cx + 40, 140), P(cx + 82, 162), fill: grey3, stroke: 0.7pt + grey2)
  ell(cx + 40, 151, 8, 11, fill: grey, stroke: 0.6pt + grey2)
  // 下部支管
  draw.rect(P(cx + 150, 230), P(cx + 190, 246), fill: grey, stroke: 0.6pt + grey2)
  ell(cx + 150, 238, 7, 9, fill: grey2, stroke: 0.5pt + grey2)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  manifold2(8, kind: 0)
  manifold2(294, kind: 1)
})
