// =====================================================================
// 图 14.3 —— 已发布漏洞数量随时间的变化（2002–2003）
// 原图：figures/14.3.png（740×742）
// 棕色细柱表示每日/每周发布漏洞数，2003 年末出现一个高柱。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 740
#let H = 742
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c06040")
  let x0 = 140
  let x1 = 720
  let yb = 640
  let yt = 30
  let Y(v) = yb - v / 400 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((x0 + 30, "2002-01-11"), (x0 + 250, "2003-05-21"), (x0 + 520, "2003-11-03")),
    yt: ((Y(0), "0"), (Y(100), "100"), (Y(200), "200"), (Y(300), "300"), (Y(400), "400")),
    w: 3.0, tick: 12, px: 28, xlabel: [], ylabel: [已发布漏洞])
  // 约 160 根细柱
  for i in range(160) {
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.4) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 1.8) * 12345.678)
    let x = x0 + 20 + i * 4.3
    let h = if i == 118 { 385 } else if calc.abs(r1) < 0.72 { 5 + 22 * calc.abs(r2) } else { 25 + 55 * calc.abs(r1) }
    draw.line(P(x, Y(0)), P(x, Y(h)), stroke: st(c: brn, w: 3.2))
  }
})
