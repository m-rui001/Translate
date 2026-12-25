// 图 5.4 传播损失随距离 r/L 变化：柱面、有限线源与球面扩展对比
#set page(width: 10.5cm, height: 4.95cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 891
#let H = 420
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let red = rgb("#c92a1a")
#let green = rgb("#2a8a2a")
#let gl = luma(150)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 90
  let x1 = 860
  let y0 = 30
  let y1 = 390
  // 坐标映射：x 0.1..20 对数；y 0..-50 dB
  let fx(r) = x0 + (calc.log(r, base: 10) - calc.log(0.1, base: 10)) / (calc.log(20, base: 10) - calc.log(0.1, base: 10)) * (x1 - x0)
  let fy(db) = y0 + (-db) / 50 * (y1 - y0)
  // 网格与框
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + ink)
  for i in range(0, 11) {
    let y = y0 + i / 10 * (y1 - y0)
    draw.line(P(x0, y), P(x1, y), stroke: 0.35pt + luma(205))
    draw.line(P(x0 - 5, y), P(x0, y), stroke: 0.6pt + ink)
    draw.content(P(x0 - 10, y), anchor: "east", text(size: 9pt, fill: ink)[#(-i * 5)])
  }
  // x 对数刻度
  let ticks = ((0.1, "0,1"), (0.2, "0,2"), (0.5, "0,5"), (1, "1"), (2, "2"), (5, "5"), (10, "10"), (20, "20"))
  for (r, s) in ticks {
    let x = fx(r)
    draw.line(P(x, y1), P(x, y1 + 5), stroke: 0.6pt + ink)
    draw.content(P(x, y1 + 20), anchor: "center", text(size: 9pt, fill: ink)[#s])
  }
  draw.content(P((x0 + x1) / 2, y1 + 44), anchor: "center", text(size: 11pt, fill: ink)[r/L])
  draw.content(P(34, (y0 + y1) / 2), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[Transmission loss [dB]]))

  // 三条曲线
  let cyl(r) = -10 * calc.log(r / 0.1, base: 10)
  let sph(r) = -20 * calc.log(r / 0.1, base: 10)
  let fin(r) = -10 * calc.log(r / 0.1, base: 10) - 10 * calc.log((1 + calc.pow(r / 0.9, 2)) / (1 + calc.pow(0.1 / 0.9, 2)), base: 10) * 0.55
  for (fn, col) in ((cyl, ink), (fin, red), (sph, green)) {
    let pts = ()
    for i in range(0, 241) {
      let lr = calc.log(0.1, base: 10) + i / 240 * 2.301
      let r = calc.pow(10, lr)
      pts.push(P(fx(r), fy(calc.max(-50, fn(r)))))
    }
    draw.line(..pts, stroke: 1.8pt + col)
  }
  // 图例
  draw.rect(P(440, 42), P(846, 122), fill: white, stroke: 0.7pt + ink)
  let leg = ((ink, [柱面扩展 −3 dB/dd]), (red, [有限长线源]), (green, [球面扩展 −6 dB/dd]))
  for (i, (col, txt)) in leg.enumerate() {
    let y = 60 + i * 24
    draw.line(P(452, y), P(502, y), stroke: 1.8pt + col)
    draw.content(P(510, y), anchor: "west", text(size: 9.4pt, fill: ink)[#txt])
  }
})
