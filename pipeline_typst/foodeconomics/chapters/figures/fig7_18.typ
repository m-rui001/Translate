// 图 7.18 无法负担健康饮食的人口比例与报告食品不安全的人口比例
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 612
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#666666")
#let grn = rgb("#4a8a4a")
#let gfill = rgb("#a8d0a0")
#let red = rgb("#b02a2a")
#let X(g) = 85 + calc.log(g / 500, base: 10) * 375
#let Y(v) = 550 - v * (500 / 100)
#let rnd(i) = calc.rem(calc.abs(calc.sin(i * 12.9898 + 0.7) * 43758.5453), 1)
#let rnd2(i) = calc.rem(calc.abs(calc.sin(i * 78.233 + 4.1) * 12345.678), 1)
#let cross(x, y, s: 5) = { ln((x - s, y - s), (x + s, y + s), col: red, t: 1.6pt); ln((x - s, y + s), (x + s, y - s), col: red, t: 1.6pt) }

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for v in (0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100) {
    ln((80, Y(v)), (985, Y(v)), col: gridc, t: 1.0pt)
    txt(72, Y(v), str(v), size: fs(16), fill: soft, anchor: "east")
  }
  ln((85, 45), (85, 552), col: gray, t: 2.0pt)
  ln((85, 550), (985, 550), col: gray, t: 2.0pt)
  for (g, t) in ((500, "500"), (5000, "5,000"), (50000, "50,000")) {
    ln((X(g), 45), (X(g), 550), col: gridc, t: 1.0pt)
    txt(X(g), 567, t, size: fs(16), fill: soft)
  }
  txt(500, 594, [2017 年美元购买力平价下的人均 GNI（对数尺度）], size: fs(18), fill: soft)
  txt(48, 290, [2017 年人口百分比], size: fs(18), fill: soft, angle: -90deg, anchor: "center")
  // 绿色圆点：无法负担健康饮食的人口比例
  for i in range(220) {
    let g = 1000 * calc.pow(10, rnd(i) * 2.05)
    let base = calc.max(0, 105 - 30 * calc.log(g / 1000, base: 10))
    let v = base + (rnd2(i) - 0.45) * 32 * calc.min(1, base / 40)
    let vv = calc.max(0, calc.min(99, v))
    circle(X(g), Y(vv), 5.5, fill: gfill, stroke: (paint: grn, thickness: 1.6pt))
  }
  // 红色 ×：报告食品不安全的人口比例
  for i in range(140) {
    let g = 1500 * calc.pow(10, rnd(i + 55) * 2.0)
    let base = calc.max(0, 90 - 27 * calc.log(g / 1000, base: 10))
    let v = base + (rnd2(i + 55) - 0.45) * 26 * calc.min(1, base / 30)
    let vv = calc.max(0, calc.min(80, v))
    cross(X(g), Y(vv), s: 4.5)
  }
  txt(735, 115, [负担不起健康饮食的 \ 人口比例], size: fs(22), fill: grn, anchor: "north-west")
  txt(105, 336, [报告上一年经历 \ 粮食不安全的人口比例], size: fs(22), fill: red, anchor: "north-west")
})
