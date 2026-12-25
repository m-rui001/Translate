// =====================================================================
// 图 9.7 —— 湿法冶金回收工艺流程（CeTZ 手工重绘）
// 原图：figures/fig9.7.png（1382×787 px）
// 左：煅烧/干燥 + 通用湿法冶金工艺；右：TES 采用的惰性气氛破碎湿法工艺。
// 蓝色圆角框为主要工序，浅蓝为废水处理，绿色为产品/副产物流。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 787
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 颜色取自原图
#let c-blue = rgb("#5795c8")
#let c-lblue = rgb("#bfd8ec")
#let c-green = rgb("#2eb536")
#let c-grey = rgb("#767171")

// 圆角流程框 + 居中文字
#let box(x0, y0, x1, y1, fill, body, size: 5.5pt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 16 * u, fill: fill, stroke: 0.8pt + rgb("#3d6f9e"))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, weight: "bold", body), anchor: "center")
}

// 箭头与折线
#let arr(x0, y0, x1, y1, color: black) = draw.line(P(x0, y0), P(x1, y1), stroke: 1pt + color, mark: (end: (symbol: ">", fill: color, scale: 0.85)))
#let poly(..pts, color: black) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1pt + color)
// 标签
#let tag(x, y, body, color: black, anchor: "west", size: 5.5pt) = draw.content(P(x, y), text(size: size, fill: color, body), anchor: anchor)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左侧流程（煅烧 + 通用湿法冶金） ============
  tag(4, 34, [废旧 \ 电池], anchor: "north-west", size: 5.4pt)
  arr(78, 40, 138, 40)
  box(138, 13, 270, 70, c-blue, [焙烧])
  box(394, 75, 526, 127, c-blue, [气体处理])
  box(134, 132, 283, 230, c-blue, [破碎与 \ 物理 \ 分离])
  box(138, 285, 262, 340, c-blue, [浸出])
  box(130, 398, 270, 450, c-blue, [纯化])
  box(132, 508, 267, 588, c-blue, [溶剂 \ 萃取])
  box(132, 650, 268, 728, c-blue, [沉淀、\ 结晶])
  box(395, 440, 520, 505, c-lblue, [废水 \ 处理])

  // 左侧连接
  poly((270, 40), (462, 40), (462, 75))
  arr(462, 40, 462, 73)
  arr(526, 100, 585, 100)
  tag(605, 100, [烟气], color: c-grey, size: 5.4pt)
  arr(204, 70, 204, 132)
  arr(204, 230, 204, 285)
  tag(240, 255, [黑粉], color: c-grey, size: 5.4pt)
  arr(283, 178, 330, 178, color: c-green)
  tag(355, 174, [钢、铝、铜、塑料、负极], color: c-green, size: 5.4pt)
  arr(200, 340, 200, 398)
  arr(200, 450, 200, 508)
  arr(200, 588, 200, 650)
  arr(200, 728, 200, 752, color: c-green)
  tag(200, 770, [钴、镍、锰、锂化合物], color: c-green, anchor: "center", size: 5.4pt)
  // 废水循环
  poly((268, 680), (465, 680), (465, 505))
  arr(465, 560, 465, 507)
  poly((465, 440), (465, 312))
  arr(465, 312, 264, 312)

  // ============ 右侧流程（TES 惰性气氛破碎湿法冶金） ============
  tag(720, 34, [废旧 \ 电池], anchor: "north-west", size: 5.4pt)
  arr(792, 40, 855, 40)
  box(855, 8, 995, 74, c-blue, [破碎 \ （惰性）])
  box(1110, 62, 1240, 115, c-blue, [气体处理])
  box(858, 132, 1000, 172, c-blue, [真空干燥])
  box(864, 224, 990, 286, c-blue, [物理 \ 分离])
  box(864, 340, 990, 392, c-blue, [浸出])
  box(864, 440, 990, 488, c-blue, [纯化])
  box(864, 532, 990, 614, c-blue, [溶剂 \ 萃取])
  box(864, 660, 990, 735, c-blue, [沉淀、\ 结晶])
  box(1120, 490, 1235, 555, c-lblue, [废水 \ 处理])

  // 右侧连接
  poly((995, 40), (1175, 40), (1175, 62))
  arr(1175, 40, 1175, 60)
  arr(1240, 88, 1300, 88)
  tag(1320, 84, [洁净空气], color: c-grey, size: 5.4pt)
  arr(925, 74, 925, 132)
  poly((1000, 152), (1100, 152), (1100, 90), (1110, 90))
  arr(1090, 90, 1108, 90)
  tag(1050, 164, [有机溶剂], color: c-grey, size: 5.4pt)
  arr(929, 172, 929, 224)
  arr(990, 255, 1040, 255, color: c-green)
  tag(1065, 250, [钢、铝、铜、塑料、负极], color: c-green, size: 5.4pt)
  arr(927, 286, 927, 340)
  tag(948, 414, [黑粉], color: c-grey, size: 5.4pt)
  arr(927, 392, 927, 440)
  arr(927, 488, 927, 532)
  arr(927, 614, 927, 660)
  arr(927, 735, 927, 752, color: c-green)
  tag(927, 770, [钴、镍、锰、锂化合物], color: c-green, anchor: "center", size: 5.4pt)
  // 废水循环
  poly((990, 695), (1180, 695), (1180, 555))
  arr(1180, 610, 1180, 557)
  poly((1178, 490), (1178, 366))
  arr(1178, 366, 992, 366)
})
