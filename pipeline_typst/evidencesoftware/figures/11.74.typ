// =====================================================================
// 图 11.74 —— 对数正态与韦布尔故障率函数 h(t)
// 原图：figures/11.74.png（757×751）
// 红：对数正态（先升后降）；绿/蓝：韦布尔（递增/递减）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 757
#let H = 751
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#18e020")
  let blu = rgb("#0818f0")
  let x0 = 150
  let x1 = 720
  let yb = 620
  let yt = 36
  let X(v) = x0 + v * (x1 - x0)
  let Y(v) = yb - v * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0.0"), (X(0.2), "0.2"), (X(0.4), "0.4"), (X(0.6), "0.6"), (X(0.8), "0.8"), (X(1.0), "1.0")),
    yt: ((Y(0), "0.0"), (Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8"), (Y(1.0), "1.0")),
    w: 3.2, tick: 12, px: 30, xlabel: [时间], ylabel: [h(t)])
  // 对数正态：峰值约在 t=0.2, h=1.0，随后缓慢下降
  let ln = ()
  for i in range(101) {
    let t = i / 100
    let v = if t < 0.005 { 0 } else { 0.45 / t * calc.exp(-calc.pow(calc.ln(t / 0.24), 2) / 0.72) }
    ln.push((X(t), Y(calc.min(1.0, v))))
  }
  line(ln, c: red, w: 3.0)
  // 韦布尔递增（绿）：h = t^3.4
  let wg = ()
  for i in range(101) {
    let t = i / 100
    wg.push((X(t), Y(calc.pow(t, 3.4))))
  }
  line(wg, c: grn, w: 3.0)
  // 韦布尔递减（蓝）：h = 0.88*(1-t)^2.1
  let wb = ()
  for i in range(101) {
    let t = i / 100
    wb.push((X(t), Y(0.88 * calc.pow(1 - t, 2.1))))
  }
  line(wb, c: blu, w: 3.0)
  // 图例
  rect(370, 80, 410, 108, fill: red, c: black, w: 2.4)
  txt(424, 94, [对数正态], px: 33, anchor: "west")
  rect(370, 130, 410, 158, fill: grn, c: black, w: 2.4)
  txt(424, 144, [韦布尔], px: 33, anchor: "west")
  rect(370, 180, 410, 208, fill: blu, c: black, w: 2.4)
  txt(424, 194, [韦布尔], px: 33, anchor: "west")
})
