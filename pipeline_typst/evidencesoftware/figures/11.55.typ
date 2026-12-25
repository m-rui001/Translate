// =====================================================================
// 图 11.55 —— 处理器频率与平均功率（DIY 计算机数据）
// 原图：figures/11.55.png（736×1044，裁去上方留白，保留散点图）
// 各频率列用不同颜色 + 标记；多条直线为不同模型的拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 736
#let H = 740
#let oy = 300
#let wcm = 13.3
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(18), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cols = (rgb("#ff0000"), rgb("#ffff00"), rgb("#00e000"), rgb("#0000ff"), rgb("#ff00ff"), rgb("#00e0e0"), rgb("#ff8000"), rgb("#800000"))
  let x0 = 100
  let x1 = 712
  let yb = 690
  let yt = 30
  let X(v) = x0 + (v - 1.15) / 1.40 * (x1 - x0)
  let Y(v) = yb - (v - 3.8) / 5.9 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(1.2), "1.2"), (X(1.4), "1.4"), (X(1.6), "1.6"), (X(1.8), "1.8"), (X(2.0), "2.0"), (X(2.2), "2.2"), (X(2.4), "2.4")),
    yt: ((Y(4), "4"), (Y(5), "5"), (Y(6), "6"), (Y(7), "7"), (Y(8), "8"), (Y(9), "9")),
    w: 2.2, tick: 8, px: 19, xlabel: [频率（GHz）], ylabel: [平均功率（瓦）])

  // 拟合直线
  let lines = (
    (rgb("#ffff00"), (1.2, 4.5), (2.5, 7.5)),
    (rgb("#0000ff"), (1.2, 4.55), (2.5, 7.25)),
    (rgb("#ff0000"), (1.2, 4.52), (2.5, 7.0)),
    (rgb("#ff00ff"), (1.2, 4.55), (2.5, 7.1)),
    (rgb("#00e000"), (1.2, 4.48), (2.5, 6.6)),
    (rgb("#00e0e0"), (1.2, 4.46), (2.5, 6.55)),
  )
  for (col, a, b) in lines {
    line(((X(a.at(0)), Y(a.at(1))), (X(b.at(0)), Y(b.at(1)))), c: col, w: 2.4)
  }

  // 各频率列的彩色 + 标记
  let freqs = ((1.2, 30), (1.72, 75), (2.15, 100), (2.50, 90))
  for (fp, n) in freqs {
    let seed = 11 + calc.round(fp * 100)
    for i in range(n) {
      seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
      let r = seed / 2147483648
      let base = 4.15 + (fp - 1.2) * 2.3
      let yv = if i < n - 5 { base + r * 0.95 } else { base + 0.7 + (i - (n - 5)) * 0.32 }
      let col = cols.at(calc.rem(i, 8))
      mark(X(fp + (r - 0.5) * 0.035), Y(calc.min(9.4, yv)), kind: "plus", r: 6.0, c: col, w: 2.0)
    }
  }
})
