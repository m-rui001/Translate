// 图 11.5：Snoqualmie 降水量的直方图（密度刻度），底部带 rug
#set page(width: 12cm, height: (12 * 803 / 784) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 784
#let H = 803
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
// x：0..400 映射 px132..774；y：0..0.065 映射 px673..156
#let X(x) = 132.0 + x * (642.0 / 400.0)
#let Y(y) = 673.0 - y * (517.0 / 0.065)
// 直方图 (起点, 宽度, 密度)（从原图量取）
#let bars = ((0, 10, 0.065), (10, 10, 0.008), (20, 10, 0.005), (30, 10, 0.004), (40, 10, 0.003), (50, 10, 0.002), (60, 10, 0.0015), (70, 10, 0.001), (80, 10, 0.0008), (90, 10, 0.0005), (100, 10, 0.0004), (110, 10, 0.0003))
#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1414) * 43758.5453
  v - calc.floor(v)
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  for (x0, w, h) in bars {
    draw.rect(P(X(x0), Y(0)), P(X(x0 + w), Y(h)), fill: luma(235), stroke: 0.6pt + ink)
  }
  draw.rect(P(107, 156), P(774, 673), stroke: 0.9pt + ink)
  xaxis(P, 673, ((132, [0]), (293, [100]), (453, [200]), (614, [300]), (774, [400])))
  yaxis(P, 107, ((673, [0.00]), (587, [0.01]), (500, [0.02]), (414, [0.03]), (328, [0.04]), (242, [0.05]), (156, [0.06])))
  draw.content(P(440, 745), text(size: 9pt)[Snoqualmie], anchor: "center")
  draw.content(P(40, 415), text(size: 9pt, rotate(-90deg, reflow: true)[密度]), anchor: "center")
  draw.content(P(440, 62), text(size: 10pt)[Snoqualmie 直方图], anchor: "center")
  // 底部 rug（灰色细竖线，密集在 0–200）
  for i in range(0, 120) {
    let x = 400 * calc.pow(rnd(i + 3), 2.4)
    draw.line(P(X(x), 673), P(X(x), 666), stroke: 0.3pt + luma(120))
  }
})
