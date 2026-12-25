// =====================================================================
// 图 12.1 —— 1 到 50 维中单位球体的体积
// 原图：figures/12.1.png（755×715）
// 体积 V_n = π^(n/2)/Γ(n/2+1)（半径 1 的单位球），在 5 维达到峰值后迅速下降。
// 横轴为维度，纵轴为对数体积（1e-13 ~ 1e-1，顶部留到 10^1.3）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 755
#let H = 715
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, rtxt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.rtxt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(24), lang: "zh", region: "cn")

#context canvas({
  bg()
  let oc = rgb("#c0503c")
  let x0 = 150
  let x1 = 730
  let yb = 640
  let yt = 34
  let X(v) = x0 + (v - 2) / 48 * (x1 - x0)
  let lo = -13.5
  let hi = calc.log(20.0, base: 10)
  let Y(v) = yb - (calc.log(v, base: 10) - lo) / (hi - lo) * (yb - yt)

  // 单位 n 维球体（半径 1）体积递推：V_0 = 1, V_1 = 2, V_n = 2π/n · V_(n-2)
  let vols = (1.0, 2.0)
  for d in range(2, 51) {
    vols.push(2 * calc.pi / d * vols.at(d - 2))
  }

  axes(x0, yb, x1, yt,
    xt: ((X(10), "10"), (X(20), "20"), (X(30), "30"), (X(40), "40"), (X(50), "50")),
    yt: (
      (Y(1e-1), "1e-01"), (Y(1e-4), "1e-04"), (Y(1e-7), "1e-07"),
      (Y(1e-10), "1e-10"), (Y(1e-13), "1e-13"),
    ),
    w: 2.4, tick: 9, px: 16)
  txt((x0 + x1) / 2, yb + 9 + 16 * 2.4, [维度], px: 19)
  rtxt(55, (yb + yt) / 2, 90deg, [体积], px: 19)

  for d in range(2, 51) {
    mark(X(d), Y(vols.at(d)), kind: "plus", r: 6.2, c: oc, w: 2.2)
  }
})
