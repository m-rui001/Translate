// =====================================================================
// 图 11.48 —— 不同 L2 缓存大小处理器的执行时间
// 原图：figures/11.48.png（761×781）
// 蓝色 + 为各处理器实测；红线为幂律下降拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 761
#let H = 781
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(23), lang: "zh", region: "cn")

#context canvas({
  bg()
  let blu = rgb("#1e90ff")
  let x0 = 104
  let x1 = 744
  let yb = 692
  let yt = 26
  let X(v) = x0 + v / 1050 * (x1 - x0)
  let Y(v) = yb - v / 340 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(200), "200"), (X(400), "400"), (X(600), "600"), (X(800), "800"), (X(1000), "1000")),
    yt: ((Y(0), "0"), (Y(100), "100"), (Y(200), "200"), (Y(300), "300")),
    w: 2.2, tick: 8, px: 22, xlabel: [L2 缓存大小（MB）], ylabel: [时间（秒）])

  // 红色拟合曲线 y = 300*(x/50)^-0.38
  let rp = ()
  for i in range(101) {
    let v = 40 + i / 100 * 1000
    let yv = 310 * calc.pow(v / 50, -0.36)
    rp.push((X(v), Y(yv)))
  }
  line(rp, c: red, w: 2.8)

  // 蓝色 + 散点（在拟合线附近散布）
  let seed = 31
  for i in range(360) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let v = 40 + seed / 2147483648 * 980
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let r = seed / 2147483648
    let base = 310 * calc.pow(v / 50, -0.36)
    let yv = base * (0.55 + 0.9 * r)
    mark(X(v), Y(calc.max(3, calc.min(330, yv))), kind: "plus", r: 5.2, c: blu, w: 1.9)
  }
})
