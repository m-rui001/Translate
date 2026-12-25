// =====================================================================
// 图 4.3 —— 间断面（激波）两侧的压力 P、熵 S、速度 U 的阶跃与激波速度 U_sh
// 原图：figures/fig_4.3.png（1037×622 px）
//   方框左端 x₁、右端 x₂；中间粗竖线为 t 时刻激波位置 x_sh(t)
//   左侧（激波后）P_b、S_b、U_b；右侧（激波前）P_a、S_a、U_a
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1037
#let H = 622
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框
  draw.rect(P(18, 14), P(992, 565), stroke: 1.4pt)
  // 激波面：粗竖线
  draw.line(P(500, 14), P(500, 565), stroke: 5pt)

  // 激波速度箭头（从激波面指向右侧）
  draw.line(P(500, 310), P(560, 310), stroke: 1.6pt)
  draw.line(P(560, 310), P(544, 302), stroke: 1.6pt)
  draw.line(P(560, 310), P(544, 318), stroke: 1.6pt)
  draw.content(P(592, 310), text(size: 12pt)[U#sub[sh]], anchor: "center")

  // 左侧三行标注（激波后）
  draw.content(P(232, 130), text(size: 12pt)[P#sub[b]], anchor: "center")
  draw.content(P(228, 270), text(size: 12pt)[S#sub[b]], anchor: "center")
  draw.content(P(232, 430), text(size: 12pt)[U#sub[b]], anchor: "center")
  // 右侧三行标注（激波前）
  draw.content(P(795, 128), text(size: 12pt)[P#sub[a]], anchor: "center")
  draw.content(P(795, 272), text(size: 12pt)[S#sub[a]], anchor: "center")
  draw.content(P(795, 430), text(size: 12pt)[U#sub[a]], anchor: "center")

  // 底端坐标标注
  draw.content(P(25, 586), text(size: 11pt)[x#sub[1]], anchor: "center")
  draw.content(P(500, 586), text(size: 11pt)[$x_"sh"(t)$], anchor: "center")
  draw.content(P(978, 586), text(size: 11pt)[x#sub[2]], anchor: "center")
})
