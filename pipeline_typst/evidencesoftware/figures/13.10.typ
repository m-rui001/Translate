// =====================================================================
// 图 13.10 —— 不同年代计算机的每美元操作数与每秒操作数（双对数）
// 原图：figures/13.10.png（760×773）
// 蓝：1961；绿：1957；红：1953；各自拟合直线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 760
#let H = 773
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let blu = rgb("#1820d0")
  let grn = rgb("#10c810")
  let redc = rgb("#e01010")
  let x0 = 140
  let x1 = 720
  let yb = 650
  let yt = 30
  let X(v) = x0 + (calc.log(v, base: 10) + 1.3) / 6.7 * (x1 - x0)
  let Y(v) = yb - (calc.log(v, base: 10) - calc.log(2, base: 10)) / (calc.log(3000, base: 10) - calc.log(2, base: 10)) * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(1e-1), "1e-01"), (X(1e1), "1e+01"), (X(1e3), "1e+03"), (X(1e5), "1e+05")),
    yt: ((Y(2), "2"), (Y(5), "5"), (Y(10), "10"), (Y(20), "20"), (Y(50), "50"), (Y(100), "100"), (Y(200), "200"), (Y(500), "500"), (Y(1000), "1000"), (Y(2000), "2000")),
    w: 3.0, tick: 12, px: 29, xlabel: [每秒操作数], ylabel: [每美元操作数])
  // 三条拟合线（双对数坐标下为直线）
  let lines = (
    (blu, 1e-1, 1e4, 300, 1500),
    (grn, 3e-1, 1e5, 900, 30),
    (redc, 1e-1, 1e5, 1600, 2),
  )
  for (col, xa, xb, ya, yb_) in lines {
    let xm = calc.sqrt(xa * xb)
    let slope = (calc.log(yb_, base: 10) - calc.log(ya, base: 10)) / (calc.log(xb, base: 10) - calc.log(xa, base: 10))
    let ym = ya * calc.pow(xm / xa, slope)
    line(((X(xa), Y(ya)), (X(xm), Y(ym)), (X(xb), Y(yb_))), c: col, w: 3.0)
  }
  // 三组散点
  for (col, base, k) in ((blu, 0, 0), (grn, 1, 37), (redc, 2, 71)) {
    for i in range(70) {
      let r1 = calc.fract(calc.sin((i + k) * 12.9898 + 0.4) * 43758.5453)
      let r2 = calc.fract(calc.sin((i + k) * 78.233 + 1.7) * 12345.678)
      let xv = calc.pow(10, -0.8 + 4.0 * calc.abs(r1) + base * 0.15)
      let yv = 260 * calc.pow(xv / 10, -0.55) * calc.pow(10, (calc.abs(r2) - 0.5) * 0.9) * (1.5 - base * 0.35)
      mark(X(xv), Y(calc.max(2, calc.min(2000, yv))), kind: "plus", r: 8, c: col, w: 2.6)
    }
  }
  // 图例
  rect(150, 490, 180, 516, fill: blu, c: black, w: 2.2); txt(192, 503, [1961], px: 29, anchor: "west")
  rect(150, 536, 180, 562, fill: grn, c: black, w: 2.2); txt(192, 549, [1957], px: 29, anchor: "west")
  rect(150, 582, 180, 608, fill: redc, c: black, w: 2.2); txt(192, 595, [1953], px: 29, anchor: "west")
})
