// 图 16.6：Thomson 模型下 FA p 值的抽样分布（200 次重复的经验 CDF）
#set page(width: 11cm, height: (11 * 826 / 828) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 828
#let H = 826
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// 坐标：p 0..1 → px172..789；CDF 0..1 → py671..102
#let X(p) = 172.0 + p * 617.0
#let Y(c) = 671.0 - c * 569.0
// 经验 CDF 控制点（从原图曲线量取）
#let cdf = ((0.01,0.02),(0.03,0.04),(0.05,0.07),(0.08,0.10),(0.10,0.13),(0.12,0.15),(0.15,0.18),(0.17,0.21),(0.20,0.24),(0.22,0.27),(0.25,0.31),(0.27,0.33),(0.30,0.37),(0.32,0.40),(0.35,0.42),(0.37,0.45),(0.40,0.47),(0.42,0.51),(0.45,0.53),(0.48,0.55),(0.50,0.58),(0.53,0.61),(0.55,0.62),(0.58,0.67),(0.60,0.68),(0.62,0.72),(0.65,0.73),(0.68,0.78),(0.70,0.80),(0.72,0.83),(0.75,0.85),(0.78,0.87),(0.80,0.89),(0.83,0.91),(0.85,0.92),(0.88,0.94),(0.90,0.95),(0.93,0.97),(0.95,0.98),(0.98,0.99),(0.995,1.0))
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.content(P(453, 28), text(size: 12pt, weight: "bold")[Thomson 模型下 FA p 值的抽样分布], anchor: "center")
  draw.rect(P(106, 72), P(800, 690), stroke: 0.9pt + ink)
  xaxis(P, 690, ((172, [0.0]), (295.5, [0.2]), (419, [0.4]), (542.5, [0.6]), (666, [0.8]), (789, [1.0])))
  yaxis(P, 106, ((671, [0.0]), (557, [0.2]), (443, [0.4]), (329, [0.6]), (215, [0.8]), (102, [1.0])))
  draw.content(P(453, 768), text(size: 10pt)[p 值], anchor: "center")
  draw.content(P(453, 800), text(size: 9.5pt)[每次 50 名受试者的 200 次重复], anchor: "center")
  draw.content(P(42, 380), text(size: 10pt, rotate(-90deg, reflow: true)[经验累积分布函数]), anchor: "center")
  // 对角虚线与 0/1 水平虚线
  draw.line(P(X(-0.06), Y(-0.06)), P(X(1.05), Y(1.05)), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  draw.line(P(X(0.0), Y(0.0)), P(X(1.05), Y(0.0)), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
  draw.line(P(X(0.0), Y(1.0)), P(X(1.05), Y(1.0)), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
  // 经验 CDF 点（较粗的黑色圆点）
  for (p, c) in cdf {
    draw.circle(P(X(p), Y(c)), radius: 3.2pt, fill: ink, stroke: none)
  }
})
