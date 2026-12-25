// =====================================================================
// 图 11.17 —— COSMIC 与 FPA 功能点规模的比较（双对数）
// 原图：figures/11.17.png（748×753）
// 8 个数据系列用不同颜色 + 标记；红/青两条对角线为等值/拟合参考线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 748
#let H = 753
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(19), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00e8f8")
  let x0 = 128
  let x1 = 738
  let yb = 666
  let yt = 26
  let X(v) = x0 + (calc.log(v, base: 10) - calc.log(20, base: 10)) / (calc.log(2000, base: 10) - calc.log(20, base: 10)) * (x1 - x0)
  let Y(v) = yb - (calc.log(v, base: 10) - calc.log(20, base: 10)) / (calc.log(2000, base: 10) - calc.log(20, base: 10)) * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(20), "20"), (X(50), "50"), (X(100), "100"), (X(200), "200"), (X(500), "500"), (X(1000), "1000")),
    yt: ((Y(50), "50"), (Y(100), "100"), (Y(200), "200"), (Y(500), "500"), (Y(1000), "1000")),
    w: 2.2, tick: 8, px: 20, xlabel: [COSMIC], ylabel: [FPA])
  draw.line(P(x0, 14), P(x0, yb), stroke: st(c: ink, w: 2.2))

  // 两条对角线
  line(((X(70), Y(80)), (X(1600), Y(1480))), c: red, w: 2.6)
  line(((X(25), Y(26)), (X(1800), Y(1650))), c: cyan, w: 2.6)

  // 8 个系列
  let series = (
    ("Cuadtado_2007", rgb("#ff0000"), 100, 350, 240, 450, 260),
    ("Desharnais_2005", rgb("#ff9900"), 65, 300, 95, 300, 280),
    ("Desharnais_2006", rgb("#c8e000"), 70, 1050, 110, 700, 380),
    ("Fetcke", rgb("#00e000"), 25, 55, 22, 85, 22),
    ("Rabbi", rgb("#00e5b0"), 100, 320, 140, 320, 280),
    ("Rabbobank", rgb("#0095e5"), 85, 600, 120, 660, 350),
    ("Sogeti", rgb("#0000e5"), 50, 650, 60, 720, 360),
    ("Demirors_2009", rgb("#b000b0"), 170, 330, 210, 330, 300),
    ("Gencel_2007", rgb("#f000c0"), 80, 210, 140, 300, 250),
  )
  for (si, (nm, col, xa, xb, ya, yb2, n)) in series.enumerate() {
    let seed = 71 + si * 13
    for i in range(n) {
      seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
      let lx = calc.log(xa, base: 10) + seed / 2147483648 * (calc.log(xb, base: 10) - calc.log(xa, base: 10))
      seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
      let ly = 0.95 * lx - 0.3 + (seed / 2147483648 - 0.5) * 0.9
      let yy = calc.min(calc.log(yb2, base: 10), calc.max(calc.log(ya, base: 10), ly))
      mark(X(calc.pow(10, lx)), Y(calc.pow(10, yy)), kind: "plus", r: 5.5, c: col, w: 2.0)
    }
  }

  // 图例（左上）
  for (si, (nm, col, xa, xb, ya, yb2, n)) in series.enumerate() {
    let yy = 46 + si * 28
    rect(x0 + 16, yy - 10, x0 + 42, yy + 10, fill: col, c: black, w: 1.4)
    txt(x0 + 54, yy, nm, px: 18, anchor: "west")
  }
})
