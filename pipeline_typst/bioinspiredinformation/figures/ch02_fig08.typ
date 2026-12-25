// =====================================================================
//  图 ch02_fig08 —— 手写数字样本阵列（10 行 0–9，每行 10 个书写变体，MNIST 风格）
//  原图：figures/ch02_fig08.png（685×645），黑色方块白字，以手写体字体示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, teal

#let W = 685
#let kit = kit(685, 645, wcm: 14.0)
#let (P, rect, circle, ln, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.txt, kit.u)
#set page(width: 14.0cm, height: 645 * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Script", "Comic Sans MS", "Times New Roman"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, 645), fill: white, stroke: none)

  let cw = 56
  let ch = 53
  let x0 = 14
  let y0 = 5
  let dx = 62
  let dy = 63
  for r in range(10) {
    for c in range(10) {
      let x = x0 + c * dx
      let y = y0 + r * dy
      draw.rect(P(x, y), P(x + cw, y + ch), fill: rgb("#0a0a0a"), stroke: none)
      // 每个数字给一点旋转/字号变化，模拟不同手写体
      let rot = (calc.rem(r * 7 + c * 13 + 2, 7) - 3) * 3.2deg
      let sz = 22pt + (calc.rem(r * 3 + c * 5, 4) * 1.4pt)
      txt(x + cw / 2, y + ch / 2 + 1, str(r), size: sz, fill: rgb("#f4f4f4"), angle: rot)
    }
  }
})
