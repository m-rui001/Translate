// =====================================================================
// 图 1-3 —— 北半球夏季陆表温度发生频率的年代对比
// 原图：figures/ch1_fig3.png（1200×425）
// 左面板：1951–1980 年（横轴为相对当地标准差的增量，纵轴为频率）
// 右面板：2005–2015 年（彩色）叠加 1951–1980 年（绿色虚线）
// 蓝/红分区对应低于/高于基线的三分位区间及百分比标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 425
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, ln, txt, pl, curve) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.curve)
#let u = kit.u

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.2pt, lang: "zh", region: "cn")

#let blue = rgb("#2f64ad")
#let red = rgb("#dd2b2f")
#let dred = rgb("#9f1515")
#let green = rgb("#2fa03a")

// 高斯型频率分布（0 均值之外由 mu 平移），在 [xa, xb] 上按像素步长生成折线点
#let bell(px, py, sx, sy, mu, sigma, amp, xa, xb, step: 0.1) = {
  let pts = ()
  let n = int((xb - xa) / step)
  for i in range(n + 1) {
    let v = xa + i * step
    let y = amp * calc.exp(-0.5 * calc.pow((v - mu) / sigma, 2))
    pts.push((px + sx * (v + 6), py - sy * y))
  }
  pts
}

// 带确定性的细小锯齿，模拟原始直方图的统计涨落
#let noisy(pts, sy, amp: 0.008) = {
  let out = ()
  for i in range(pts.len()) {
    let (x, y) = pts.at(i)
    let k = calc.sin(i * 2.7) * amp + calc.sin(i * 0.9) * amp * 0.6
    out.push((x, y - sy * k))
  }
  out
}

// 面板几何参数
#let y0 = 390
#let yt = 6
#let ypx = y0 - yt  // 频率 0.5 对应的像素高度

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左面板 ----------
  let xl = 56
  let xr = 574
  let sx = (xr - xl) / 12.0
  let X(v) = xl + (v + 6) * sx
  let Y(f) = y0 - f * ypx / 0.5

  ln((xl, y0), (xr, y0), stroke: st(ink, 0.7pt))
  ln((xl, yt), (xl, y0), stroke: st(ink, 0.7pt))
  for v in range(-6, 7) {
    let x = X(v)
    ln((x, y0), (x, y0 + 6), stroke: st(ink, 0.5pt))
    txt(x, y0 + 17, str(v), size: 5.6pt)
  }
  for i in range(0, 6) {
    let f = i * 0.1
    let y = Y(f)
    ln((xl, y), (xl - 5, y), stroke: st(ink, 0.5pt))
    if i > 0 { txt(xl - 10, y, "." + str(i), size: 5.6pt, anchor: "east") }
    else { txt(xl - 10, y, "0", size: 5.6pt, anchor: "east") }
  }
  for v in (-5, -3, 3, 5) {
    ln((X(v), yt), (X(v), yt + 6), stroke: st(ink, 0.5pt))
  }
  txt(xl + 30, 46, [1951–1980], size: 8.4pt, anchor: "west")

  // 基线分布：峰值约 0.43，σ≈0.95
  let base = noisy(bell(xl, y0, sx, ypx / 0.5, 0.0, 0.95, 0.435, -4, 4.2), ypx / 0.5)
  // 蓝色三分位区间：-2.1 至 -0.22（33.5%）
  let bluePts = ()
  for p in base {
    if p.at(0) >= X(-2.1) and p.at(0) <= X(-0.22) { bluePts.push(p) }
  }
  pl(((X(-2.1), y0),) + bluePts + ((X(-0.22), y0),), fill: blue, stroke: none, close: true)
  // 红色三分位区间：0.22 至 2.55（33.1%）
  let redPts = ()
  for p in base {
    if p.at(0) >= X(0.22) and p.at(0) <= X(2.55) { redPts.push(p) }
  }
  pl(((X(0.22), y0),) + redPts + ((X(2.55), y0),), fill: red, stroke: none, close: true)
  // 黑色直方图轮廓
  pl(base, stroke: st(ink, 0.8pt))
  // 绿色虚线：拟合的正态分布
  pl(bell(xl, y0, sx, ypx / 0.5, 0.0, 1.05, 0.375, -4.2, 4.2),
     stroke: st(green, 1.1pt, dash: "dashed"))

  // 左面板百分比标注
  txt(X(-1.35), Y(0.185), [33.5%], size: 7.0pt)
  txt(X(-0.14), Y(0.24), [33.3%], size: 7.0pt, angle: 90deg)
  txt(X(1.72), Y(0.175), [33.1%], size: 7.0pt)
  txt(X(3.55), Y(0.042), [0.1%], size: 7.0pt)

  // ---------- 右面板 ----------
  let xl2 = 650
  let xr2 = 1185
  let sx2 = (xr2 - xl2) / 12.0
  let X2(v) = xl2 + (v + 6) * sx2

  ln((xl2, y0), (xr2, y0), stroke: st(ink, 0.7pt))
  ln((xl2, yt), (xl2, y0), stroke: st(luma(160), 0.7pt))
  for v in range(-6, 7) {
    let x = X2(v)
    ln((x, y0), (x, y0 + 6), stroke: st(ink, 0.5pt))
    txt(x, y0 + 17, str(v), size: 5.6pt)
  }
  for i in range(0, 4) {
    ln((xl2, Y(i * 0.1)), (xl2 - 5, Y(i * 0.1)), stroke: st(ink, 0.5pt))
  }
  for v in (-5, -3, 3, 5) {
    ln((X2(v), yt), (X2(v), yt + 6), stroke: st(ink, 0.5pt))
  }
  txt(xl2 + 28, 46, [2005–2015], size: 8.4pt, anchor: "west")

  // 绿色虚线：1951–1980 年的基线分布
  pl(bell(xl2, y0, sx2, ypx / 0.5, 0.0, 0.95, 0.395, -4.2, 4.2),
     stroke: st(green, 1.1pt, dash: "dashed"))

  // 2005–2015 年分布：峰值约 0.33，位于 +1.15σ，σ≈1.32
  let cur = noisy(bell(xl2, y0, sx2, ypx / 0.5, 1.15, 1.32, 0.335, -4, 5.2, step: 0.08),
                  ypx / 0.5, amp: 0.011)
  // 蓝色区间 -1.75..-0.18（5.8%）
  let b2 = ()
  for p in cur {
    if p.at(0) >= X2(-1.75) and p.at(0) <= X2(-0.18) { b2.push(p) }
  }
  pl(((X2(-1.75), y0),) + b2 + ((X2(-0.18), y0),), fill: blue, stroke: none, close: true)
  // 红色区间 -0.18..3.02（67.0%）
  let r2 = ()
  for p in cur {
    if p.at(0) >= X2(-0.18) and p.at(0) <= X2(3.02) { r2.push(p) }
  }
  pl(((X2(-0.18), y0),) + r2 + ((X2(3.02), y0),), fill: red, stroke: none, close: true)
  // 深红区间 3.02..5.2（14.5%）
  let dr2 = ()
  for p in cur {
    if p.at(0) >= X2(3.02) and p.at(0) <= X2(5.2) { dr2.push(p) }
  }
  pl(((X2(3.02), y0),) + dr2 + ((X2(5.2), y0),), fill: dred, stroke: none, close: true)
  // 黑色轮廓
  pl(cur, stroke: st(ink, 0.8pt))

  // 百分比标注
  txt(X2(-2.45), Y(0.075), [5.8%], size: 7.0pt)
  txt(X2(-0.42), Y(0.10), [12.7%], size: 7.0pt, angle: 90deg)
  txt(X2(2.35), Y(0.305), [67.0%], size: 7.0pt)
  txt(X2(4.4), Y(0.095), [14.5%], size: 7.0pt)
})
