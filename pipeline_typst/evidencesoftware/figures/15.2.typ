// =====================================================================
// 图 15.2 —— 唯一占比随文件偏移量的变化
// 原图：figures/15.2.png（760×775）
// 棕色折线：主体在 0.5~0.67，首尾与约 3200 处出现明显下凹。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 760
#let H = 775
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c06040")
  let x0 = 150
  let x1 = 720
  let yb = 650
  let yt = 30
  let X(v) = x0 + v / 3800 * (x1 - x0)
  let Y(v) = yb - (v - 0.05) / 0.68 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(500), "500"), (X(1500), "1500"), (X(2500), "2500"), (X(3500), "3500")),
    yt: ((Y(0.1), "0.1"), (Y(0.2), "0.2"), (Y(0.3), "0.3"), (Y(0.4), "0.4"), (Y(0.5), "0.5"), (Y(0.6), "0.6"), (Y(0.7), "0.7")),
    w: 3.0, tick: 12, px: 29, xlabel: [文件偏移量], ylabel: [唯一占比])
  // 折线：两端低，中间高位；在 3200 与 3800 附近出现深谷
  let pts = ()
  for i in range(240) {
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.5) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 2.1) * 12345.678)
    let off = i * 16
    let base = 0.58 + (calc.abs(r1) - 0.5) * 0.26
    // 初始上升段
    if off < 250 { base = 0.22 + 0.38 * (off / 250) }
    // 文件边界深谷
    if calc.abs(off - 3200) < 110 { base = 0.18 + 0.2 * calc.abs(off - 3200) / 110 }
    if off > 3720 { base = 0.10 + 0.3 * (3800 - off) / 80 }
    pts.push((X(off), Y(calc.max(0.08, calc.min(0.68, base)))))
  }
  line(pts, c: brn, w: 2.6)
})
