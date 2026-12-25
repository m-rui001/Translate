// =====================================================================
// 图 13.33 —— 读取速度（GB/秒）随排序顺序的变化
// 原图：figures/13.33.png（756×740）
// 青色 + 为各排序位置测量值；红色为平滑拟合曲线（S 形接近上限）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 756
#let H = 740
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#10d8e0")
  let redc = rgb("#e01818")
  let x0 = 150
  let x1 = 720
  let yb = 640
  let yt = 30
  let X(v) = x0 + (calc.log(v, base: 10) - calc.log(30, base: 10)) / (calc.log(900, base: 10) - calc.log(30, base: 10)) * (x1 - x0)
  let Y(v) = yb - (v - 5) / 16 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(60), "60"), (X(200), "200"), (X(400), "400"), (X(600), "600")),
    yt: ((Y(5), "5"), (Y(10), "10"), (Y(15), "15"), (Y(20), "20")),
    w: 3.0, tick: 12, px: 29, xlabel: [排序顺序], ylabel: [读取速度（GB/秒）])
  // 拟合曲线：快速上升后接近 18.5 上限
  let fit(v) = 12.5 + 6.0 * calc.pow(calc.max(0.0, 1 - calc.exp(-(v - 40) / 80)), 0.35)
  let pts = ()
  for i in range(60) {
    let xv = 40 + i * 14
    pts.push((X(xv), Y(calc.min(19.5, fit(xv)))))
  }
  line(smooth(pts, sub: 5), c: redc, w: 3.0)
  // 青色测量点（围绕曲线，左侧离散大）
  for i in range(220) {
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.6) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 2.2) * 12345.678)
    let xv = 35 + calc.abs(r1) * 860
    let spread = 2.2 + 3.5 * calc.exp(-(xv - 40) / 120)
    let yv = fit(xv) + (calc.abs(r2) - 0.5) * spread
    mark(X(xv), Y(calc.max(5.2, calc.min(20.2, yv))), kind: "plus", r: 6.0, c: cyan, w: 2.2)
  }
})
