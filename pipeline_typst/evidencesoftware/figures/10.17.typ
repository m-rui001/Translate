// =====================================================================
// 图 10.17 —— 样本量对均值/标准差偏差估计的影响
// 原图：figures/10.17.png（748×1285）
// 上图：均值标准差偏差（按分位点 q 分 10 条曲线）；
// 下图：样本标准差偏差（12 条曲线）。
// 横轴为对数尺度样本量 5–200。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 748
#let H = 1285
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, rtxt, axes, smooth, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.rtxt, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(18), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cols10 = (rgb("#66e000"), rgb("#00d000"), rgb("#99e600"), rgb("#f2ee00"), rgb("#ff9d00"), rgb("#ff0000"), rgb("#00e5e5"), rgb("#0000ff"), rgb("#00008b"), rgb("#800080"))
  let labs10 = ("0.9", "0.7", "0.5", "0.3", "0.2", "0.1", "-0.1", "-0.2", "-0.3", "-0.5")
  let cols12 = (rgb("#ff69b4"), rgb("#e000e0"), rgb("#800080"), rgb("#00008b"), rgb("#0000ff"), rgb("#00e5e5"), rgb("#ff0000"), rgb("#ff9d00"), rgb("#f2ee00"), rgb("#99e600"), rgb("#00d000"), rgb("#00ff7f"))
  let labs12 = ("-0.9", "-0.7", "-0.5", "-0.3", "-0.2", "-0.1", "0.1", "0.2", "0.3", "0.5", "0.7", "0.9")

  let x0 = 72
  let x1 = 730
  let X(n) = x0 + (calc.ln(n) - calc.ln(5)) / (calc.ln(200) - calc.ln(5)) * (x1 - x0)
  let xt = ((5, "5"), (10, "10"), (20, "20"), (50, "50"), (100, "100"), (200, "200"))

  // ---------------- 上图 ----------------
  let yb = 505
  let yt = 30
  let Y(v) = yb - (v - 0.4) / 1.65 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: xt.map(p => (X(p.at(0)), p.at(1))),
    yt: ((Y(0.5), "0.5"), (Y(1.0), "1.0"), (Y(1.5), "1.5"), (Y(2.0), "2.0")),
    w: 2.0, tick: 7, px: 18, xlabel: [样本量], ylabel: [均值标准差偏差])

  let starts10 = (1.95, 1.73, 1.52, 1.32, 1.22, 1.10, 0.92, 0.82, 0.67, 0.45)
  let ends10 = (1.63, 1.48, 1.31, 1.15, 1.08, 1.04, 0.97, 0.93, 0.88, 0.79)
  let f(n) = (1 / calc.sqrt(n) - 1 / calc.sqrt(200)) / (1 / calc.sqrt(5) - 1 / calc.sqrt(200))
  for j in range(10) {
    let pts = ()
    for i in range(61) {
      let n = 5 + i / 60 * 195
      let v = ends10.at(j) + (starts10.at(j) - ends10.at(j)) * f(n)
      pts.push((X(n), Y(v)))
    }
    line(smooth(pts, sub: 2), c: cols10.at(j), w: 2.4)
  }
  // 图例
  txt(120, 60, [分位点], px: 20, anchor: "west")
  for j in range(10) {
    let yy = 92 + j * 30
    rect(100, yy - 11, 130, yy + 11, fill: cols10.at(j), c: black, w: 1.2)
    txt(140, yy, labs10.at(j), px: 18, anchor: "west")
  }

  // ---------------- 下图 ----------------
  let yb2 = 1205
  let yt2 = 575
  let Y2(v) = yb2 - (v - 0.8) / 0.45 * (yb2 - yt2)
  axes(x0, yb2, x1, yt2,
    xt: xt.map(p => (X(p.at(0)), p.at(1))),
    yt: ((Y2(0.8), "0.8"), (Y2(0.9), "0.9"), (Y2(1.0), "1.0"), (Y2(1.1), "1.1"), (Y2(1.2), "1.2")),
    w: 2.0, tick: 7, px: 18, xlabel: [样本量], ylabel: [样本标准差偏差])

  let starts12 = (0.81, 0.85, 0.88, 0.91, 0.94, 0.97, 1.03, 1.05, 1.08, 1.12, 1.16, 1.20)
  for j in range(12) {
    let s = starts12.at(j)
    let pts = ()
    for i in range(61) {
      let n = 5 + i / 60 * 195
      let v = 1.0 + (s - 1.0) * f(n)
      pts.push((X(n), Y2(v)))
    }
    line(smooth(pts, sub: 2), c: cols12.at(j), w: 2.4)
  }
  // 图例（两列排布以节省空间：原图为一列，此处保持一列）
  for j in range(12) {
    let yy = 600 + j * 27
    rect(100, yy - 10, 130, yy + 10, fill: cols12.at(j), c: black, w: 1.2)
    txt(140, yy, labs12.at(j), px: 17, anchor: "west")
  }
})
