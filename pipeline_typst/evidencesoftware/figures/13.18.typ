// =====================================================================
// 图 13.18 —— 功率密度随频率的变化（半对数坐标）
// 原图：figures/13.18.png（767×746）
// 棕色曲线：低频快速下降，在约 45000 处出现尖峰。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 767
#let H = 746
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c06040")
  let x0 = 150
  let x1 = 720
  let yb = 640
  let yt = 40
  let X(v) = x0 + v / 60000 * (x1 - x0)
  let Y(v) = yb - (calc.log(v, base: 10) + 11) / 6 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(10000), "10000"), (X(30000), "30000"), (X(50000), "50000")),
    yt: ((Y(1e-11), "1e-11"), (Y(1e-9), "1e-9"), (Y(1e-7), "1e-7"), (Y(1e-5), "1e-5")),
    w: 3.0, tick: 12, px: 29, xlabel: [频率], ylabel: [功率密度])
  // 构造曲线：1/f 下降 + 峰
  let pts = ()
  for i in range(160) {
    let f = 600 + i * 372
    let base = 1e-5 * calc.pow(f / 600, -1.75) + 3e-10
    let peak = 2.5e-8 * calc.exp(-calc.pow((f - 26000) / 1400, 2)) + 1.1e-8 * calc.exp(-calc.pow((f - 45000) / 1100, 2)) + 1.6e-9 * calc.exp(-calc.pow((f - 41000) / 1200, 2))
    let v = base + peak
    pts.push((X(f), Y(calc.min(1e-5, calc.max(1e-11, v)))))
  }
  line(smooth(pts, sub: 3), c: brn, w: 3.0)
})
