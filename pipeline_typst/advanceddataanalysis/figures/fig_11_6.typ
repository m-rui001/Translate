// 图 11.6：今日降水量 vs 明日降水量散点图，两侧带 rug（数据密集于原点附近）
#set page(width: 12cm, height: (12 * 736 / 809) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 809
#let H = 736
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
// 两轴均 0..400
#let X(x) = 132.0 + x * (554.5 / 400.0)
#let Y(y) = 606.0 - y * (497.0 / 400.0)
#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1414) * 43758.5453
  v - calc.floor(v)
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(107, 8), P(799, 629), stroke: 0.9pt + ink)
  xaxis(P, 629, ((132.5, [0]), (271, [100]), (409.5, [200]), (548, [300]), (686.5, [400])))
  yaxis(P, 107, ((606, [0]), (482, [100]), (358, [200]), (233.5, [300]), (109, [400])))
  draw.content(P(453, 700), text(size: 9pt)[今日降水量（1/100 英寸）], anchor: "center")
  draw.content(P(35, 320), text(size: 9pt, rotate(-90deg, reflow: true)[明日降水量（1/100 英寸）]), anchor: "center")
  // 主体散点（大量小点，按指数衰减分布生成，确定性）
  for i in range(0, 2600) {
    let x = 42 * calc.pow(-calc.ln(calc.max(1e-6, rnd(i + 1))), 1.55)
    let y = (12 + 0.75 * x) * calc.pow(-calc.ln(calc.max(1e-6, rnd(i + 4001))), 1.5) * 0.55
    if x < 395 and y < 395 {
      draw.circle(P(X(x), Y(y)), radius: 0.5pt, fill: luma(70), stroke: none)
    }
  }
  // 少量离群大点
  for (x, y) in ((170, 400), (250, 350), (305, 295), (390, 270), (440, 200), (212, 215), (120, 260), (60, 180)) {
    draw.circle(P(X(x), Y(y)), radius: 1.6pt, fill: white, stroke: 0.6pt + ink)
  }
  // 底部与左侧 rug
  for i in range(0, 180) {
    let x = 280 * calc.pow(rnd(i + 71), 2.6)
    if x < 400 { draw.line(P(X(x), 629), P(X(x), 621), stroke: 0.3pt + luma(120)) }
    let y = 280 * calc.pow(rnd(i + 9001), 2.6)
    if y < 400 { draw.line(P(107, Y(y)), P(115, Y(y)), stroke: 0.3pt + luma(120)) }
  }
})
