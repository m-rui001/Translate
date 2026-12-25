// =====================================================================
// 图 11.67 —— 英国电子表格的月销售额与 12 个月预测
// 原图：figures/11.67.png（762×2476，裁去上方留白，保留销售曲线）
// 青色为历史；红色为预测；浅蓝/灰阴影为 80%/95% 置信区间。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 762
#let H = 680
#let oy = 1780
#let wcm = 7.2
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(40), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#0ac8e0")
  let lblue = rgb("#9ad4ee")
  let gy = rgb("#b0b0b0")
  let x0 = 128
  let x1 = 748
  let yb = 600
  let yt = 24
  let X(v) = x0 + v / 27 * (x1 - x0)
  let Y(v) = yb - (v - 800) / 1500 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "1987"), (X(4), "1991"), (X(8), "1995"), (X(12), "1999"), (X(16), "2003"), (X(20), "2007"), (X(24), "2011")),
    yt: ((Y(1000), "1000"), (Y(1500), "1500"), (Y(2000), "2000")),
    w: 3.4, tick: 12, px: 38, xlabel: [月], ylabel: [销量单位数（千）])
  // 历史曲线：季节性叠加长期增长
  let hist = ()
  for i in range(25 * 12) {
    let t = i / 12
    let v = 1450 + 45 * t - 140 * calc.exp(-calc.pow((t - 20) / 3, 2)) + 240 * calc.sin(i * 2 * calc.pi / 12 + 0.5) + 110 * calc.sin(i * 4 * calc.pi / 12 + 0.2)
    hist.push((X(t), Y(v)))
  }
  line(hist, c: cyan, w: 3.0)
  // 预测区间与红线
  let fc = ()
  let up95 = ()
  let lo95 = ()
  let up80 = ()
  let lo80 = ()
  for k in range(13) {
    let t = 25 + k / 12
    let base = 1450 + 45 * 25 + 20 * k - 140 * calc.exp(-calc.pow((25 + k / 12 - 20) / 3, 2))
    let fv = base + 240 * calc.sin((25 * 12 + k) * 2 * calc.pi / 12 + 0.5) + 110 * calc.sin((25 * 12 + k) * 4 * calc.pi / 12 + 0.2)
    fc.push((X(t), Y(fv)))
    let w = 15 * k + 8 * k * k
    up95.push((X(t), Y(fv + w)))
    lo95.push((X(t), Y(fv - w)))
    up80.push((X(t), Y(fv + 0.6 * w)))
    lo80.push((X(t), Y(fv - 0.6 * w)))
  }
  draw.line(P(fc.at(0).at(0), Y(800)), P(fc.at(12).at(0), Y(800)), stroke: st(c: gy, w: 0.01))
  draw.line(P(up95.at(0).at(0), Y(800)), P(up95.at(12).at(0), Y(800)), stroke: st(c: gy, w: 0.01))
  // 灰色 95% 带
  let poly95 = up95 + lo95.rev()
  line(poly95, fill: gy.transparentize(55%), c: rgb(0,0,0,0))
  let poly80 = up80 + lo80.rev()
  line(poly80, fill: lblue.transparentize(35%), c: rgb(0,0,0,0))
  line(fc, c: red, w: 3.0)
})
