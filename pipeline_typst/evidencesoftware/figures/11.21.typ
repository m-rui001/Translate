// =====================================================================
// 图 11.21 —— 残差诊断与代码总行数增长模型
// 原图：figures/11.21.png（1962×1487，裁去右侧正文，保留左侧两幅图）
// 上：残差 vs 预测值（绿 +，红色二次拟合）；下：代码总行数 vs 天数。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 1000
#let H = 1487
#let wcm = 16.6
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(22), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00e000")

  // ---------------- 上图：残差 ----------------
  let x0 = 96
  let x1 = 770
  let yb = 520
  let yt = 22
  let X(v) = x0 + (v + 0.8) / 9.0 * (x1 - x0)
  let Y(v) = yb - (v + 0.75) / 1.85 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(2), "2"), (X(4), "4"), (X(6), "6"), (X(8), "8")),
    yt: ((Y(-0.5), "-0.5"), (Y(0.0), "0.0"), (Y(0.5), "0.5"), (Y(1.0), "1.0")),
    w: 2.0, tick: 8, px: 21, xlabel: [预测值], ylabel: [残差])
  draw.line(P(x0, Y(0)), P(x1, Y(0)), stroke: st(c: rgb("#aaaaaa"), w: 1.4, dash: "dotted"))
  // 红色二次曲线
  let rp = ()
  for i in range(81) {
    let v = -0.6 + i / 80 * 8.5
    let yy = 0.04 * calc.pow(v - 2.1, 2) - 0.39
    rp.push((X(v), Y(yy)))
  }
  line(rp, c: red, w: 2.6)
  // 绿色 +：沿 U 形散布并有右侧离群簇
  let seed = 83
  for i in range(170) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let px = -0.7 + seed / 2147483648 * 3.2
    let yy = 0.04 * calc.pow(px - 2.1, 2) - 0.39
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    mark(X(px), Y(yy + (seed / 2147483648 - 0.5) * 0.12), kind: "plus", r: 6.5, c: grn, w: 2.0)
  }
  let clusters = ((4.0, 0.45), (4.3, 0.40), (4.5, 0.32), (4.8, 0.28), (4.2, 0.18), (5.2, 0.25), (5.5, 0.30), (5.9, 0.30), (6.2, 0.20), (6.4, 0.08), (6.6, 0.20), (6.8, 0.00), (7.0, 0.25), (7.2, 0.35), (7.4, 0.30), (7.6, 0.60), (7.9, 0.60), (3.8, 0.28), (3.2, -0.10), (3.6, -0.15))
  for (px, py) in clusters {
    for j in range(7) {
      mark(X(px + (j - 3) * 0.045), Y(py + (j - 3) * 0.02), kind: "plus", r: 5.5, c: grn, w: 1.9)
    }
  }
  txt(X(-0.55), Y(0.93), [1], px: 24)
  txt(X(-0.55), Y(0.82), [2], px: 24)
  txt(X(-0.55), Y(0.73), [3], px: 24)

  // ---------------- 下图：代码总行数 vs 天数 ----------------
  let yb2 = 1425
  let yt2 = 900
  let X2(v) = 96 + v / 5250 * (770 - 96)
  let Y2(v) = yb2 - v / 8.4 * (yb2 - yt2)
  axes(96, yb2, 770, yt2,
    xt: ((X2(0), "0"), (X2(1000), "1000"), (X2(2000), "2000"), (X2(3000), "3000"), (X2(4000), "4000"), (X2(5000), "5000")),
    yt: ((Y2(0), "0"), (Y2(2), "2"), (Y2(4), "4"), (Y2(6), "6"), (Y2(8), "8")),
    w: 2.0, tick: 8, px: 21, xlabel: [天数], ylabel: [代码总行数（MLOC）])
  // 红线与蓝线
  line(((X2(450), Y2(0)), (X2(5250), Y2(8.0))), c: red, w: 2.6)
  let bp = ()
  for i in range(101) {
    let d = i / 100 * 5250
    let yy = 0.00000028 * d * d + 0.00035 * d
    bp.push((X2(d), Y2(yy)))
  }
  line(bp, c: blue, w: 2.4)
  // 绿色 + 实测
  let seed2 = 47
  for i in range(130) {
    seed2 = calc.rem(seed2 * 1103515245 + 12345, 2147483648)
    let d = 80 + seed2 / 2147483648 * 5050
    let base = 0.00000028 * d * d + 0.00035 * d
    seed2 = calc.rem(seed2 * 1103515245 + 12345, 2147483648)
    let yy = calc.max(0.05, calc.min(8.2, base + (seed2 / 2147483648 - 0.5) * 0.5))
    mark(X2(d), Y2(yy), kind: "plus", r: 6.0, c: grn, w: 1.9)
  }
})
