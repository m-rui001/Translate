// =====================================================================
// 图 8.3 —— 颗粒尺寸/密度梯度分布示意
// 原图：figures/fig8.3.jpg（778×203）
// 结构：左右两个矩形框：左框颗粒由大（左）到小（右）规则排布；
//       右框颗粒由密（左）到疏（右）随机排布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 203
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左框：尺寸梯度 ----
  rect(8, 12, 298, 192, fill: white, stroke: 0.8pt + luma(150))
  // 6 列，每列 4 颗，半径自左向右递减
  let colx = (44, 92, 143, 194, 243, 280)
  for (ci, cx) in colx.enumerate() {
    let r = 20 - ci * 3.3
    for ri in range(4) {
      let cy = 50 + ri * 44
      circle(cx, cy + (if ci == 0 { 0 } else { -6 + ci * 1.6 }), r, fill: luma(20), stroke: none)
      // 每列仅 3 颗大颗粒 + 第 4 列起 4 颗
    }
  }

  // ---- 右框：密度梯度 ----
  rect(328, 12, 770, 192, fill: white, stroke: 0.8pt + luma(150))
  // 用确定性伪随机序列生成由密到疏的颗粒（半径约 8）
  let rng(i) = calc.rem(i * 0.6180339887, 1)
  for row in range(6) {
    for k in range(12) {
      let idx = row * 12 + k
      let t = idx / 72.0
      let dens = 1 - t * 0.75
      if rng(idx * 7 + 3) < dens {
        let x = 348 + k * 36 + (rng(idx * 13 + 5) - 0.5) * 16
        let y = 30 + row * 29 + (rng(idx * 17 + 9) - 0.5) * 14
        circle(x, y, 8.5, fill: luma(20), stroke: none)
      }
    }
  }
})
