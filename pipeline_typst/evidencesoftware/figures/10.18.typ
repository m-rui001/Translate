// =====================================================================
// 图 10.18 —— 中位数与均值估计的抽样分布（示意）
// 原图：figures/10.18.png（1910×1361，裁去右侧正文，保留左侧两幅图）
// 上：中位数的分布（四根橙色柱）；下：均值的分布（大量橙色细柱）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 920
#let H = 1320
#let wcm = 16.6
#let K = kit(W, H, wcm, ox: 0, oy: 0)
#let (P, L, line, rect, txt, rtxt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.rtxt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(20), lang: "zh", region: "cn")

#context canvas({
  bg()
  let org = rgb("#e07030")
  let axc = rgb("#222222")

  // ---------------- 上图：中位数 ----------------
  let x0 = 130
  let x1 = 790
  let yb = 460
  let yt = 30
  let X(v) = x0 + (v - 6.0) / 1.5 * (x1 - x0)
  draw.line(P(x0, yb), P(x1, yb), stroke: st(c: axc, w: 2.0))
  draw.line(P(x0, yb), P(x0, yt), stroke: st(c: axc, w: 2.0))
  for tk in (6.0, 6.5, 7.0, 7.5) {
    draw.line(P(X(tk), yb), P(X(tk), yb + 7), stroke: st(c: axc, w: 2.0))
    txt(X(tk), yb + 28, str(tk), px: 20)
  }
  rtxt(48, 245, 90deg, [样本], px: 24)
  txt(460, yb + 72, [中位数], px: 24)

  // 四根柱子（位置、高度）
  for (v, h) in ((6.02, 380), (6.48, 180), (6.98, 405), (7.46, 40)) {
    let xp = X(v)
    rect(xp - 13, yb - h, xp + 13, yb, fill: org, c: org, w: 0.5)
  }

  // ---------------- 下图：均值 ----------------
  let yb2 = 1250
  let yt2 = 560
  let X2(v) = x0 + (v - 5.5) / 1.5 * (x1 - x0)
  draw.line(P(x0, yb2), P(x1, yb2), stroke: st(c: axc, w: 2.0))
  draw.line(P(x0, yb2), P(x0, yt2), stroke: st(c: axc, w: 2.0))
  for tk in (5.5, 6.0, 6.5, 7.0) {
    draw.line(P(X2(tk), yb2), P(X2(tk), yb2 + 7), stroke: st(c: axc, w: 2.0))
    txt(X2(tk), yb2 + 28, str(tk), px: 20)
  }
  rtxt(48, 900, 90deg, [样本], px: 24)

  // 近似正态的细柱直方图
  let mu = 6.42
  let sd = 0.235
  let nb = 52
  let xmin = 5.72
  let xmax = 7.15
  let bw = (xmax - xmin) / nb
  for i in range(nb) {
    let c = xmin + (i + 0.5) * bw
    let hh = calc.exp(-0.5 * calc.pow((c - mu) / sd, 2)) * 640
    if hh > 6 {
      let xp = X2(c - bw * 0.42)
      let xq = X2(c + bw * 0.42)
      rect(xp, yb2 - hh, xq, yb2, fill: org, c: org, w: 0.3)
    }
  }
})
