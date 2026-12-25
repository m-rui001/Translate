// mapply() 概念：把二元函数逐元素应用到两个向量（Xs 与 Ys）并得到 result。原图 837×600。
#set page(width: 12cm, height: 8.602cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12.0 / 837
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#7ec8e3")
#let red = rgb("#c93a5a")

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(837, 600), fill: white, stroke: none)
  // 顶部 R 代码
  draw.content(P(418, 38), text(size: 5.3pt, font: ("Consolas", "DejaVu Sans Mono"), raw("result<-mapply(function(x,y)  sum(x,y),Xs,Ys)")), anchor: "center")
  draw.content(P(418, 82), text(size: 5.3pt, font: ("Consolas", "DejaVu Sans Mono"), raw("result<-mapply(sum,Xs,Ys)")), anchor: "center")
  // 列标题
  draw.content(P(246, 128), text(size: 8.1pt, font: ("Arial", "Noto Sans SC"))[Xs], anchor: "center")
  draw.content(P(316, 128), text(size: 8.1pt, font: ("Arial", "Noto Sans SC"))[Ys], anchor: "center")
  draw.content(P(560, 128), text(size: 8.1pt, font: ("Arial", "Noto Sans SC"))[result], anchor: "center")
  draw.content(P(414, 184), text(size: 7.3pt, font: ("Arial", "Noto Sans SC"))[sum], anchor: "center")
  // 数据：6 行
  let Xs = (0, 1, 2, 3, 4, 5)
  let Ys = (2, 2, 2, 3, 3, 3)
  let Rs = (2, 3, 4, 6, 7, 8)
  let x0 = 224
  let x1 = 274
  let x2 = 294
  let x3 = 344
  let x4 = 548
  let x5 = 598
  let y0 = 200
  let ch = 52
  for r in range(6) {
    let yy = y0 + r * ch
    // Xs 单元格（蓝）
    draw.rect(P(x0, yy), P(x1, yy + ch), fill: blue, stroke: 1.4pt + black)
    draw.content(P((x0 + x1) / 2, yy + ch / 2), text(size: 6.5pt, font: ("Arial", "Noto Sans SC"))[#(Xs.at(r))], anchor: "center")
    // Ys 单元格（红）
    draw.rect(P(x2, yy), P(x3, yy + ch), fill: red, stroke: 1.4pt + black)
    draw.content(P((x2 + x3) / 2, yy + ch / 2), text(size: 6.5pt, font: ("Arial", "Noto Sans SC"))[#(Ys.at(r))], anchor: "center")
    // 行号
    draw.content(P(x0 - 14, yy + ch / 2), text(size: 4.5pt)[#(r + 1)], anchor: "east")
    // 箭头到 result
    draw.line(P(x3, yy + ch / 2), P(x4 - 4, yy + ch / 2), stroke: 4.0pt + black, mark: (end: "stealth"))
    // result 单元格
    draw.rect(P(x4, yy), P(x5, yy + ch), fill: white, stroke: 1.4pt + black)
    draw.content(P((x4 + x5) / 2, yy + ch / 2), text(size: 6.5pt, font: ("Arial", "Noto Sans SC"))[#(Rs.at(r))], anchor: "center")
  }
})
