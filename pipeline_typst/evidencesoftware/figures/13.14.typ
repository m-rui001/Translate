// =====================================================================
// 图 13.14 —— 功率（焦耳）随频率（MHz）的变化（五种基数）
// 原图：figures/13.14.png（772×742）
// 自上而下：品红（最高）、蓝、绿、黄、红；标题“基数”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 772
#let H = 742
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let redc = rgb("#e01010")
  let yel = rgb("#e8e010")
  let grn = rgb("#10d010")
  let blu = rgb("#1020e0")
  let mag = rgb("#d010d0")
  let x0 = 150
  let x1 = 720
  let yb = 640
  let yt = 40
  let X(v) = x0 + (v - 1100) / 1900 * (x1 - x0)
  let Y(v) = yb - (v - 50) / 630 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(1500), "1500"), (X(2000), "2000"), (X(2500), "2500")),
    yt: ((Y(100), "100"), (Y(200), "200"), (Y(300), "300"), (Y(400), "400"), (Y(500), "500"), (Y(600), "600")),
    w: 3.0, tick: 12, px: 29, xlabel: [频率（MHz）], ylabel: [功率（焦耳）])
  let levels = ((mag, 590, 560, 545, 530, 540, 640), (blu, 500, 445, 435, 430, 445, 500), (grn, 400, 345, 335, 340, 350, 385), (yel, 245, 215, 210, 205, 215, 235), (redc, 115, 98, 95, 95, 100, 110))
  for (col, y1, y2, y3, y4, y5, y6) in levels {
    let fs = (1200, 1500, 1900, 2300, 2700, 2850)
    let ys = (y1, y2, y3, y4, y5, y6)
    line(fs.enumerate().map(p => (X(p.at(1)), Y(ys.at(p.at(0))))), c: col, w: 3.0)
    for (f, yv) in fs.zip(ys) {
      // 以下划线 + 竖线形式绘制 '+'（此处用 mark plus）
      mark(X(f), Y(yv), kind: "plus", r: 9, c: col, w: 3.0)
    }
  }
  txt(390, 66, [基数], px: 36)
})
