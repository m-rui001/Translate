// =====================================================================
// 图 11.43 —— Processor.MHz 与 mem_rate 对 SPECint 预测值的等高线图
// 原图：figures/11.43.png（762×837）
// 左下红（低值）→ 绿色 → 右上蓝（高值）；右侧为 0–50 颜色条。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 762
#let H = 837
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, rtxt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.rtxt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(24), lang: "zh", region: "cn")

#context canvas({
  bg()
  // 简易彩虹色带（红→橙→黄→绿→青→蓝）
  let pal = (rgb("#ff0000"), rgb("#ff2200"), rgb("#ff4400"), rgb("#ff6600"), rgb("#ff8800"), rgb("#ffaa00"), rgb("#ffcc00"), rgb("#ffee00"), rgb("#d8ff00"), rgb("#aaff00"), rgb("#66ff00"), rgb("#00ff00"), rgb("#00ff66"), rgb("#00ffaa"), rgb("#00ffee"), rgb("#00ccff"), rgb("#0088ff"), rgb("#0044ff"), rgb("#0000ff"), rgb("#2200cc"))
  let cmap(t) = {
    let tt = calc.max(0, calc.min(0.999, t))
    let idx = calc.floor(tt * pal.len())
    pal.at(idx)
  }

  let x0 = 170
  let x1 = 565
  let yb = 710
  let yt = 40
  let X(v) = x0 + (v - 1500) / 3200 * (x1 - x0)
  let Y(v) = yb - (v - 3000) / 14500 * (yb - yt)

  // 36×36 色块网格
  let nx = 38
  let ny = 38
  for i in range(nx) {
    for j in range(ny) {
      let xv = 1500 + (i + 0.5) / nx * 3200
      let yv = 3000 + (j + 0.5) / ny * 14500
      // 预测值：Processor 与 mem_rate 的联合效应，右上最高
      let val = 5 + 39 * (0.42 * (xv - 1500) / 3200 + 0.58 * (yv - 3000) / 14500) + 6 * ((xv - 1500) / 3200) * ((yv - 3000) / 14500)
      let col = cmap((val - 3) / 48)
      rect(X(1500 + i / nx * 3200), Y(3000 + (j + 1) / ny * 14500), X(1500 + (i + 1) / nx * 3200), Y(3000 + j / ny * 14500), fill: col, c: col, w: 0.2)
    }
  }
  // 白色等值线（近似双曲面曲线）
  for k in range(1, 8) {
    let t = k / 8
    let pts = ()
    for i in range(41) {
      let xv = 1500 + i / 40 * 3200
      // 解 0.42 x + 0.58 y + 0.09 xy ≈ t
      let xx = (xv - 1500) / 3200
      let yy = (t - 0.35 * xx) / (0.65 + 0.25 * xx)
      pts.push((X(xv), Y(3000 + calc.max(0, calc.min(1, yy)) * 14500)))
    }
    line(pts, c: rgb(230, 230, 230), w: 2.0)
  }

  // 坐标轴与标注
  draw.line(P(x0, yb), P(x1, yb), stroke: st(c: ink, w: 3.0))
  draw.line(P(x0, yb), P(x0, yt), stroke: st(c: ink, w: 3.0))
  for tk in (2000, 3000, 4000) {
    let xp = X(tk)
    draw.line(P(xp, yb), P(xp, yb + 9), stroke: st(c: ink, w: 3.0))
    txt(xp, yb + 34, str(tk), px: 26)
  }
  for tk in (4000, 6000, 8000, 10000, 12000, 14000, 16000) {
    let yp = Y(tk)
    draw.line(P(x0, yp), P(x0 - 10, yp), stroke: st(c: ink, w: 3.0))
    txt(x0 - 16, yp, str(tk), px: 26, anchor: "east")
  }
  txt((x0 + x1) / 2, yb + 88, [Processor.MHz], px: 28)
  rtxt(52, (yt + yb) / 2, 90deg, [mem_rate], px: 28)

  // 颜色条
  let cbx0 = 620
  let cbx1 = 670
  let n = 50
  for k in range(n) {
    let t0 = k / n
    let yy0 = yb - t0 * (yb - yt)
    let yy1 = yb - (k + 1) / n * (yb - yt)
    rect(cbx0, yy1, cbx1, yy0, fill: cmap(t0), c: black, w: 0.6)
  }
  draw.line(P(cbx0, yb), P(cbx1, yb), stroke: st(c: black, w: 3.0))
  draw.line(P(cbx0, yt), P(cbx1, yt), stroke: st(c: black, w: 3.0))
  draw.line(P(cbx0, yt), P(cbx0, yb), stroke: st(c: black, w: 3.0))
  draw.line(P(cbx1, yt), P(cbx1, yb), stroke: st(c: black, w: 3.0))
  for tk in (10, 20, 30, 40, 50) {
    let yy = yb - (tk - 3) / 48 * (yb - yt)
    draw.line(P(cbx1, yy), P(cbx1 + 12, yy), stroke: st(c: black, w: 3.0))
    txt(cbx1 + 18, yy, str(tk), px: 26, anchor: "west")
  }
})
