// =====================================================================
// 图 12.4 —— 另一组（第 1–38 号分箱中筛选出的 10 个）变异函数样本点
// 原图：figures/fig_12_4.png（1268×858 px）
//
// 坐标系沿用原图像素（左上原点、y 向下）。R 默认风格：四边框 + 朝外刻度；
// 蓝色空心圆为各距离分箱的半方差估计，右侧黑色数字为分箱编号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 18 / 1268
#set page(width: 18cm, height: 858 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let vtext(s) = rotate(-90deg, reflow: true, text(size: 10pt, s))

// 蓝色空心圆（半方差估计点，像素坐标）及对应分箱编号
#let pts = (
  (963.9, 51.2), (1068.8, 174.1), (627.0, 210.9), (513.0, 264.0), (1185.2, 293.1), (734.8, 322.6),
  (853.1, 342.9), (427.2, 477.0), (181.9, 695.2), (307.5, 700.6),
)
#let labs = ("30", "29", "17", "14", "38", "21", "24", "11", "2", "1")

#context canvas({
  import draw: *
  rect(P(0, 0), P(1268, 858), fill: white, stroke: none)

  // 绘图区边框与刻度（左 134.5，右 1244，上 23.5，下 739.5）
  draw.rect(P(134.5, 23.5), P(1244, 739.5), fill: none, stroke: 1.1pt + black)
  // x 轴刻度：20000..100000
  let xt = ((354.5, "20000"), (574.0, "40000"), (793.5, "60000"), (1013.5, "80000"), (1232.5, "100000"))
  for (x, s) in xt {
    draw.line(P(x, 739.5), P(x, 754), stroke: 1.1pt + black)
    draw.line(P(x, 23.5), P(x, 9), stroke: 1.1pt + black)
    draw.content(P(x, 780), text(size: 9.5pt, s))
  }
  // y 轴刻度：5,10,15（水平文字）
  let yt = ((533.5, "5"), (328.5, "10"), (122.5, "15"))
  for (y, s) in yt {
    draw.line(P(134.5, y), P(120, y), stroke: 1.1pt + black)
    draw.line(P(1244, y), P(1258, y), stroke: 1.1pt + black)
    draw.content(P(105, y), anchor: "east", text(size: 9.5pt, s))
  }
  // 轴标题（旋转/水平）
  draw.content(P(29, 382), vtext("γ(h)"))
  draw.content(P(689, 835), text(size: 11pt, "距离 h [m]"))

  // 数据点：蓝色空心圆 + 黑色编号
  for (i, p) in pts.enumerate() {
    draw.circle(P(p.at(0), p.at(1)), radius: 5.4 * u, fill: none, stroke: 1.3pt + rgb("#0000ff"))
    draw.content(P(p.at(0) + 17, p.at(1)), anchor: "west", text(size: 9.5pt, labs.at(i)))
  }
})