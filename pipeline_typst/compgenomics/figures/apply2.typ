// apply() 按列求和示意：mat 的每一列元素相加得到 result 向量。原图 675×750。
#set page(width: 9.5cm, height: 10.556cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 9.5 / 675
#let P(x, y) = (x * u, -y * u)
#let cellblue = rgb("#b3e5f5")
#let fs = 10pt

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(675, 750), fill: white, stroke: none)
  // 顶部 R 代码
  draw.content(P(337, 30), text(size: fs, font: ("Consolas", "DejaVu Sans Mono"))[result\<-apply(mat,2,function(x) sum(x) )], anchor: "center")
  draw.content(P(337, 66), text(size: fs, font: ("Consolas", "DejaVu Sans Mono"))[result\<-apply(mat,2,sum)], anchor: "center")
  draw.content(P(360, 118), text(size: 12pt, font: ("Arial", "Noto Sans SC"))[Columns], anchor: "center")
  // 矩阵 4 行 × 6 列
  let data = ((3, 3, 3, 1, 1, 1), (0, 0, 0, 1, 1, 1), (3, 0, 0, 0, 1, 1), (3, 0, 3, 0, 0, 0))
  let x0 = 180
  let y0 = 156
  let cw = 58
  let ch = 46
  for (r, row) in data.enumerate() {
    for (c, v) in row.enumerate() {
      draw.rect(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch), fill: cellblue, stroke: 0.6pt + rgb("#444444"))
      draw.content(P(x0 + (c + 0.5) * cw, y0 + (r + 0.5) * ch), text(size: 11pt, font: ("Arial", "Noto Sans SC"))[#v], anchor: "center")
    }
    draw.content(P(x0 - 14, y0 + (r + 0.5) * ch), text(size: 11pt, font: ("Arial", "Noto Sans SC"))[#(r + 1)], anchor: "east")
  }
  // 列号（位于矩阵上方）
  for c in range(6) {
    draw.content(P(x0 + (c + 0.5) * cw, y0 - 16), text(size: 11pt, font: ("Arial", "Noto Sans SC"))[#(c + 1)], anchor: "center")
  }
  draw.content(P(74, y0 + 2 * ch), text(size: 12pt, font: ("Arial", "Noto Sans SC"), rot(-90deg, reflow: true)[Rows]), anchor: "center")
  // 向下的粗箭头（每列一个）
  let yb = y0 + 4 * ch
  for c in range(6) {
    let cx = x0 + (c + 0.5) * cw
    draw.line(P(cx, yb), P(cx, yb + 120), stroke: 4.0pt + black, mark: (end: "stealth"))
  }
  draw.content(P(120, yb + 78), text(size: 12pt, font: ("Arial", "Noto Sans SC"))[sum], anchor: "center")
  // result 行
  let sums = (9, 3, 6, 2, 3, 3)
  for (c, v) in sums.enumerate() {
    draw.rect(P(x0 + c * cw, yb + 130), P(x0 + (c + 1) * cw, yb + 130 + ch), fill: white, stroke: 0.8pt + black)
    draw.content(P(x0 + (c + 0.5) * cw, yb + 130 + 0.5 * ch), text(size: 11pt, font: ("Arial", "Noto Sans SC"))[#v], anchor: "center")
  }
  draw.content(P(110, yb + 130 + 0.5 * ch), text(size: 12pt, font: ("Arial", "Noto Sans SC"))[result], anchor: "center")
})
