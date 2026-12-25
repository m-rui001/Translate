// =====================================================================
// 图 13.28 —— 四种文件系统的每秒操作数分布
// 原图：figures/13.28.png（761×750）
// 红/绿/青/紫 + 分别对应 ext2、ext3、rfs、xfs。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 761
#let H = 750
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cols = (rgb("#e01818"), rgb("#48d020"), rgb("#18d8e0"), rgb("#9018d8"))
  let names = ("ext2", "ext3", "rfs", "xfs")
  let x0 = 150
  let x1 = 720
  let yb = 650
  let yt = 30
  let Y(v) = yb - v / 2100 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((x0 + 110, "ext2"), (x0 + 270, "ext3"), (x0 + 430, "rfs"), (x0 + 570, "xfs")),
    yt: ((Y(0), "0"), (Y(500), "500"), (Y(1000), "1000"), (Y(1500), "1500"), (Y(2000), "2000")),
    w: 3.0, tick: 12, px: 29, xlabel: [文件系统], ylabel: [每秒操作数])
  let centers = (960, 1040, 700, 1300)
  let spreads = (260, 320, 420, 330)
  for g in range(4) {
    let cx = x0 + 110 + g * 152
    for i in range(14) {
      let r1 = calc.fract(calc.sin((g * 50 + i) * 12.9898 + 0.7) * 43758.5453)
      let r2 = calc.fract(calc.sin((g * 50 + i) * 78.233 + 2.1) * 12345.678)
      let xv = cx + (calc.abs(r1) - 0.5) * 86
      let yv = centers.at(g) + (calc.abs(r2) - 0.45) * spreads.at(g) * 2
      mark(xv, Y(calc.max(50, calc.min(2050, yv))), kind: "plus", r: 9, c: cols.at(g), w: 3.0)
    }
  }
})
