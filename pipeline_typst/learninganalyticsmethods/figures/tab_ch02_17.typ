// tab_ch02_17：原书表格 tables/ch02_17.png 的 CeTZ 矢量重排
// 原图 379×681 px，按 0.3 pt/px 等比缩放为 113.7×204.3 pt；列宽与行高由原图网格线量取。
#set page(width: 113.7pt, height: 204.3pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.74pt, fill: rgb("#101010"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#context canvas({
  // 白色满幅底板固定包围盒
  draw.rect((0pt, 0pt), (113.70pt, -204.30pt), fill: white, stroke: none)
  // 表格网格线（竖线 3 条、横线 9 条）
  draw.line((44.40pt, 2.40pt), (44.40pt, -82.50pt), stroke: 0.35pt + rgb("#9a9a9a"))
  draw.line((71.70pt, 2.40pt), (71.70pt, -82.50pt), stroke: 0.35pt + rgb("#9a9a9a"))
  draw.line((97.20pt, 2.40pt), (97.20pt, -82.50pt), stroke: 0.35pt + rgb("#9a9a9a"))
  draw.line((0pt, -2.40pt), (113.70pt, -2.40pt), stroke: 0.35pt + rgb("#9a9a9a"))
  draw.line((0pt, -12.60pt), (113.70pt, -12.60pt), stroke: 0.35pt + rgb("#9a9a9a"))
  draw.line((0pt, -22.80pt), (113.70pt, -22.80pt), stroke: 0.35pt + rgb("#9a9a9a"))
  draw.line((0pt, -32.70pt), (113.70pt, -32.70pt), stroke: 0.35pt + rgb("#9a9a9a"))
  draw.line((0pt, -42.60pt), (113.70pt, -42.60pt), stroke: 0.35pt + rgb("#9a9a9a"))
  draw.line((0pt, -52.50pt), (113.70pt, -52.50pt), stroke: 0.35pt + rgb("#9a9a9a"))
  draw.line((0pt, -62.70pt), (113.70pt, -62.70pt), stroke: 0.35pt + rgb("#9a9a9a"))
  draw.line((0pt, -72.60pt), (113.70pt, -72.60pt), stroke: 0.35pt + rgb("#9a9a9a"))
  draw.line((0pt, -82.50pt), (113.70pt, -82.50pt), stroke: 0.35pt + rgb("#9a9a9a"))
  draw.content((45.00pt, -7.50pt), anchor: "west", text(size: 5.74pt, [#("Source")]))
  draw.content((72.30pt, -7.50pt), anchor: "west", text(size: 5.74pt, [#("Target")]))
  draw.content((97.80pt, -7.50pt), anchor: "west", text(size: 5.74pt, [#("W")]))
  draw.content((0.60pt, -17.70pt), anchor: "west", text(size: 5.74pt, [#("1")]))
  draw.content((45.00pt, -17.70pt), anchor: "west", text(size: 5.74pt, [#("17")]))
  draw.content((72.30pt, -17.70pt), anchor: "west", text(size: 5.74pt, [#("6")]))
  draw.content((97.80pt, -17.70pt), anchor: "west", text(size: 5.74pt, [#("1")]))
  draw.content((0.60pt, -27.75pt), anchor: "west", text(size: 5.74pt, [#("2")]))
  draw.content((45.00pt, -27.75pt), anchor: "west", text(size: 5.74pt, [#("17")]))
  draw.content((72.30pt, -27.75pt), anchor: "west", text(size: 5.74pt, [#("5")]))
  draw.content((97.80pt, -27.75pt), anchor: "west", text(size: 5.74pt, [#("1")]))
  draw.content((0.60pt, -37.65pt), anchor: "west", text(size: 5.74pt, [#("3")]))
  draw.content((45.00pt, -37.65pt), anchor: "west", text(size: 5.74pt, [#("17")]))
  draw.content((72.30pt, -37.65pt), anchor: "west", text(size: 5.74pt, [#("11")]))
  draw.content((97.80pt, -37.65pt), anchor: "west", text(size: 5.74pt, [#("1")]))
  draw.content((0.60pt, -47.55pt), anchor: "west", text(size: 5.74pt, [#("4")]))
  draw.content((45.00pt, -47.55pt), anchor: "west", text(size: 5.74pt, [#("17")]))
  draw.content((72.30pt, -47.55pt), anchor: "west", text(size: 5.74pt, [#("17")]))
  draw.content((97.80pt, -47.55pt), anchor: "west", text(size: 5.74pt, [#("1")]))
  draw.content((0.60pt, -57.60pt), anchor: "west", text(size: 5.74pt, [#("5")]))
  draw.content((45.00pt, -57.60pt), anchor: "west", text(size: 5.74pt, [#("17")]))
  draw.content((72.30pt, -57.60pt), anchor: "west", text(size: 5.74pt, [#("6")]))
  draw.content((97.80pt, -57.60pt), anchor: "west", text(size: 5.74pt, [#("1")]))
  draw.content((0.60pt, -67.65pt), anchor: "west", text(size: 5.74pt, [#("6..221")]))
  draw.content((0.60pt, -77.55pt), anchor: "west", text(size: 5.74pt, [#("222")]))
  draw.content((45.00pt, -77.55pt), anchor: "west", text(size: 5.74pt, [#("21")]))
  draw.content((72.30pt, -77.55pt), anchor: "west", text(size: 5.74pt, [#("8")]))
  draw.content((97.80pt, -77.55pt), anchor: "west", text(size: 5.74pt, [#("1")]))
  // 像素坐标换算（与表格同一比例 0.30 pt/px）
  let u = 0.30pt
  let P(x, y) = (x * 0.30pt, -y * 0.30pt)
  // 下半：高中学习者互动网络（节点编号与坐标按原图量取；连边为近似重建）
  let hnodes = (
    (1, 314.5, 490.3),
    (2, 95.2, 572.4),
    (3, 223.5, 385.0),
    (4, 149.1, 565.4),
    (5, 223.7, 456.3),
    (6, 75.5, 451.7),
    (7, 171.4, 646.8),
    (8, 236.0, 612.8),
    (9, 105.6, 659.7),
    (10, 355.5, 433.3),
    (11, 192.8, 431.6),
    (12, 214.8, 517.5),
    (13, 232.9, 487.0),
    (14, 300.7, 595.7),
    (15, 80.0, 379.6),
    (16, 30.1, 521.5),
    (17, 170.9, 366.2),
    (18, 261.8, 324.4),
    (19, 109.8, 489.4),
    (20, 20.2, 359.7),
    (21, 148.2, 441.7),
  )
  let hedges = ((1,10,2.4), (1,14,1.2), (1,13,1.8), (1,8,1.0), (10,14,1.0), (10,8,1.2), (10,13,1.0), (14,8,1.4), (14,7,1.0), (14,12,0.9), (13,12,1.1), (13,5,1.0), (13,11,0.9), (13,21,0.8), (12,5,1.0), (12,8,1.1), (12,4,0.8), (8,7,1.0), (8,9,0.8), (7,9,1.0), (7,4,0.9), (4,2,0.9), (4,19,0.8), (4,21,0.7), (5,6,0.9), (5,19,0.9), (5,21,0.9), (6,15,1.0), (6,19,0.8), (6,20,0.7), (15,17,1.2), (15,20,1.0), (15,3,0.9), (17,3,1.0), (17,18,1.2), (17,21,0.8), (3,18,1.0), (3,11,0.8), (11,21,0.8), (11,10,0.9), (18,10,0.8), (19,16,0.9), (19,2,0.8), (16,2,0.9), (21,5,0.8), (9,4,0.8))
  for (a, b, w) in hedges {
    let na = hnodes.at(a - 1); let nb = hnodes.at(b - 1)
    draw.line(P(na.at(1), na.at(2)), P(nb.at(1), nb.at(2)), stroke: w * 0.55pt + rgb("#9a9a9a"))
  }
  for (k, nx, ny) in hnodes {
    draw.circle(P(nx, ny), radius: 11.5 * u, fill: rgb("#6cd3c6"), stroke: 0.8pt + rgb("#1e4a4a"))
    draw.content(P(nx, ny), anchor: "center", text(size: 7.2pt, str(k)))
  }
})
