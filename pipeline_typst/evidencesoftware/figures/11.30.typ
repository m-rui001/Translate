// =====================================================================
// 图 11.30 —— 网络安全审查经验与检测到的正确报告数（上下两幅）
// 原图：figures/11.30.png（758×1571）
// 上：泊松精确模型阶梯曲线（红）及置信界（紫）、loess（黄）；
// 下：泊松/正态回归模型曲线（实线/虚线）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 758
#let H = 1571
#let wcm = 11.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(23), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c0603a")
  let pur = rgb("#8a2be2")
  let yel = rgb("#e8e800")
  let grn = rgb("#00e000")
  let cyan = rgb("#00e0e0")

  let pts = (
    (0, 0), (1, 1), (1, 1), (1, 3), (2, 0), (2, 1), (2, 2), (2, 2), (2, 4),
    (3, 0), (3, 1), (3, 1), (3, 4), (4, 0), (4, 0), (4, 1), (4, 4), (5, 3),
    (5, 3), (5, 1), (6, 5), (7, 2), (8, 2), (8, 4), (9, 3), (9, 3), (10, 4),
    (10, 3), (10, 3),
  )

  // 上幅
  let x0 = 112
  let x1 = 738
  let X(v) = x0 + (v + 0.4) / 10.8 * (x1 - x0)
  let yb = 628
  let yt = 26
  let Y(v) = yb - (v + 0.25) / 5.5 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(2), "2"), (X(4), "4"), (X(6), "6"), (X(8), "8"), (X(10), "10")),
    yt: ((Y(0), "0"), (Y(1), "1"), (Y(2), "2"), (Y(3), "3"), (Y(4), "4"), (Y(5), "5")),
    w: 2.2, tick: 8, px: 23, ylabel: [正确报告])
  // 阶梯曲线：红（模型）与紫（置信界）
  let redstep = ((0, 1.10), (1, 1.45), (2, 1.70), (3, 1.90), (4, 2.22), (5, 2.45), (6, 2.70), (7, 2.95), (8, 3.20), (9, 3.50), (10, 3.50))
  let upstep = ((0, 1.75), (1, 1.95), (2, 2.20), (3, 2.38), (4, 2.70), (5, 3.05), (6, 3.40), (7, 3.80), (8, 4.20), (9, 4.60), (10, 4.65))
  let lostep = ((0, 0.03), (1, 0.40), (2, 0.80), (3, 1.05), (4, 1.45), (5, 1.62), (6, 1.80), (7, 1.95), (8, 2.10), (9, 2.20), (10, 2.35))
  let stair(data, col) = {
    for i in range(data.len() - 1) {
      let (xv, yv) = data.at(i)
      let (xn, yn) = data.at(i + 1)
      draw.line(P(X(xv), Y(yv)), P(X(xn), Y(yv)), stroke: st(c: col, w: 2.6))
      draw.line(P(X(xn), Y(yv)), P(X(xn), Y(yn)), stroke: st(c: col, w: 2.6))
    }
  }
  stair(upstep, pur)
  stair(lostep, pur)
  stair(redstep, red)
  let loess = ((0, 0.9), (1, 1.08), (2, 1.02), (3, 0.82), (3.6, 0.80), (4.0, 0.92), (4.4, 1.30), (5, 2.15), (6, 2.36), (7, 2.35), (8, 2.44), (9, 2.95), (10, 3.50))
  line(smooth(loess.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: yel, w: 2.6)
  for (xv, yv) in pts { mark(X(xv), Y(yv), kind: "plus", r: 8, c: brn, w: 2.4) }

  // 下幅
  let yb2 = 1500
  let yt2 = 840
  let Y2(v) = yb2 - (v + 0.25) / 5.5 * (yb2 - yt2)
  axes(x0, yb2, x1, yt2,
    xt: ((X(0), "0"), (X(2), "2"), (X(4), "4"), (X(6), "6"), (X(8), "8"), (X(10), "10")),
    yt: ((Y2(0), "0"), (Y2(1), "1"), (Y2(2), "2"), (Y2(3), "3"), (Y2(4), "4"), (Y2(5), "5")),
    w: 2.2, tick: 8, px: 23, xlabel: [既往网络安全审查], ylabel: [正确报告])
  // 实线：紫上、红、绿(近红)、紫下；虚线：青上、青下
  let solid1 = ((0, 1.65), (2, 1.98), (4, 2.35), (6, 3.0), (8, 3.75), (10, 4.62))
  let solid2 = ((0, 0.85), (2, 1.38), (4, 1.85), (6, 2.42), (8, 2.98), (10, 3.5))
  let solid3 = ((0, 0.85), (2, 1.42), (4, 1.88), (6, 2.45), (8, 3.02), (10, 3.55))
  let solid4 = ((0, 0.02), (2, 0.88), (4, 1.32), (6, 1.75), (8, 2.10), (10, 2.38))
  let dash1 = ((0, 1.78), (2, 2.0), (4, 2.32), (6, 2.85), (8, 3.55), (10, 4.22))
  let dash2 = ((0, 0.02), (2, 0.95), (4, 1.40), (6, 1.85), (8, 2.28), (10, 2.68))
  line(smooth(solid1.map(p => (X(p.at(0)), Y2(p.at(1)))), sub: 8), c: pur, w: 2.6)
  line(smooth(solid2.map(p => (X(p.at(0)), Y2(p.at(1)))), sub: 8), c: red, w: 2.6)
  line(smooth(solid3.map(p => (X(p.at(0)), Y2(p.at(1)))), sub: 8), c: grn, w: 2.6)
  line(smooth(solid4.map(p => (X(p.at(0)), Y2(p.at(1)))), sub: 8), c: pur, w: 2.6)
  line(smooth(dash1.map(p => (X(p.at(0)), Y2(p.at(1))))), c: cyan, w: 2.6, dash: "dashed")
  line(smooth(dash2.map(p => (X(p.at(0)), Y2(p.at(1))))), c: cyan, w: 2.6, dash: "dashed")
  for (xv, yv) in pts { mark(X(xv), Y2(yv), kind: "plus", r: 8, c: brn, w: 2.4) }
})
