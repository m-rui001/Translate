// 表 18.1 图形表示（6/6）：VI 型——高斯型偏好函数
// 原图：figures/tab18_1_6.png（90×73 px）
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 90
#let H = 73
#let u = 3.2 / W
#set page(width: 3.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, fill: black)
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lw = 0.9pt
  let st = stroke(paint: black, thickness: lw)
  draw.line(P(13, 60), P(87, 60), stroke: st, mark: (end: (symbol: ">", fill: black, scale: 0.45)))
  draw.line(P(16, 66), P(16, 6), stroke: st, mark: (end: (symbol: ">", fill: black, scale: 0.45)))
  // 高斯型函数：P(d) = 1 - exp(-d²/(2s²))，用密集折线逼近平滑曲线
  let x0 = 16
  let xn = 84
  let ylo = 60
  let yhi = 14
  let n = 30
  let pts = range(n + 1).map(i => {
    let t = i / n
    let x = x0 + (xn - x0) * t
    let val = 1 - calc.exp(-5.2 * t * t)
    P(x, ylo - (ylo - yhi) * val)
  })
  draw.line(..pts, stroke: st)
  let xs = 55
  draw.line(P(18, 14), P(xn, 14), stroke: (paint: black, thickness: lw, dash: "dashed"))
  draw.line(P(xs, 60), P(xs, 31), stroke: (paint: black, thickness: lw, dash: "dashed"))
  draw.content(P(7, 60), text(size: 8pt)[0], anchor: "east")
  draw.content(P(9, 14), text(size: 8pt)[1], anchor: "east")
  draw.content(P(10, 7), text(size: 8pt)[P], anchor: "west")
  draw.content(P(9, 65), text(size: 8pt)[0], anchor: "north")
  draw.content(P(xs - 1, 65), text(size: 8pt)[s], anchor: "north")
  draw.content(P(84, 64), text(size: 8pt)[d], anchor: "north")
})
