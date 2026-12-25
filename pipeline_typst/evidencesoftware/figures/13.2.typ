// =====================================================================
// 图 13.2 —— 三次运行系列的墙上时间（秒）随运行序号的变化
// 原图：figures/13.2.png（757×729）
// 绿/红/蓝三组散点；约第 500 次运行处出现状态切换。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 757
#let H = 729
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#10e010")
  let redc = rgb("#e01010")
  let blu = rgb("#1020e0")
  let x0 = 140
  let x1 = 728
  let yb = 640
  let yt = 30
  let X(v) = x0 + v / 2000 * (x1 - x0)
  let Y(v) = yb - (v - 0.490) / 0.030 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(500), "500"), (X(1000), "1000"), (X(1500), "1500"), (X(2000), "2000")),
    yt: ((Y(0.490), "0.490"), (Y(0.495), "0.495"), (Y(0.500), "0.500"), (Y(0.505), "0.505"), (Y(0.510), "0.510"), (Y(0.515), "0.515"), (Y(0.520), "0.520")),
    w: 3.0, tick: 12, px: 29, xlabel: [运行], ylabel: [墙上时间（秒）])
  for i in range(1000) {
    let run = i * 2
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.4) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 1.7) * 12345.678)
    let r3 = calc.fract(calc.sin(i * 43.917 + 3.2) * 24680.135)
    let a1 = calc.abs(r1) - 0.5
    let a2 = calc.abs(r2) - 0.5
    let a3 = calc.abs(r3) - 0.5
    // 绿色在下方，约 0.494~0.499
    let gv = 0.496 + 0.0025 * a1 + (if run > 520 and run < 1900 { 0.0015 } else { 0 })
    mark(X(run), Y(gv), kind: "plus", r: 4.0, c: grn, w: 1.8)
    // 红色在 0.506~0.515，500 后整体上移
    let rv = 0.509 + 0.003 * a2 + (if run > 500 { 0.002 } else { 0 })
    mark(X(run), Y(rv), kind: "plus", r: 4.0, c: redc, w: 1.8)
    // 蓝色在 0.510~0.520
    let bv = 0.513 + 0.003 * a3 + (if run > 500 { 0.0025 } else { 0 })
    mark(X(run), Y(bv), kind: "plus", r: 4.0, c: blu, w: 1.8)
  }
})
