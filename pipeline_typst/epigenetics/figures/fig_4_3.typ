// 图 4.3：雄性黑腹果蝇 X 染色体上 H4K16ac 的富集（免疫染色显微照片 + 中文标注层）
#set page(width: 13cm, height: (13 * 760 / 1450) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1450
#let H = 760
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let blue = rgb("#1f4e78")

#place(top + left, image("fig_4_3.png", width: (997 * u) * 1cm, height: (760 * u) * 1cm))

#context canvas({
  import draw: *
  // 以整页矩形固定画布边界，保证与底图坐标对齐
  draw.rect(P(0, 0), P(W, H), fill: none, stroke: none)
  // 右侧说明栏
  draw.rect(P(1010, 0), P(1450, 760), fill: rgb("#f6f8fb"), stroke: none)
  draw.line(P(1010, 0), P(1010, 760), stroke: 1pt + rgb("#c5ccd6"))

  draw.content(P(1228, 44), text(size: 10.5pt, weight: "bold", fill: blue)[H4K16ac 免疫染色], anchor: "center")
  draw.content(P(1228, 94), text(size: 8.2pt, fill: ink)[雄性黑腹果蝇], anchor: "center")
  draw.content(P(1228, 122), text(size: 8.2pt, fill: ink)[唾液腺多线染色体铺片], anchor: "center")

  // 图例：灰度与信号
  draw.content(P(1028, 180), text(size: 8.2pt, weight: "bold", fill: ink)[信号强度], anchor: "west")
  draw.rect(P(1028, 204), P(1050, 222), fill: rgb("#f2f2f2"), stroke: 0.6pt + rgb("#888888"))
  draw.content(P(1058, 213), text(size: 7.8pt, fill: ink)[亮：H4K16ac 富集], anchor: "west")
  draw.rect(P(1028, 238), P(1050, 256), fill: rgb("#8a8a8a"), stroke: 0.6pt + rgb("#555555"))
  draw.content(P(1058, 247), text(size: 7.8pt, fill: ink)[暗：信号较弱], anchor: "west")

  // X 染色体标注
  draw.content(P(1028, 302), text(size: 9pt, weight: "bold", fill: rgb("#946200"))[X 染色体], anchor: "west")
  draw.content(P(1028, 340), text(size: 7.8pt, fill: ink)[H4K16ac 高度富集], anchor: "west")
  draw.line(P(1022, 368), P(470, 160), stroke: 2.6pt + white)
  draw.line(P(1022, 368), P(470, 160), stroke: 1.4pt + rgb("#e0a000"), mark: (end: "stealth", fill: rgb("#e0a000")))

  // 常染色体说明
  draw.content(P(1028, 432), text(size: 8.4pt, weight: "bold", fill: ink)[常染色体], anchor: "west")
  draw.content(P(1028, 470), text(size: 7.6pt, fill: ink)[信号较弱、分布弥散], anchor: "west")
  draw.line(P(1022, 498), P(700, 392), stroke: 2.2pt + white)
  draw.line(P(1022, 498), P(700, 392), stroke: 1.1pt + rgb("#444444"), mark: (end: "stealth", fill: rgb("#444444")))

  // 底部说明
  draw.content(P(1228, 696), text(size: 7.4pt, fill: rgb("#555555"))[灰度越亮表示 H4K16ac 信号越强], anchor: "center")
  draw.content(P(1228, 724), text(size: 7.4pt, fill: rgb("#555555"))[X 染色体整体呈强阳性], anchor: "center")
})
