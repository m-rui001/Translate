// 图 2.21 正弦声压波形的峰值、有效值与峰峰值定义
#set page(width: 12.5cm, height: 6.51cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 764
#let H = 398
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)
#let grey = luma(150)
#let ltgrey = luma(190)

// 竖直双向箭头
#let varrow(x, y0, y1, col: grey) = {
  draw.line(P(x, y0 + 6), P(x, y1 - 6), stroke: 0.8pt + col)
  draw.line(..(P(x, y0), P(x - 5, y0 + 11), P(x + 5, y0 + 11)), close: true, fill: col, stroke: none)
  draw.line(..(P(x, y1), P(x - 5, y1 - 11), P(x + 5, y1 - 11)), close: true, fill: col, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 78
  let x1 = 750
  let y0 = 186 // 零线
  let A = 142   // 峰值振幅（像素）
  let T = x1 - x0

  // 坐标轴
  draw.line(P(x0, 36), P(x0, 338), stroke: 1.0pt + ink)
  draw.line(P(x0, 36), P(x1, 36), stroke: 0.5pt + grey)
  draw.line(P(x0, 328), P(x1, 328), stroke: 0.5pt + grey)
  draw.line(P(x0, y0), P(x1, y0), stroke: 0.6pt + grey)
  // 0.707A 虚线
  let y707 = y0 - A * 0.707
  draw.line(P(x0, y707), P(x1, y707), stroke: (paint: grey, thickness: 0.7pt, dash: (4pt, 4pt)))
  // 轴标签
  draw.content(P(60, 36), anchor: "east", text(size: 10pt, style: "italic", fill: ink)[A])
  draw.content(P(60, 44), anchor: "east", text(size: 8pt, fill: ink)[0.707A])
  draw.content(P(60, y0), anchor: "east", text(size: 9pt, fill: ink)[0])
  draw.content(P(60, 336), anchor: "east", text(size: 10pt, style: "italic", fill: ink)[-A])
  // 旋转的纵轴文字 "声压"
  draw.content(P(22, y0), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[声压]))
  // 横轴 "Time →"
  draw.content(P(430, 380), anchor: "center", text(size: 10pt, fill: ink)[时间])
  draw.line(P(495, 380), P(560, 380), stroke: 1.2pt + ink)
  draw.line(..(P(560, 380), P(548, 373), P(548, 387)), close: true, fill: ink, stroke: none)

  // 正弦曲线：一个完整周期
  let pts = ()
  for i in range(241) {
    let t = i / 240
    let x = x0 + t * T
    let y = y0 - A * calc.sin(t * 360deg)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: 2.0pt + ink)

  // 峰值箭头 p_pk（从零线到 +A，位于波峰处）
  let xpk = x0 + T * 0.25
  varrow(xpk, y0, y0 - A)
  draw.content(P(xpk + 16, (y0 + y0 - A) / 2), anchor: "west", text(size: 11pt, style: "italic", fill: ink)[p#sub[pk]])

  // 有效值箭头 p_rms（从零线到 0.707A，位于波峰右侧）
  let xrms = x0 + T * 0.31
  varrow(xrms, y0, y707)
  draw.content(P(xrms + 16, (y0 + y707) / 2), anchor: "west", text(size: 11pt, style: "italic", fill: ink)[p#sub[rms]])

  // 峰峰值箭头 p_pk-pk（从 -A 到 +A）
  let xpp = x0 + T * 0.75
  varrow(xpp, y0 - A, y0 + A)
  draw.content(P(xpp - 14, (y0 - A + y0 + A) / 2), anchor: "east", text(size: 11pt, style: "italic", fill: ink)[p#sub[pk-pk]])
})
