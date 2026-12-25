// =====================================================================
// 图 11.87 —— Linux 每个工作日两种模型对故障提交的拟合对比
// 原图：figures/11.87.png（766×1421）
// 上：cos(...cos...) 模型；下：cos(...cos+sin...) 模型；
// 绿/紫 + 为非故障提交；红线为缩放后的故障模型，青线为对比模型。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 766
#let H = 1421
#let wcm = 12.6
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#88e820")
  let pur = rgb("#8018d8")
  let cyan = rgb("#10c8e0")
  let base = ((0, 1350), (1, 1150), (2, 900), (3, 700), (4, 540), (5, 470), (6, 440), (7, 500), (8, 780), (9, 1250), (10, 1800), (11, 2300), (12, 2620), (13, 2830), (14, 2850), (15, 2770), (16, 2580), (17, 2320), (18, 2080), (19, 1900), (20, 1760), (21, 1620), (22, 1500), (23, 1420))
  let cmodel = ((0, 1300), (1, 1080), (2, 820), (3, 620), (4, 490), (5, 420), (6, 380), (7, 450), (8, 740), (9, 1280), (10, 1800), (11, 2360), (12, 2700), (13, 2900), (14, 2920), (15, 2820), (16, 2620), (17, 2360), (18, 2120), (19, 1880), (20, 1700), (21, 1520), (22, 1400), (23, 1320))
  for pi in range(2) {
    let yt = 40 + pi * 700
    let yb = yt + 590
    let x0 = 140
    let x1 = 728
    let X(v) = x0 + v / 24 * (x1 - x0)
    let Y(v) = yb - v / 3700 * (yb - yt)
    axes(x0, yb, x1, yt,
      xt: ((X(0), "0"), (X(5), "5"), (X(10), "10"), (X(15), "15"), (X(20), "20")),
      yt: ((Y(0), "0"), (Y(500), "500"), (Y(1000), "1000"), (Y(1500), "1500"), (Y(2000), "2000"), (Y(2500), "2500"), (Y(3000), "3000"), (Y(3500), "3500")),
      w: 3.2, tick: 12, px: 30, xlabel: [小时], ylabel: [非故障提交])
    let pc = if pi == 0 { grn } else { pur }
    for h in range(24) {
      let b = base.at(h).at(1)
      for j in range(3) {
        let k = h * 3 + j + pi * 300
        let r1 = calc.fract(calc.sin(k * 12.9898 + 1.3) * 43758.5453)
        let r2 = calc.fract(calc.sin(k * 78.233 + 4.1) * 12345.678)
        let spread = 140 + 260 * (if h >= 7 and h <= 19 { 1.0 } else { 0.4 })
        mark(X(h + (r2 - 0.5) * 0.5), Y(calc.max(200, b + (r1 - 0.5) * 2 * spread)), kind: "plus", r: 10, c: pc, w: 2.8)
      }
    }
    // 上：红线用 c_nf，青线用故障模型；下：红线用故障模型，青线用 c_nf
    let redpts = if pi == 0 { base } else { cmodel }
    let cyanpts = if pi == 0 { cmodel } else { base }
    line(smooth(redpts.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 6), c: red, w: 3.2)
    line(smooth(cyanpts.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 6), c: cyan, w: 3.2)
  }
})
