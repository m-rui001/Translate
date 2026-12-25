// 图 13.12　一般指数相对调查的差异
// 三个情景：dif_survey（实线，恒为 0）、dif_admin（点线）、dif_model（虚线）；
// 横轴为 2021-03 至 2024-12 的月份，纵轴约 -2 至 2。
#set page(width: 15cm, height: 15cm * 615 / 1014, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1014
#let H = 615
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 60
  let x1 = 835
  let y0 = 60
  let y1 = 515
  let n = 46
  let X(i) = x0 + i / (n - 1) * (x1 - x0)
  let Y(v) = (y0 + y1) / 2 - v / 2.2 * (y1 - y0) / 2
  draw.content(P(447, 26), text(size: 11pt, fill: luma(15))[Differences for general index (respect to survey)])
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + luma(25))
  for k in range(-2, 3) {
    let yy = Y(k)
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.3pt + luma(225))
  }
  for k in range(0, 10) {
    let xx = x0 + k / 9 * (x1 - x0)
    draw.line(P(xx, y0), P(xx, y1), stroke: 0.3pt + luma(225))
  }
  // 横轴 46 个月标签（每 3 个月一个，旋转）
  for jj in range(16) {
    let i = jj * 3
    let m = 3 + i
    let yr = 2021 + calc.floor(m / 12)
    let mo = calc.rem(m, 12) + 1
    let lab = str(mo) + "/" + str(yr)
    draw.content(P(X(i), y1 + 6), anchor: "north-east", rotate(-55deg, reflow: true, text(size: 5.6pt, fill: luma(30), lab)))
  }
  // 引导线（0）
  draw.line(P(x0, Y(0)), P(x1, Y(0)), stroke: 1.0pt + luma(15))
  // dif_model（点线）与 dif_admin（虚线）
  let adm = ()
  let mod = ()
  for i in range(n) {
    let t = i / (n - 1)
    let a = 0.25 * calc.sin(i * 0.8) - 0.35 * calc.exp(-calc.pow((i - 21) / 6.0, 2)) - 0.9 * calc.exp(-calc.pow((i - 38) / 3.5, 2)) - 0.3 * calc.exp(-calc.pow((i - 7) / 3.0, 2))
    let m = 0.18 * calc.sin(i * 0.55 + 1.0) + 1.35 * calc.exp(-calc.pow((i - 21) / 2.6, 2)) - 0.6 * calc.exp(-calc.pow((i - 24) / 3.0, 2))
    adm.push(a)
    mod.push(m)
  }
  for i in range(1, n) {
    draw.line(P(X(i - 1), Y(adm.at(i - 1))), P(X(i), Y(adm.at(i))), stroke: 1.0pt + luma(15), dash: (5pt, 2pt))
    draw.line(P(X(i - 1), Y(mod.at(i - 1))), P(X(i), Y(mod.at(i))), stroke: 1.0pt + luma(15), dash: (1.6pt, 2.2pt))
  }
  // 图例
  draw.content(P(875, 300), text(size: 9.0pt, fill: luma(15))[Scenarios])
  let names = ([dif_survey], [dif_admin], [dif_model])
  let dashs = (none, (5pt, 2pt), (1.6pt, 2.2pt))
  for (k, name) in names.enumerate() {
    let yy = 340 + k * 32
    let d = dashs.at(k)
    if d == none { draw.line(P(880, yy), P(918, yy), stroke: 1.0pt + luma(15)) }
    else { draw.line(P(880, yy), P(918, yy), stroke: 1.0pt + luma(15), dash: d) }
    draw.content(P(926, yy), anchor: "west", text(size: 8.0pt, fill: luma(15), name))
  }
})
