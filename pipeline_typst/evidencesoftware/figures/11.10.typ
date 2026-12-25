// =====================================================================
// 图 11.10 —— GitHub 检入行数与 Stack Overflow 语言标签数（双对数）
// 原图：figures/11.10.png（768×1631）
// 上：散点；下：散点叠加红/蓝两条模型曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 768
#let H = 1631
#let wcm = 11.0
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(22), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00e000")
  let x0 = 86
  let x1 = 736
  let lx0 = 3.0
  let lx1 = 10.0
  let X(v) = x0 + (calc.log(v, base: 10) - lx0) / (lx1 - lx0) * (x1 - x0)

  // 两幅面板
  for pi in range(2) {
    let yb = if pi == 0 { 770 } else { 1560 }
    let yt = if pi == 0 { 20 } else { 810 }
    let Y(v) = yb - (calc.log(v, base: 10) - 0) / 5.5 * (yb - yt)
    axes(x0, yb, x1, yt,
      xt: ((X(1e3), "1e+03"), (X(1e5), "1e+05"), (X(1e7), "1e+07"), (X(1e9), "1e+09")),
      yt: ((Y(1), "1"), (Y(100), "100"), (Y(10000), "10000")),
      w: 2.2, tick: 8, px: 21, xlabel: [Github：检入行数], ylabel: [Stackoverflow 语言标签])

    // 绿色 + 散点（对数意义下沿上升带分布）
    let seed = 31 + pi * 7
    for i in range(120) {
      seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
      let lxv = lx0 + 0.05 + seed / 2147483648 * (lx1 - lx0 - 0.2)
      seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
      let noise = (seed / 2147483648 - 0.5) * 3.0
      let lyv = calc.max(0.05, calc.min(5.3, 1.15 * lxv - 3.9 + noise))
      mark(X(calc.pow(10, lxv)), Y(calc.pow(10, lyv)), kind: "plus", r: 6.0, c: grn, w: 2.0)
    }

    // 下幅叠加两条模型曲线
    if pi == 1 {
      let rp = ()
      let bp = ()
      let ctrl = ((1e3, 30), (1e4, 38), (1e5, 55), (1e6, 120), (1e7, 420), (1e8, 1500), (1e9, 9000), (1e10, 100000))
      for (xv, yv) in ctrl {
        rp.push((X(xv), Y(yv)))
        bp.push((X(xv), Y(yv * (if xv < 1e7 { 1.25 } else { 0.85 }))))
      }
      line(smooth(rp, sub: 8), c: red, w: 2.6)
      line(smooth(bp, sub: 8), c: blue, w: 2.6)
    }
  }
})
