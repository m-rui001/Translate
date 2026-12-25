// =====================================================================
// 图 11.78 —— 漏洞补丁发布时间的 Kaplan-Meier 存活率
// 原图：figures/11.78.png（773×747）
// 红：私有、已补丁且公开；绿：公开后补丁；蓝：私有、公开后补丁；虚线为 CI。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 773
#let H = 747
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#20d830")
  let blu = rgb("#0818f0")
  let x0 = 150
  let x1 = 724
  let yb = 610
  let yt = 30
  let X(v) = x0 + v / 600 * (x1 - x0)
  let Y(v) = yb - v * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(100), "100"), (X(200), "200"), (X(300), "300"), (X(400), "400"), (X(500), "500"), (X(600), "600")),
    yt: ((Y(0), "0.0"), (Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8"), (Y(1.0), "1.0")),
    w: 3.2, tick: 12, px: 30, xlabel: [补丁发布时间], ylabel: [存活率])
  // 三段生存曲线，用指数衰减近似并叠加阶梯感
  let mk(col, shape, ci) = {
    let pts = ()
    let up = ()
    let lo = ()
    for i in range(121) {
      let t = i * 5
      let v = calc.max(0.008, shape(t))
      pts.push((X(t), Y(v)))
      let w = ci(t)
      up.push((X(t), Y(calc.min(1.0, v + w))))
      lo.push((X(t), Y(calc.max(0, v - w))))
    }
    line(up, c: col, w: 2.4, dash: "dashed")
    line(lo, c: col, w: 2.4, dash: "dashed")
    line(pts, c: col, w: 3.4)
  }
  // 红：下降最快
  mk(red, t => 0.86 * calc.exp(-t / 42) + 0.006, t => 0.075 * calc.exp(-t / 120) + 0.012)
  // 绿：中等
  mk(grn, t => 0.80 * calc.exp(-t / 155) + 0.028, t => 0.09 * calc.exp(-t / 190) + 0.012)
  // 蓝：最慢
  mk(blu, t => 0.86 * calc.exp(-t / 195) + 0.036, t => 0.085 * calc.exp(-t / 240) + 0.012)
  // 图例
  rect(300, 42, 336, 66, fill: red, c: black, w: 2.2)
  txt(350, 54, [私有、已补丁且公开], px: 30, anchor: "west")
  rect(300, 86, 336, 110, fill: grn, c: black, w: 2.2)
  txt(350, 98, [公开后补丁], px: 30, anchor: "west")
  rect(300, 130, 336, 154, fill: blu, c: black, w: 2.2)
  txt(350, 142, [私有、公开后补丁], px: 30, anchor: "west")
})
