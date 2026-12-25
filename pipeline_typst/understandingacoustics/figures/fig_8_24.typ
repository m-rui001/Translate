// =====================================================================
// 图 8.24 —— 计算监视窗口（Run Monitor），显示迭代次数、误差与 Result: SUCCESS
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_24.png（543×302 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 543
#let Hp = 302
#let Wc = 10
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 窗口外框与绿色主体
  draw.rect(P(2, 2), P(541, 300), stroke: 1.2pt + rgb("#2a5b9b"), fill: rgb("#7fd47b"))
  // 蓝色标题栏
  draw.rect(P(2, 2), P(541, 30), fill: rgb("#5b82c4"), stroke: none)
  draw.content(P(16, 16), text(size: 11pt, fill: white)[运行监视器], anchor: "west")
  // 关闭按钮 X
  draw.rect(P(496, 4), P(538, 28), stroke: 1pt + white, fill: rgb("#d96a5a"))
  draw.line(P(507, 9), P(528, 23), stroke: 2.4pt + white)
  draw.line(P(528, 9), P(507, 23), stroke: 2.4pt + white)

  // 内部白色文本区
  draw.rect(P(12, 40), P(530, 262), stroke: 1pt + luma(90), fill: white)
  let mono(body) = text(font: ("Courier New", "Consolas"), size: 9pt, body)
  draw.content(P(44, 62), mono[点：   尝试：   误差：], anchor: "west")
  draw.content(P(16, 112), mono("增量 #1  ,   18            0.0000"), anchor: "west")
  draw.content(P(16, 142), mono("已用时间（秒）：   1E-02"), anchor: "west")

  // 右侧滚动条按钮
  draw.rect(P(500, 42), P(528, 74), stroke: 0.8pt + luma(90), fill: luma(225))
  draw.line(P(504, 62), P(514, 52), P(524, 62), stroke: 1.6pt + luma(80))
  draw.rect(P(500, 78), P(528, 226), stroke: 0.8pt + luma(90), fill: luma(235))
  for i in range(0, 5) {
    draw.line(P(508, 92 + i * 6), P(520, 92 + i * 6), stroke: 0.8pt + luma(120))
  }
  draw.rect(P(500, 230), P(528, 260), stroke: 0.8pt + luma(90), fill: luma(225))
  draw.line(P(504, 240), P(514, 250), P(524, 240), stroke: 1.6pt + luma(80))

  // 底部结果
  draw.content(P(12, 282), mono("结果：成功"), anchor: "west")
})
