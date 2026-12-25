// 图 12.2 空气与水中声压参考值关系：1 µPa in water 比 20 µPa in air 高 62 dB（36 dB 压力-声强关系 + 26 dB 参考差）
#set page(width: 10cm, height: 8.70cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 561
#let H = 488
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let blue = rgb("#2a55b0")
#let red = rgb("#c02020")

// 蓝色水平向右箭头
#let harrow(y, x0, x1) = {
  draw.line(P(x0, y), P(x1, y), stroke: 3.2pt + blue)
  draw.line(..(P(x1 - 26, y - 13), P(x1, y), P(x1 - 26, y + 13)), close: true, fill: blue, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三条蓝色箭头
  harrow(30, 8, 410)
  harrow(268, 96, 410)
  harrow(444, 8, 410)
  // 左侧红色双向箭头：62 dB
  let vline(x, y0, y1) = {
    draw.line(P(x, y0), P(x, y1), stroke: 2.4pt + red)
    draw.line(..(P(x - 11, y0 + 24), P(x, y0), P(x + 11, y0 + 24)), close: true, fill: red, stroke: none)
    draw.line(..(P(x - 11, y1 - 24), P(x, y1), P(x + 11, y1 - 24)), close: true, fill: red, stroke: none)
  }
  vline(76, 42, 434)
  draw.content(P(46, 236), anchor: "center", text(size: 16pt, fill: red, rotate(-90deg, reflow: true)[62 dB]))
  // 36 dB（上段）
  vline(170, 42, 258)
  draw.content(P(140, 150), anchor: "center", text(size: 16pt, fill: red, rotate(-90deg, reflow: true)[36 dB]))
  // 26 dB（下段）
  vline(170, 280, 434)
  draw.content(P(140, 358), anchor: "center", text(size: 16pt, fill: red, rotate(-90deg, reflow: true)[26 dB]))
  // 说明文字
  draw.content(P(194, 44), anchor: "west", text(size: 15pt, fill: ink)[声压-声强])
  draw.content(P(194, 96), anchor: "west", text(size: 15pt, fill: ink)[关系（])
  draw.content(P(194, 148), anchor: "west", text(size: 15pt, fill: ink)[空气与水）])
  draw.content(P(400, 252), anchor: "west", text(size: 16pt, fill: ink)[20 µPa])
  draw.content(P(400, 304), anchor: "west", text(size: 16pt, fill: ink)[空气参考])
  draw.content(P(400, 430), anchor: "west", text(size: 16pt, fill: ink)[1 µPa 参考])
  draw.content(P(400, 474), anchor: "west", text(size: 16pt, fill: ink)[水中])
})
