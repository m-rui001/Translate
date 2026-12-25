// mcmapply() 多核并行版本概念：按行成组分配给不同 core 并行求和。原图 780×600。
#set page(width: 12cm, height: 9.231cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12.0 / 780
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#7ec8e3")
#let red = rgb("#c93a5a")

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(780, 600), fill: white, stroke: none)
  // 顶部代码
  draw.content(P(100, 36), text(size: 6.1pt, font: ("Consolas", "DejaVu Sans Mono"), raw("result<-mcmapply(function(x,y) sum(x,y),")), anchor: "west")
  draw.content(P(270, 76), text(size: 6.1pt, font: ("Consolas", "DejaVu Sans Mono"), raw("Xs,Ys,mc.cores=3)")), anchor: "west")
  draw.content(P(100, 116), text(size: 6.1pt, font: ("Consolas", "DejaVu Sans Mono"), raw("result<-mcmapply(sum,Xs,Ys,mc.cores=3)")), anchor: "west")
  // 列标题
  draw.content(P(232, 170), text(size: 10.5pt, font: ("Arial", "Noto Sans SC"))[Xs], anchor: "center")
  draw.content(P(320, 170), text(size: 10.5pt, font: ("Arial", "Noto Sans SC"))[Ys], anchor: "center")
  draw.content(P(560, 170), text(size: 10.5pt, font: ("Arial", "Noto Sans SC"))[result], anchor: "center")
  // 数据
  let Xs = (0, 1, 2, 3, 4, 5)
  let Ys = (2, 2, 2, 3, 3, 3)
  let Rs = (2, 3, 4, 6, 7, 8)
  let y0 = 190
  let ch = 52
  for r in range(6) {
    let yy = y0 + r * ch
    // Xs 列
    draw.rect(P(210, yy), P(252, yy + ch), fill: blue, stroke: 1.2pt + black)
    draw.content(P(231, yy + ch / 2), text(size: 7.0pt, font: ("Arial", "Noto Sans SC"))[#(Xs.at(r))], anchor: "center")
    // Ys 列
    draw.rect(P(300, yy), P(342, yy + ch), fill: red, stroke: 1.2pt + black)
    draw.content(P(321, yy + ch / 2), text(size: 7.0pt, font: ("Arial", "Noto Sans SC"))[#(Ys.at(r))], anchor: "center")
    // 行号
    draw.content(P(190, yy + ch / 2), text(size: 5.2pt)[#(r + 1)], anchor: "east")
    // result 单元格
    draw.rect(P(534, yy), P(580, yy + ch), fill: white, stroke: 1.2pt + black)
    draw.content(P(557, yy + ch / 2), text(size: 7.0pt, font: ("Arial", "Noto Sans SC"))[#(Rs.at(r))], anchor: "center")
  }
  // 三个核心分组括号与 sum 箭头
  let cores = ((0, 2, "核心 1", 268), (2, 2, "核心 2", 372), (4, 2, "核心 3", 476))
  for (r0, cnt, nm, cy) in cores {
    let ya = y0 + r0 * ch
    let yb = ya + cnt * ch
    // 竖直括号（右侧）
    draw.line(P(350, ya + 4), P(360, ya + 4), P(360, yb - 4), P(350, yb - 4), stroke: 2.2pt + black)
    // sum 文本与箭头
    draw.line(P(366, cy), P(392, cy), stroke: 2.2pt + black, mark: (end: "stealth"))
    draw.content(P(406, cy - 10), text(size: 9.6pt, font: ("Arial", "Noto Sans SC"))[sum], anchor: "center")
    draw.content(P(406, cy - 36), text(size: 5.2pt, font: ("Arial", "Noto Sans SC"))[#nm], anchor: "center")
    draw.line(P(392, cy), P(440, cy), stroke: 2.2pt + black, mark: (end: "stealth"))
    // 左侧结果括号
    draw.line(P(446, ya + 4), P(436, ya + 4), P(436, yb - 4), P(446, yb - 4), stroke: 2.2pt + black)
  }
})
