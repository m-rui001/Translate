// =====================================================================
// 图 1.2 —— 电动出行预期的未来趋势（CeTZ 手工重绘）
// 原图：figures/fig1.2.png（920×652 px）
// 画面为中心圆“电动出行的 未来”，通过六条直线连向六个圆角矩形，
// 分别表示未来电动出行的六个发展方向。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 920
#let H = 652
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12.5pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 圆角框：原图线宽约 2px、圆角半径约 15px
#let rbox(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), radius: 15 * u, stroke: 1.1pt + black, fill: white)

// 文字标签：居中排布
#let lab(x, y, body, size: 12.5pt) = draw.content(P(x, y), text(size: size, body), anchor: "center")

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 中心圆
  draw.circle(P(456, 340), radius: 115 * u, stroke: 1.1pt + black, fill: white)
  lab(456, 313, [电动出行的])
  lab(456, 351, [未来])

  // 六个方向圆角框
  rbox(315, 3, 598, 112)
  lab(456, 45, [续航里程更长的])
  lab(456, 83, [电动汽车])

  rbox(5, 153, 267, 258)
  lab(136, 190, [无线])
  lab(136, 232, [充电])

  rbox(644, 153, 907, 258)
  lab(776, 190, [超快])
  lab(776, 232, [充电])

  rbox(4, 393, 266, 498)
  lab(135, 437, [车联])
  lab(135, 477, [万物])

  rbox(648, 393, 908, 498)
  lab(778, 445, [智能充电])

  rbox(292, 542, 621, 647)
  lab(456, 576, [电动自动])
  lab(456, 613, [驾驶汽车])

  // 中心圆与各框之间的连接线
  draw.line(P(456, 112), P(456, 225), stroke: 1.1pt + black)
  draw.line(P(456, 455), P(456, 542), stroke: 1.1pt + black)
  draw.line(P(267, 207), P(362, 274), stroke: 1.1pt + black)
  draw.line(P(645, 207), P(550, 274), stroke: 1.1pt + black)
  draw.line(P(266, 445), P(356, 396), stroke: 1.1pt + black)
  draw.line(P(648, 445), P(557, 396), stroke: 1.1pt + black)
})
