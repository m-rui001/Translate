// =====================================================================
// 图 13.26 —— 访问时间随页内字节偏移的变化（三种页大小）
// 原图：figures/13.26.png（751×724）
// 红/绿/蓝三条锯齿波，标签为 32、64、128。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 751
#let H = 724
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let redc = rgb("#f01818")
  let grn = rgb("#40d040")
  let blu = rgb("#2030e0")
  let gry = rgb("#a0a0a0")
  let x0 = 150
  let x1 = 720
  let yb = 640
  let yt = 30
  let X(v) = x0 + v / 4100 * (x1 - x0)
  let Y(v) = yb - (v - 215) / 90 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(1000), "1000"), (X(2000), "2000"), (X(3000), "3000"), (X(4000), "4000")),
    yt: ((Y(220), "220"), (Y(240), "240"), (Y(260), "260"), (Y(280), "280"), (Y(300), "300")),
    w: 3.0, tick: 12, px: 29, xlabel: [页内字节偏移], ylabel: [访问时间])
  // 32 字节页：红色高频锯齿
  let saw = (base, amp, period, col, w) => {
    let pts = ()
    for i in range(500) {
      let x = 50 + i * 8.1
      let ph = calc.rem(x, period) / period
      let v = base + amp * (ph - 0.15)
      pts.push((X(x), Y(v)))
    }
    line(pts, c: col, w: w)
  }
  saw(224, 5.5, 132, redc, 2.4)
  // 64 字节页：绿色中频
  saw(256, 7.5, 250, grn, 2.6)
  // 128 字节页：蓝色
  saw(284, 14.5, 250, blu, 2.6)
  txt(X(1950), Y(306), [128], px: 28, c: gry)
  txt(X(1950), Y(263), [64], px: 28, c: gry)
  txt(X(1950), Y(228), [32], px: 28, c: gry)
})
