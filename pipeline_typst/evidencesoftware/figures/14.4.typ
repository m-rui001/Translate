// =====================================================================
// 图 14.4 —— 估计人数随项目周数的变化（多模型拟合）
// 原图：figures/14.4.png（756×740）
// 棕 + 为估计值；绿/红/蓝曲线为不同拟合模型。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 756
#let H = 740
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c06040")
  let grn = rgb("#20e020")
  let redc = rgb("#e02020")
  let blu = rgb("#1020e0")
  let x0 = 150
  let x1 = 720
  let yb = 640
  let yt = 30
  let X(v) = x0 + v / 580 * (x1 - x0)
  let Y(v) = yb - v / 54 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(100), "100"), (X(200), "200"), (X(300), "300"), (X(400), "400"), (X(500), "500")),
    yt: ((Y(0), "0"), (Y(10), "10"), (Y(20), "20"), (Y(30), "30"), (Y(40), "40"), (Y(50), "50")),
    w: 3.0, tick: 12, px: 29, xlabel: [周], ylabel: [估计人数])
  // 观测点：波浪上升：0~50, 220~34, 350~20, 420~45, 480~18, 540~50
  let wave(t) = {
    let e1 = 28 * calc.exp(-calc.pow((t - 225) / 55, 2))
    let e2 = 40 * calc.exp(-calc.pow((t - 430) / 30, 2))
    let e3 = 38 * calc.exp(-calc.pow((t - 520) / 26, 2))
    let base = 2 + t * 0.045
    base * (1 - 0.55 * calc.exp(-calc.pow((t - 350) / 40, 2))) + e1 + e2 + e3
  }
  for i in range(34) {
    let t = 5 + i * 17.5
    let r = calc.fract(calc.sin(i * 12.9898 + 0.6) * 43758.5453)
    let v = wave(t) + (calc.abs(r) - 0.5) * 6
    mark(X(t), Y(calc.max(1, calc.min(52, v))), kind: "plus", r: 9, c: brn, w: 3.0)
  }
  // 绿：平滑趋势线（较宽）
  let gp = ()
  for i in range(61) {
    let t = i * 9.6
    gp.push((X(t), Y(calc.max(0, wave(t) - 3))))
  }
  line(smooth(gp, sub: 4), c: grn, w: 3.0)
  // 红：略高
  let rp = ()
  for i in range(61) {
    let t = i * 9.6
    rp.push((X(t), Y(calc.max(0, wave(t) + 2))))
  }
  line(smooth(rp, sub: 4), c: redc, w: 3.0)
  // 蓝：更平滑、波动被压低
  let bp = ()
  for i in range(61) {
    let t = i * 9.6
    let v = 2 + t * 0.06 + 18 * calc.exp(-calc.pow((t - 220) / 70, 2)) + 20 * calc.exp(-calc.pow((t - 430) / 45, 2)) + 18 * calc.exp(-calc.pow((t - 525) / 35, 2))
    bp.push((X(t), Y(v)))
  }
  line(smooth(bp, sub: 4), c: blu, w: 3.0)
})
