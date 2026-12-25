// 图 13.13 大山雀在不同背景噪声下的鸣唱检测：(a) 不同噪声条件的检测阈值；(b) 正确反应百分比
#set page(width: 12cm, height: 4.70cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 804
#let H = 315
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== (a) 阈值 =====
  draw.content(P(16, 16), anchor: "west", text(size: 9pt, fill: ink)[(a)])
  let x0 = 72
  let x1 = 380
  let y0 = 30
  let y1 = 240
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.9pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 0.9pt + ink)
  // x: 4 类噪声条件；y: 阈值 dB 0..80
  let cats = ("安静", "林地", "城市", "晨鸣")
  let vals = (36, 42, 48, 58)
  let fy(v) = y1 - v / 80 * (y1 - y0)
  for v in (0, 20, 40, 60, 80) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.28pt + luma(218))
    draw.content(P(x0 - 5, fy(v)), anchor: "east", text(size: 7pt, fill: ink)[#v])
  }
  for (i, c) in cats.enumerate() {
    let x = x0 + (i + 0.5) / 4 * (x1 - x0)
    // 三角形标记
    let y = fy(vals.at(i))
    draw.line(..(P(x, y - 10), P(x - 8, y + 6), P(x + 8, y + 6)), close: true, fill: ink, stroke: 0.8pt + ink)
    draw.content(P(x, y1 + 16), anchor: "center", text(size: 6.4pt, fill: ink, rotate(28deg, reflow: true)[#c]))
  }
  draw.content(P((x0 + x1) / 2, y1 + 42), anchor: "center", text(size: 8pt, fill: ink)[噪声条件])
  draw.content(P(20, (y0 + y1) / 2), anchor: "center", text(size: 8pt, fill: ink, rotate(-90deg, reflow: true)[检测阈值（dB）]))

  // ===== (b) 正确反应百分比 =====
  draw.content(P(450, 16), anchor: "west", text(size: 9pt, fill: ink)[(b)])
  let bx0 = 500
  let bx1 = 770
  let by0 = 30
  let by1 = 240
  draw.line(P(bx0, by0), P(bx0, by1), stroke: 0.9pt + ink)
  draw.line(P(bx0, by1), P(bx1, by1), stroke: 0.9pt + ink)
  let bv = (76, 68, 62, 56)
  let fby(v) = by1 - (v - 50) / 30 * (by1 - by0)
  for v in (50, 60, 70, 80) {
    draw.line(P(bx0, fby(v)), P(bx1, fby(v)), stroke: 0.28pt + luma(218))
    draw.content(P(bx0 - 5, fby(v)), anchor: "east", text(size: 7pt, fill: ink)[#v])
  }
  let bpts = ()
  for (i, v) in bv.enumerate() {
    let x = bx0 + (i + 0.5) / 4 * (bx1 - bx0)
    bpts.push(P(x, fby(v)))
    draw.circle(P(x, fby(v)), radius: 4 * u, fill: ink, stroke: none)
  }
  draw.line(..bpts, stroke: 1.2pt + ink)
  for (i, c) in cats.enumerate() {
    let x = bx0 + (i + 0.5) / 4 * (bx1 - bx0)
    draw.content(P(x, by1 + 16), anchor: "center", text(size: 6.4pt, fill: ink, rotate(28deg, reflow: true)[#c]))
  }
  draw.content(P((bx0 + bx1) / 2, by1 + 42), anchor: "center", text(size: 8pt, fill: ink)[噪声条件])
  draw.content(P(456, (by0 + by1) / 2), anchor: "center", text(size: 8pt, fill: ink, rotate(-90deg, reflow: true)[正确率（%）]))
})
