// =====================================================================
// 图 13.21 —— 运行时间（秒）随数组大小的变化（对数横轴）
// 原图：figures/13.21.png（760×741）
// 四条彩色曲线；灰色竖线标出 L1、L2、L3 缓存规模。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 760
#let H = 741
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let redc = rgb("#e03030")
  let yel = rgb("#d8d820")
  let grn = rgb("#20c020")
  let cyan = rgb("#20c8c8")
  let pur = rgb("#8020d0")
  let x0 = 140
  let x1 = 720
  let yb = 640
  let yt = 30
  let X(v) = x0 + (calc.log(v, base: 10) + 0.1) / 8.6 * (x1 - x0)
  let Y(v) = yb - (calc.log(v, base: 10) - calc.log(0.04, base: 10)) / (calc.log(1.3, base: 10) - calc.log(0.04, base: 10)) * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(1), "1e+00"), (X(1e2), "1e+02"), (X(1e4), "1e+04"), (X(1e6), "1e+06"), (X(1e8), "1e+08")),
    yt: ((Y(0.05), "0.05"), (Y(0.10), "0.10"), (Y(0.20), "0.20"), (Y(0.50), "0.50"), (Y(1.0), "1.00")),
    w: 3.0, tick: 12, px: 29, xlabel: [数组大小], ylabel: [运行时间（秒）])
  // 缓存竖线 L1/L2/L3
  for (lv, name) in ((1e3, "L1"), (1e4, "L2"), (1e5, "L3")) {
    draw.line(P(X(lv), Y(0.04)), P(X(lv), Y(1.1)), stroke: st(c: rgb("#c0c0c0"), w: 3.0))
    txt(X(lv), yt + 24, name, px: 28)
  }
  // 四条曲线
  let n = 80
  for k in range(4) {
    let col = (redc, grn, cyan, yel).at(k)
    let pts = ()
    for i in range(n) {
      let lx = -0.1 + i / (n - 1) * 8.5
      let xv = calc.pow(10, lx)
      let v = 0.045 + 0.018 * lx + 0.03 * calc.pow(calc.max(0, lx - 5.8), 1.6)
      let noise = 0.006 * calc.sin(i * 2.7 + k * 1.3) * (if lx > 2 { 1 + 0.3 * lx } else { 1 })
      let spike = 0.012 * calc.pow(calc.max(0, lx - 4.8), 1.2) * calc.sin(i * 4.1 + k)
      if k == 0 { v = v + 0.06 * calc.pow(calc.max(0, lx - 5.6), 1.9) + noise + spike }
      if k == 1 { v = v + 0.02 * calc.pow(calc.max(0, lx - 5.5), 1.5) + noise * 0.7 }
      pts.push((X(xv), Y(calc.min(1.15, calc.max(0.045, v)))))
    }
    line(pts, c: col, w: 2.4)
  }
})
