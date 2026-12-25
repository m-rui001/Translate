// =====================================================================
// 图 16.5  速度—时间曲线：全速（Spitzfahrt，黑）、最大速度滑行（蓝）、
//          低于最大速度滑行（红），附三段德文能耗信息框
// 原图：fig_16_5.png（990×361 px）。速度 0–100 km/h，时间 0–70 s。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 990
#let H = 361
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let red = rgb("#e01a1a")
#let blue = rgb("#1a3ae0")

#canvas({
  draw.rect(P(0, 0), P(990, 361), fill: white, stroke: none)
  // 绘图区 x 90..900，y 22..300；速度 0..100，时间 0..70
  let X(t) = 90 + t / 70 * 810
  let Y(v) = 300 - v / 100 * 278
  draw.rect(P(90, 22), P(900, 300), fill: rgb("#f2f2f2"), stroke: 0.8pt + luma(120))
  // 网格
  for v in (10, 20, 30, 40, 50, 60, 70, 80, 90) {
    draw.line(P(90, Y(v)), P(900, Y(v)), stroke: (paint: luma(160), thickness: 0.4pt, dash: "dotted"))
  }
  for t in (10, 20, 30, 40, 50, 60) {
    draw.line(P(X(t), 22), P(X(t), 300), stroke: (paint: luma(160), thickness: 0.4pt, dash: "dotted"))
  }
  for v in (0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100) {
    draw.content(P(80, Y(v)), text(size: 10pt)[#v], anchor: "east")
  }
  for t in (0, 10, 20, 30, 40, 50, 60, 70) {
    draw.content(P(X(t), 316), text(size: 10pt)[#t], anchor: "center")
  }
  // 加速段（三线重合）：0,0 → 23.3,74.5
  draw.line(P(X(0), Y(0)), P(X(23.3), Y(74.5)), stroke: 2.4pt + red)
  // 黑色全速：加速到 28s,80 → 40s,80 → 64s,0
  draw.line(P(X(23.3), Y(74.5)), P(X(28), Y(80)), P(X(40), Y(80)), P(X(64), Y(0)), stroke: 2.2pt + black)
  // 蓝色滑行：28s,80 → 46s,68 → 65s,0
  draw.line(P(X(28), Y(80)), P(X(46), Y(68)), P(X(65), Y(0)), stroke: 2.2pt + blue)
  // 红色：23.3s,74.5 → 51.5s,54.5 → 67s,0
  draw.line(P(X(23.3), Y(74.5)), P(X(51.5), Y(54.5)), P(X(67), Y(0)), stroke: 2.2pt + red)
  // 三个德文信息框
  let box(x1, y1, x2, y2, lines, col) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 1pt + col)
    for (i, ln) in lines.enumerate() {
      let st = if i == 0 { (weight: "bold", decoration: "underline") } else { (weight: "regular", decoration: "none") }
      let content-t = if i == 1 { text(size: 8pt, fill: col)[#ln] } else if i == 2 { text(size: 8pt, fill: col)[#ln] } else { text(size: 8pt, fill: if i == 0 { black } else { col })[#ln] }
      draw.content(P(x1 + 6, y1 + 12 + i * 15), content-t, anchor: "west")
    }
  }
  draw.rect(P(178, 26), P(312, 82), fill: white, stroke: 1pt + black)
  draw.content(P(188, 38), text(size: 7.5pt, weight: "bold")[尖峰运行], anchor: "west")
  draw.content(P(188, 54), text(size: 7pt)[行驶时间：64 s], anchor: "west")
  draw.content(P(188, 70), text(size: 7pt)[能量：13 kWh], anchor: "west")
  draw.rect(P(374, 26), P(516, 82), fill: white, stroke: 1pt + blue)
  draw.content(P(384, 38), text(size: 7.5pt, weight: "bold", fill: blue)[从最大速度滑行], anchor: "west")
  draw.content(P(384, 54), text(size: 7pt, fill: blue)[行驶时间：65 s], anchor: "west")
  draw.content(P(384, 70), text(size: 7pt, fill: blue)[能量：12 kWh], anchor: "west")
  draw.rect(P(600, 26), P(742, 82), fill: white, stroke: 1pt + red)
  draw.content(P(610, 38), text(size: 7.5pt, weight: "bold", fill: red)[低于最大速度滑行], anchor: "west")
  draw.content(P(610, 54), text(size: 7pt, fill: red)[行驶时间：67 s], anchor: "west")
  draw.content(P(610, 70), text(size: 7pt, fill: red)[能量：9 kWh], anchor: "west")
  // 轴标题
  draw.content(P(495, 348), text(size: 14pt)[时间（s）], anchor: "center")
  draw.content(P(30, 165), text(size: 14pt)[#rotate(-90deg)[速度（km/h）]], anchor: "center")
})
