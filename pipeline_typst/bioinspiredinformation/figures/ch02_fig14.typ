// =====================================================================
//  图 ch02_fig14 —— 加噪手写数字测试集（5 行 × 10 列，含噪声），以手写体+噪点示意近似
//  原图：figures/ch02_fig14.png（685×373）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, teal

#let W = 685
#let kit = kit(685, 373, wcm: 14.0)
#let (P, rect, circle, ln, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.txt, kit.u)
#set page(width: 14.0cm, height: 373 * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Script", "Comic Sans MS", "Times New Roman"), size: 8pt, lang: "zh", region: "cn")

#let rnd(i) = calc.abs(calc.fract(calc.sin(i * 12.9898 + 7.3) * 43758.5453))

#context canvas({
  draw.rect(P(0, 0), P(W, 373), fill: white, stroke: none)

  let digits = (
    (2, 2, 5, 6, 8, 0, 7, 1, 6, 4),
    (3, 2, 3, 7, 6, 0, 4, 3, 0, 5),
    (8, 0, 5, 8, 1, 6, 0, 9, 7, 1),
    (7, 2, 6, 9, 3, 8, 4, 0, 0, 2),
    (4, 5, 8, 7, 9, 3, 3, 8, 4, 9),
  )
  let cw = 58
  let ch = 64
  let dx = 70.3
  let dy = 75.5
  let x0 = 7
  let y0 = 5
  for r in range(5) {
    for c in range(10) {
      let x = x0 + c * dx
      let y = y0 + r * dy
      draw.rect(P(x, y), P(x + cw, y + ch), fill: rgb("#141414"), stroke: none)
      // 随机灰阶噪点
      for k in range(14) {
        let nx = x + 4 + rnd(r * 100 + c * 17 + k * 3) * (cw - 8)
        let ny = y + 4 + rnd(r * 200 + c * 23 + k * 7) * (ch - 8)
        let sh = 0.25 + 0.35 * rnd(r * 300 + c * 31 + k * 11)
        draw.rect(P(nx, ny), P(nx + 2.5, ny + 2.5), fill: rgb(int(120 + 60 * sh), int(120 + 60 * sh), int(120 + 60 * sh)), stroke: none)
      }
      let rot = (calc.rem(r * 13 + c * 7, 5) - 2) * 3.5deg
      let sz = 22pt + rnd(r * 50 + c * 9) * 5pt
      txt(x + cw / 2, y + ch / 2 + 1, str(digits.at(r).at(c)), size: sz, fill: rgb("#c9c9c9"), angle: rot)
    }
  }
})
