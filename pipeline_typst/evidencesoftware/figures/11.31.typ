// =====================================================================
// 图 11.31 —— 每个函数包含的 break 语句数量与负二项分布拟合
// 原图：figures/11.31.png（761×742）
// 棕色 + 为各函数的原代码行数 vs 函数定义数；彩色曲线为多个
// 负二项/泊松拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 761
#let H = 742
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(20), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c0603a")
  let yel = rgb("#e8e800")
  let grn = rgb("#00e000")
  let cyan = rgb("#00e0e0")
  let pur = rgb("#8a2be2")
  let x0 = 88
  let x1 = 724
  let yb = 662
  let yt = 26
  let X(v) = x0 + (calc.log(v, base: 10) - 0.8) / 7.4 * (x1 - x0)
  let Y(v) = yb - v / 27 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(1e1), "1e+01"), (X(1e3), "1e+03"), (X(1e5), "1e+05")),
    yt: ((Y(0), "0"), (Y(5), "5"), (Y(10), "10"), (Y(15), "15"), (Y(20), "20"), (Y(25), "25")),
    w: 2.2, tick: 8, px: 20, xlabel: [代码行数], ylabel: [函数定义])

  // 棕色 + 散点：在对数横轴上形成倾斜带
  let seed = 101
  for i in range(420) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let lx = 1.05 + seed / 2147483648 * 6.2
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let r = seed / 2147483648
    let ly = 0.11 * lx + 0.55 + (r - 0.5) * (0.9 + 0.22 * lx)
    let yy = calc.max(0.1, calc.min(25.5, calc.pow(10, ly) * 3.0))
    mark(X(calc.pow(10, lx)), Y(yy), kind: "plus", r: 5.6, c: brn, w: 2.0)
  }

  // 六条拟合曲线（左低右高，起始段略有下弯）
  let curves = (
    (((10, 0.2), (100, 0.6), (1e3, 1.5), (1e4, 3.5), (1e5, 7), (1e6, 11.0), (1e7, 14.5), (1e8, 17.2)), red),
    (((10, 0.8), (100, 0.7), (1e3, 0.8), (1e4, 2.2), (1e5, 5.5), (1e6, 8.5), (1e7, 11.8), (1e8, 15.0)), yel),
    (((10, 2.0), (100, 1.5), (1e3, 1.6), (1e4, 3.3), (1e5, 6.5), (1e6, 12.0), (1e7, 17.5), (1e8, 22.0)), grn),
    (((10, 2.6), (100, 2.0), (1e3, 1.2), (1e4, 2.8), (1e5, 6.3), (1e6, 11.5), (1e7, 16.8), (1e8, 21.0)), cyan),
    (((10, 2.4), (100, 1.8), (1e3, 1.2), (1e4, 2.7), (1e5, 6.2), (1e6, 11.2), (1e7, 16.5), (1e8, 20.5)), blue),
    (((10, 1.5), (100, 1.2), (1e3, 0.6), (1e4, 2.2), (1e5, 5.8), (1e6, 11.0), (1e7, 16.5), (1e8, 22.0)), pur),
  )
  for (pts, col) in curves {
    line(smooth(pts.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 6), c: col, w: 2.4)
  }
})
