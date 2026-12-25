// =====================================================================
// 图 13.13 —— 不同目标频率（1.6~3.4 GHz）下延迟随频率参数的变化
// 原图：figures/13.13.png（761×762）
// 多条彩色折线，图例列出 1.6~3.4 共 13 个目标频率。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 761
#let H = 762
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(27), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cols = (rgb("#e03030"), rgb("#f08020"), rgb("#f0c020"), rgb("#80c020"), rgb("#20c040"), rgb("#10c080"), rgb("#10c0c0"), rgb("#1090e0"), rgb("#2060e0"), rgb("#6030d0"), rgb("#c020c0"), rgb("#e02080"), rgb("#a01040"), rgb("#c03030"), rgb("#20a0a0"))
  let labels = ("1.6", "1.7", "1.9", "2", "2.1", "2.2", "2.4", "2.5", "2.6", "2.8", "2.9", "3", "3.1", "3.3", "3.4")
  let x0 = 160
  let x1 = 700
  let yb = 650
  let yt = 30
  let X(v) = x0 + (v - 1.5) / 1.9 * (x1 - x0)
  let Y(v) = yb - (v - 20) / 25 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(1.5), "1.5"), (X(2.0), "2.0"), (X(2.5), "2.5"), (X(3.0), "3.0")),
    yt: ((Y(20), "20"), (Y(25), "25"), (Y(30), "30"), (Y(35), "35"), (Y(40), "40"), (Y(45), "45")),
    w: 2.8, tick: 10, px: 26, xlabel: [目标频率], ylabel: [延迟（毫秒）])
  // 15 条折线，基准值在 21~27，右端上扬
  for k in range(15) {
    let pts = ()
    let base = 21.5 + calc.rem(k, 6) * 0.9
    for i in range(20) {
      let f = 1.55 + i * 0.088
      let v = base + 0.7 * calc.sin(i * 0.8 + k * 0.9) + (if f > 2.9 { (f - 2.9) * (3.0 + k * 1.1) } else { 0 }) + (if f > 2.6 { 0.4 * k * (f - 2.6) } else { 0 })
      pts.push((X(f), Y(calc.max(20.5, calc.min(42, v)))))
    }
    line(pts, c: cols.at(k), w: 2.2)
  }
  // 图例（左上两列）
  for k in range(15) {
    let lx = 168 + calc.div-euclid(k, 8) * 95
    let ly = 60 + calc.rem(k, 8) * 28
    rect(lx, ly - 8, lx + 22, ly + 8, fill: cols.at(k), c: black, w: 1.2)
    txt(lx + 28, ly, labels.at(k), px: 22, anchor: "west")
  }
})
