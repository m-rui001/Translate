// =====================================================================
// 图 13.17 —— 频率与时间（秒）的联合分布（小提琴图 + 散点）
// 原图：figures/13.17.png（756×720）
// 上：频率的横向小提琴图；下：散点图与右侧时间小提琴图；标注“65瓦”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 756
#let H = 720
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#10e8e8")
  let redc = rgb("#f01818")
  let x0 = 170
  let x1 = 570
  let yb = 650
  let yt = 250
  let X(v) = x0 + (v - 1.01) / 0.07 * (x1 - x0)
  let Y(v) = yb - (v - 280) / 30 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(1.01), "1.01"), (X(1.02), "1.02"), (X(1.03), "1.03"), (X(1.04), "1.04"), (X(1.05), "1.05"), (X(1.06), "1.06"), (X(1.07), "1.07")),
    yt: ((Y(280), "280"), (Y(285), "285"), (Y(290), "290"), (Y(295), "295"), (Y(300), "300"), (Y(305), "305")),
    w: 3.0, tick: 12, px: 28, xlabel: [频率], ylabel: [秒])
  // 红色散点：频率 1.02~1.065，秒 280~305 的负相关带
  for i in range(1300) {
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.5) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 2.5) * 12345.678)
    let f = 1.018 + calc.abs(r1) * 0.045
    let sec = 282 + 22 * calc.exp(-((f - 1.025) / 0.018) * ((f - 1.025) / 0.018)) + 8 * (calc.abs(r2) - 0.5)
    mark(X(f), Y(calc.max(278, calc.min(306, sec))), kind: "plus", r: 4.0, c: redc, w: 1.6)
  }
  // 上：横向小提琴（频率分布）
  let vp = ()
  for i in range(24) {
    let t = 1.01 + i / 23 * 0.07
    let dens = 26 * calc.exp(-calc.pow((t - 1.062) / 0.020, 2)) - 26 * calc.exp(-calc.pow((t - 1.012) / 0.012, 2)) * 0.55
    vp.push((X(t), 200 - dens))
  }
  let vp2 = ()
  for i in range(24) {
    let t = 1.01 + (23 - i) / 23 * 0.07
    let dens = 26 * calc.exp(-calc.pow((t - 1.062) / 0.020, 2)) - 26 * calc.exp(-calc.pow((t - 1.012) / 0.012, 2)) * 0.55
    vp2.push((X(t), 200 + dens))
  }
  line(vp + vp2, close: true, fill: cyan, c: ink, w: 2.8)
  draw.line(P(X(1.047), 194), P(X(1.047), 206), stroke: st(c: ink, w: 12))
  // 右：纵向小提琴（秒分布）
  let vp3 = ()
  for i in range(24) {
    let t = 282 + i / 23 * 22
    let dens = 34 * calc.exp(-calc.pow((t - 296) / 5.2, 2))
    vp3.push((630 + dens, Y(t)))
  }
  let vp4 = ()
  for i in range(24) {
    let t = 282 + (23 - i) / 23 * 22
    let dens = 34 * calc.exp(-calc.pow((t - 296) / 5.2, 2))
    vp4.push((630 - dens, Y(t)))
  }
  let rpts = ()
  for i in range(24) {
    let t = 282 + i / 23 * 22
    let dens = 34 * calc.exp(-calc.pow((t - 296) / 5.2, 2))
    rpts.push((630 + dens, t))
  }
  for i in range(24) {
    let t = 282 + (23 - i) / 23 * 22
    let dens = 34 * calc.exp(-calc.pow((t - 296) / 5.2, 2))
    rpts.push((630 - dens, t))
  }
  line(rpts, close: true, fill: cyan, c: ink, w: 2.8)
  draw.line(P(626, Y(292)), P(634, Y(292)), stroke: st(c: ink, w: 12))
  draw.line(P(626, Y(300)), P(634, Y(300)), stroke: st(c: ink, w: 12))
  txt(480, 270, [65瓦], px: 36)
})
