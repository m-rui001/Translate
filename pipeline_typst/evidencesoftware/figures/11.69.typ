// =====================================================================
// 图 11.69 —— 每周提交到 Linux 内核源代码及 Kconfig 文件的次数
// 原图：figures/11.69.png（769×750）
// 红色：Kconfig；青色：Linux 内核；纵轴为对数刻度（1~2000 次/周）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 769
#let H = 750
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(32), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#10e0e0")
  let x0 = 140
  let x1 = 730
  let yb = 640
  let yt = 34
  let X(v) = x0 + (v - 2005.4) / 4.8 * (x1 - x0)
  let Y(v) = yb - (calc.log(v, base: 10) - calc.log(0.8, base: 10)) / (calc.log(3000, base: 10) - calc.log(0.8, base: 10)) * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(2006), "2006"), (X(2007), "2007"), (X(2008), "2008"), (X(2009), "2009"), (X(2010), "2010")),
    yt: ((Y(1), "1"), (Y(5), "5"), (Y(10), "10"), (Y(50), "50"), (Y(100), "100"), (Y(500), "500"), (Y(1000), "1000")),
    w: 3.4, tick: 12, px: 32, xlabel: [日期], ylabel: [提交])

  // 按周生成两条时间序列（含夏季/年末低谷与发布前后尖峰）
  let kc = ()
  let ln = ()
  let n = 250
  for i in range(n) {
    let t = 2005.4 + i / (n - 1) * 4.8
    let season = 1 - 0.55 * calc.exp(-calc.pow((calc.rem(t, 1) - 0.68) / 0.11, 2))
    let spike = 1 + 0.9 * calc.exp(-calc.pow((calc.rem(t, 1) - 0.02) / 0.03, 2))
    let noise1 = 0.65 + 0.7 * calc.abs(calc.sin(i * 2.17 + 0.3))
    let noise2 = 0.72 + 0.55 * calc.abs(calc.sin(i * 1.71 + 1.1))
    let base = 1.6 + 2.8 * (t - 2005.4)
    let kv = (8 + base * 9) * season * spike * noise1
    let lv = (80 + base * 32) * season * spike * noise2
    kc.push((X(t), Y(calc.max(1, calc.min(2500, kv)))))
    ln.push((X(t), Y(calc.max(1, calc.min(2500, lv)))))
  }
  line(kc, c: red, w: 2.8)
  line(ln, c: cyan, w: 2.8)
  // 图例
  rect(540, 500, 590, 530, fill: red, c: black, w: 2.8)
  txt(606, 515, [Kconfig], px: 34, anchor: "west")
  rect(540, 560, 590, 590, fill: cyan, c: black, w: 2.8)
  txt(606, 575, [Linux], px: 34, anchor: "west")
})
