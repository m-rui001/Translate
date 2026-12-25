// apply() 按行求和示意：mat 的每一行元素相加得到 result 向量。原图 540×270。
#set page(width: 11cm, height: 5.5cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 11.0 / 540
#let P(x, y) = (x * u, -y * u)
#let rot = rotate
#let cellblue = rgb("#b3e5f5")
#let fs = 10.5pt

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(540, 270), fill: white, stroke: none)
  // 顶部两行 R 代码
  draw.content(P(270, 24), text(size: fs, font: ("Consolas", "DejaVu Sans Mono"))[result\<-apply(mat,1,function(x) sum(x) )], anchor: "center")
  draw.content(P(270, 52), text(size: fs, font: ("Consolas", "DejaVu Sans Mono"))[result\<-apply(mat,1,sum)], anchor: "center")
  // 表头
  draw.content(P(292, 86), text(size: 11pt, font: ("Arial", "Noto Sans SC"))[Columns], anchor: "center")
  draw.content(P(452, 96), text(size: 11pt, font: ("Arial", "Noto Sans SC"))[result], anchor: "center")
  draw.content(P(360, 132), text(size: 11pt, font: ("Arial", "Noto Sans SC"))[sum], anchor: "center")
  // 矩阵数据 4 行 × 6 列
  let data = ((3, 3, 3, 1, 1, 1), (0, 0, 0, 1, 1, 1), (3, 0, 0, 0, 1, 1), (3, 0, 3, 0, 0, 0))
  let x0 = 86
  let y0 = 120
  let cw = 44
  let ch = 32
  for (r, row) in data.enumerate() {
    for (c, v) in row.enumerate() {
      draw.rect(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch), fill: cellblue, stroke: 0.6pt + rgb("#444444"))
      draw.content(P(x0 + (c + 0.5) * cw, y0 + (r + 0.5) * ch), text(size: 11pt, font: ("Arial", "Noto Sans SC"))[#v], anchor: "center")
    }
    // 每行指向结果框的黑色粗箭头
    let ymid = y0 + (r + 0.5) * ch
    draw.line(P(x0 + 6 * cw, ymid), P(424, ymid), stroke: 3.2pt + black, mark: (end: "stealth"))
    draw.content(P(x0 + (6 + 0.5) * cw, y0 - 16), text(size: 11pt, font: ("Arial", "Noto Sans SC"))[#(r + 1)], anchor: "center")
    draw.content(P(x0 - 14, ymid), text(size: 11pt, font: ("Arial", "Noto Sans SC"))[#(r + 1)], anchor: "east")
  }
  // result 框与行和
  let sums = (12, 3, 5, 6)
  for (r, v) in sums.enumerate() {
    draw.rect(P(424, y0 + r * ch), P(456, y0 + (r + 1) * ch), fill: white, stroke: 0.8pt + black)
    draw.content(P(440, y0 + (r + 0.5) * ch), text(size: 11pt, font: ("Arial", "Noto Sans SC"))[#v], anchor: "center")
    draw.content(P(460, y0 + (r + 0.5) * ch), text(size: 11pt, font: ("Arial", "Noto Sans SC"))[#(r + 1)], anchor: "west")
  }
  // 轴标题
  draw.content(P(20, 185), text(size: 12pt, font: ("Arial", "Noto Sans SC"), rot(-90deg, reflow: true)[Rows]), anchor: "center")
})
