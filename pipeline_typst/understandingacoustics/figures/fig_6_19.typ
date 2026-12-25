// =====================================================================
// 图 6.19 —— 传声器输出与附加极化电压的关系（两条线性分支）
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_19.png（952×565 px）
// 左支实线：|mV_ac| = −0.716 V_bias + 96.185, R² = 0.9997
// 右支虚线：|mV_ac| = 0.6995 V_bias − 93.021, R² = 0.9993
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 952
#let Hp = 565
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(20)
#let x0 = 108
#let xmax = 220
#let x1 = 940
#let yb = 480
#let ymax = 100
#let yt = 30
#let X(v) = x0 + v / xmax * (x1 - x0)
#let Y(v) = yb - v / ymax * (yb - yt)

#let diamond(x, y, r: 4) = {
  draw.line(P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, yb), P(x1, yb), stroke: 0.7pt + luma(120))
  draw.line(P(x0, yt), P(x0, yb), stroke: 0.7pt + luma(120))
  // x 刻度：0..220 步长 20
  for i in range(0, 12) {
    let v = i * 20
    draw.line(P(X(v), yb - 5), P(X(v), yb + 5), stroke: 0.6pt + luma(120))
    draw.content(P(X(v), yb + 22), text(size: 10pt)[#v], anchor: "center")
  }
  // y 刻度：0,20,...,80
  for i in range(0, 5) {
    let v = i * 20
    draw.line(P(x0 - 5, Y(v)), P(x0 + 5, Y(v)), stroke: 0.6pt + luma(120))
    draw.content(P(x0 - 10, Y(v)), text(size: 10pt)[#v], anchor: "east")
  }
  // 轴标题
  draw.content(P((x0 + x1) / 2, 545), text(size: 11pt)[Additional Polarization Voltage ($V_"dc"$)], anchor: "center")
  draw.content(P(26, (yt + yb) / 2), text(size: 11pt, rotate(-90deg, reflow: true)[Microphone Output (mV#sub[ac])]), anchor: "center")

  // 左支实线与散点（v = -0.716 V + 96.185）
  let f1(v) = -0.716 * v + 96.185
  draw.line(P(X(0), Y(f1(0))), P(X(134.3), Y(0)), stroke: 1.2pt + ink)
  for (v, y) in ((0, 96), (10, 89), (20, 82), (30, 75), (40, 68), (50, 61), (60, 53), (70, 46), (80, 39), (90, 32), (100, 25), (110, 17)) {
    diamond(X(v), Y(y))
  }
  // 右支虚线与散点（v = 0.6995 V - 93.021）
  let f2(v) = 0.6995 * v - 93.021
  draw.line(P(X(133), Y(0)), P(X(210), Y(f2(210))), stroke: (paint: ink, thickness: 1.2pt, dash: (5pt, 3pt)))
  for (v, y) in ((160, 19), (170, 26), (180, 33), (190, 40), (200, 46), (210, 52)) {
    diamond(X(v), Y(y))
  }

  // 公式标注
  draw.content(P(220, 36), text(size: 11.5pt)[$|m V_"ac"| = -0.716 thin V_"bias" + 96.185$], anchor: "west")
  draw.content(P(330, 72), text(size: 11.5pt)[$R^2 = 0.9997$], anchor: "west")
  draw.content(P(560, 150), text(size: 11.5pt)[$|m V_"ac"| = 0.6995 thin V_"bias" - 93.021$], anchor: "west")
  draw.content(P(660, 188), text(size: 11.5pt)[$R^2 = 0.9993$], anchor: "west")
})
