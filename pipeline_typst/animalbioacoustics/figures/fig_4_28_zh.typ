// 图 4.28 海豚声信号经海面与海底反射到达两个水听器的多途传播几何
#set page(width: 10.5cm, height: 7.27cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 539
#let H = 373
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let blue = rgb("#1f3fa8")
#let green = rgb("#2a9a3a")
#let red = rgb("#d02020")
#let purple = rgb("#6a2a8a")

// 海豚剪影
#let dolphin(cx, cy, s: 1.0) = {
  let body = ()
  for i in range(30) {
    let a = i * 12deg
    let rx = 44 * s
    let ry = 15 * s
    body.push(P(cx + calc.cos(a) * rx + calc.sin(a) * 3 * s, cy + calc.sin(a) * ry))
  }
  draw.line(..body, close: true, fill: luma(170), stroke: 0.9pt + ink)
  // 吻部
  draw.line(..(P(cx + 30 * s, cy - 10 * s), P(cx + 56 * s, cy - 4 * s), P(cx + 32 * s, cy + 6 * s)), close: true, fill: luma(170), stroke: 0.8pt + ink)
  // 背鳍
  draw.line(..(P(cx - 4 * s, cy - 14 * s), P(cx - 12 * s, cy - 30 * s), P(cx + 6 * s, cy - 14 * s)), close: true, fill: luma(160), stroke: 0.8pt + ink)
  // 尾鳍
  draw.line(..(P(cx - 40 * s, cy), P(cx - 62 * s, cy - 12 * s), P(cx - 55 * s, cy), P(cx - 62 * s, cy + 12 * s)), close: true, fill: luma(160), stroke: 0.8pt + ink)
  // 眼
  draw.circle(P(cx + 26 * s, cy - 2 * s), radius: 2.4 * s * u, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 海面（顶部）与海底（底部）
  draw.line(P(20, 44), P(520, 44), stroke: 1.4pt + blue)
  draw.content(P(34, 28), anchor: "west", text(size: 11pt, fill: ink)[海面])
  draw.line(P(20, 340), P(520, 340), stroke: 2.2pt + rgb("#7a5a3a"))
  draw.content(P(34, 356), anchor: "west", text(size: 11pt, fill: ink)[海底])

  // 海豚
  dolphin(235, 178, s: 1.15)
  draw.content(P(140, 152), anchor: "center", text(size: 10pt, fill: ink)[s(x, y)])
  // 水听器 h1 / h2
  let h1 = (410, 120)
  let h2 = (410, 262)
  draw.circle(P(h1.at(0), h1.at(1)), radius: 10 * u, fill: ink, stroke: none)
  draw.circle(P(h2.at(0), h2.at(1)), radius: 10 * u, fill: ink, stroke: none)
  draw.content(P(430, 116), anchor: "west", text(size: 11pt, fill: ink)[h1])
  draw.content(P(430, 266), anchor: "west", text(size: 11pt, fill: ink)[h2])

  // 坐标轴
  draw.line(P(40, 320), P(40, 58), stroke: 0.8pt + ink)
  draw.line(..(P(40, 58), P(34, 72), P(46, 72)), close: true, fill: ink, stroke: none)
  draw.line(P(40, 320), P(130, 320), stroke: 0.8pt + ink)
  draw.line(..(P(130, 320), P(116, 314), P(116, 326)), close: true, fill: ink, stroke: none)
  draw.content(P(28, 80), anchor: "east", text(size: 10pt, fill: ink)[y])
  draw.content(P(128, 308), anchor: "east", text(size: 10pt, fill: ink)[x])

  // 直达信号（红）：海豚 → h1, h2
  draw.line(P(280, 170), P(h1.at(0) - 6, h1.at(1) + 6), stroke: 1.6pt + red)
  draw.line(P(270, 185), P(h2.at(0) - 6, h2.at(1) - 6), stroke: 1.6pt + red)
  // 海面反射（蓝虚线）：s → 海面 → h1
  draw.line(P(280, 165), P(350, 44), stroke: (paint: blue, thickness: 1.2pt, dash: (4pt, 3pt)))
  draw.line(P(350, 44), P(h1.at(0) - 6, h1.at(1) + 8), stroke: (paint: blue, thickness: 1.2pt, dash: (4pt, 3pt)))
  // 海底反射（绿虚线）：s → 海底 → h2
  draw.line(P(270, 195), P(330, 340), stroke: (paint: green, thickness: 1.2pt, dash: (4pt, 3pt)))
  draw.line(P(330, 340), P(h2.at(0) - 6, h2.at(1) - 4), stroke: (paint: green, thickness: 1.2pt, dash: (4pt, 3pt)))

  // 标注
  draw.content(P(300, 96), anchor: "west", text(size: 10pt, fill: blue)[海面反射])
  draw.content(P(310, 312), anchor: "west", text(size: 10pt, fill: green)[海底反射])
  draw.content(P(350, 210), anchor: "west", text(size: 10pt, fill: red)[直达信号])
})
