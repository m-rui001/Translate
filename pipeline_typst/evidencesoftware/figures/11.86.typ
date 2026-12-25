// =====================================================================
// 图 11.86 —— Linux 工作日每小时提交次数与故障相关提交次数
// 原图：figures/11.86.png（768×779）
// 绿 + 为非故障提交，紫 + 为故障相关提交；红线/青线为拟合模型。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 768
#let H = 779
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#88e820")
  let pur = rgb("#8018d8")
  let cyan = rgb("#10c8e0")
  let x0 = 140
  let x1 = 730
  let yb = 690
  let yt = 28
  let X(v) = x0 + v / 24 * (x1 - x0)
  let Y(v) = yb - v / 3700 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(5), "5"), (X(10), "10"), (X(15), "15"), (X(20), "20")),
    yt: ((Y(0), "0"), (Y(500), "500"), (Y(1000), "1000"), (Y(1500), "1500"), (Y(2000), "2000"), (Y(2500), "2500"), (Y(3000), "3000"), (Y(3500), "3500")),
    w: 3.2, tick: 12, px: 30, xlabel: [小时], ylabel: [提交])

  // 两族拟合曲线控制点
  let c_nf = ((0, 1350), (1, 1150), (2, 900), (3, 700), (4, 540), (5, 470), (6, 440), (7, 500), (8, 780), (9, 1250), (10, 1800), (11, 2300), (12, 2620), (13, 2830), (14, 2850), (15, 2770), (16, 2580), (17, 2320), (18, 2080), (19, 1900), (20, 1760), (21, 1620), (22, 1500), (23, 1420))
  let c_f = ((0, 1320), (1, 1100), (2, 850), (3, 650), (4, 520), (5, 440), (6, 400), (7, 480), (8, 760), (9, 1300), (10, 1820), (11, 2360), (12, 2680), (13, 2900), (14, 2900), (15, 2800), (16, 2580), (17, 2320), (18, 2080), (19, 1850), (20, 1700), (21, 1500), (22, 1400), (23, 1330))
  // 非故障（绿 +）
  for h in range(24) {
    let base = c_nf.at(h).at(1)
    for j in range(3) {
      let k = h * 3 + j
      let r1 = calc.fract(calc.sin(k * 12.9898 + 1.3) * 43758.5453)
      let r2 = calc.fract(calc.sin(k * 78.233 + 4.1) * 12345.678)
      let spread = 140 + 260 * (if h >= 7 and h <= 19 { 1.0 } else { 0.4 })
      let v = base + (r1 - 0.5) * 2 * spread
      mark(X(h + (r2 - 0.5) * 0.5), Y(calc.max(200, v)), kind: "plus", r: 10, c: grn, w: 2.8)
    }
  }
  // 故障（紫 +）
  for h in range(24) {
    let base = c_f.at(h).at(1)
    for j in range(2) {
      let k = 500 + h * 2 + j
      let r1 = calc.fract(calc.sin(k * 12.9898 + 2.3) * 43758.5453)
      let r2 = calc.fract(calc.sin(k * 78.233 + 5.1) * 12345.678)
      let spread = 120 + 230 * (if h >= 8 and h <= 18 { 1.0 } else { 0.35 })
      let v = base + (r1 - 0.5) * 2 * spread
      mark(X(h + (r2 - 0.5) * 0.5), Y(calc.max(200, v)), kind: "plus", r: 11, c: pur, w: 3.0)
    }
  }
  line(smooth(c_nf.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 6), c: red, w: 3.2)
  line(smooth(c_f.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 6), c: cyan, w: 3.2)
  // 图例
  rect(200, 120, 238, 158, fill: grn, c: black, w: 2.6)
  txt(252, 139, [非故障提交], px: 32, anchor: "west")
  rect(200, 200, 238, 238, fill: pur, c: black, w: 2.6)
  txt(252, 219, [故障提交], px: 32, anchor: "west")
})
