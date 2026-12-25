// =====================================================================
// 图 13.11 —— 特征尺寸（硅原子数）随年份的变化
// 原图：figures/13.11.png（752×747）
// 青色 + 为各年份器件特征尺寸；红线为指数（半对数线性）拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 752
#let H = 747
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#10d8e0")
  let redc = rgb("#e01818")
  let x0 = 140
  let x1 = 720
  let yb = 640
  let yt = 30
  let X(v) = x0 + (v - 1980) / 35 * (x1 - x0)
  let Y(v) = yb - (calc.log(v, base: 10) - calc.log(40, base: 10)) / (calc.log(30000, base: 10) - calc.log(40, base: 10)) * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(1980), "1980"), (X(1990), "1990"), (X(2000), "2000"), (X(2010), "2010")),
    yt: ((Y(50), "50"), (Y(100), "100"), (Y(200), "200"), (Y(500), "500"), (Y(1000), "1000"), (Y(5000), "5000"), (Y(10000), "10000"), (Y(20000), "20000")),
    w: 3.0, tick: 12, px: 29, xlabel: [年份], ylabel: [特征尺寸（硅原子数）])
  // 散点：整体指数下降
  for i in range(36) {
    let yr = 1980.5 + i * 0.92
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.8) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 3.1) * 12345.678)
    let base = 6200 * calc.pow(0.82, yr - 1980)
    let yv = base * calc.pow(10, (calc.abs(r1) - 0.5) * 0.55 + (calc.abs(r2) - 0.5) * 0.3)
    mark(X(yr), Y(calc.max(45, calc.min(25000, yv))), kind: "plus", r: 9, c: cyan, w: 2.8)
  }
  // 红色拟合线
  let rp = ()
  for i in range(30) {
    let yr = 1990 + i * 0.68
    let v = 5200 * calc.pow(0.82, yr - 1980)
    rp.push((X(yr), Y(calc.max(45, v))))
  }
  line(rp, c: redc, w: 3.2)
})
