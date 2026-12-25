// 图 7.9 各国基尼系数与人均 GNI（对数横轴，按地区着色）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 595
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#666666")
#let orc = rgb("#c87838")
#let grc = rgb("#3a9a6a")
#let blc = rgb("#3a70b0")
#let dkc = rgb("#2f2f2f")
#let X(g) = 120 + calc.log(g / 500, base: 10) * 395
#let Y(v) = 545 - (v - 20) * (505 / 50)
#let rnd(i) = calc.rem(calc.abs(calc.sin(i * 12.9898) * 43758.5453), 1)
#let rnd2(i) = calc.rem(calc.abs(calc.sin(i * 78.233 + 1.7) * 12345.678), 1)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (v, y) in ((70, 45), (65, 95), (60, 146), (55, 196), (50, 247), (45, 297), (40, 348), (35, 398), (30, 449), (25, 499), (20, 545)) {
    ln((110, y), (1000, y), col: gridc, t: 1.1pt)
    txt(100, y, str(v), size: fs(17), anchor: "east")
  }
  ln((120, 45), (120, 545), col: gray, t: 2.2pt)
  ln((120, 545), (990, 545), col: gray, t: 2.2pt)
  for (g, t) in ((500, "500"), (5000, "5,000"), (50000, "50,000")) { txt(X(g), 560, t, size: fs(17)) }
  txt(500, 584, [人均国民总收入（GNI），按 2017 年购买力平价美元/年计], size: fs(18))
  txt(38, 270, [基尼系数（100=最不平等）], size: fs(18), angle: -90deg, anchor: "center")
  // 其他国家：深灰小点
  for i in range(150) {
    let g = 700 * calc.pow(10, rnd(i) * 2.4)
    let v = 47 - 8 * calc.log(g / 700, base: 10) + (rnd2(i) - 0.5) * 22
    let vv = calc.max(23, calc.min(58, v))
    circle(X(g), Y(vv), 3.2, fill: dkc, stroke: none)
  }
  // 拉丁美洲：绿色空心三角
  for i in range(90) {
    let g = 2600 * calc.pow(10, rnd(i + 13) * 0.95)
    let v = 52 + (rnd2(i + 13) - 0.5) * 15 + 3 * calc.sin(i * 0.5)
    let vv = calc.max(37, calc.min(62, v))
    let x = X(g); let y = Y(vv)
    pl(((x - 5, y + 4), (x + 5, y + 4), (x, y - 5)), stroke: (paint: grc, thickness: 1.4pt), close: true)
  }
  // 南部非洲：橙色空心方块
  for i in range(14) {
    let g = 2000 * calc.pow(10, rnd(i + 40) * 0.95)
    let v = 56 + rnd2(i + 40) * 9
    let x = X(g); let y = Y(v)
    rect(x - 5, y - 5, x + 5, y + 5, stroke: (paint: orc, thickness: 1.4pt))
  }
  // 美国：蓝色空心圆
  for (g, v) in ((42000, 38.5), (46000, 40.2), (48000, 39.6), (50000, 40.5), (51000, 40.8), (52000, 41.0), (53000, 40.6), (54000, 40.0)) {
    circle(X(g), Y(v), 6, fill: none, stroke: (paint: blc, thickness: 1.6pt))
  }
  txt(215, 455, [所有其他国家], size: fs(24), style: "italic", fill: dkc)
  txt(600, 74, [南部非洲], size: fs(22), style: "italic", fill: orc, anchor: "north-west")
  txt(690, 140, [拉丁美洲], size: fs(22), style: "italic", fill: grc, anchor: "north-west")
  txt(870, 400, [美国], size: fs(22), style: "italic", fill: blc, anchor: "north-west")
})
