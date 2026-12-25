// 图 2.8 生产可能性边界（PPF）：生产者用其资源与技术能生产的最大产出组合
// 原图 924×699；按像素坐标绘制 PPF、象限阴影与标注。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 924
#let H = 699
#let wcm = 15.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let shade = rgb("#d4d4d4")
#let bluegray2 = rgb("#4b5d6b")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(20, 20, [生产可能性边界是生产者在给定资源和技术下 \ 能生产的最大产出量], size: fs(25), weight: "bold", anchor: "north-west")

  // ---- 坐标轴 ----
  ln((165, 155), (165, 625), col: ink, t: 2.6pt)
  ln((165, 625), (820, 625), col: ink, t: 2.6pt)
  txt(60, 104, [所有其他物品 \ 的数量], size: fs(24), anchor: "north-west")
  txt(660, 655, [X 的数量], size: fs(22))
  txt(102, 355, [$Q_a$], size: fs(22))
  txt(450, 648, [$Q_x$], size: fs(22))

  // ---- 象限阴影 ----
  rect(165, 380, 442, 625, fill: shade)
  rect(442, 205, 855, 372, fill: shade)
  // 象限分界点线
  ln((165, 380), (442, 380), col: gray, t: 1.2pt, dash: (2pt, 3pt))
  ln((442, 380), (442, 625), col: gray, t: 1.2pt, dash: (2pt, 3pt))

  // ---- PPF 曲线：外侧弓形 ----
  curve(((165, 230), (215, 238), (290, 282), (360, 315), (398, 330), (442, 370), (495, 428), (530, 510), (548, 622)), col: ink, t: 2.8pt)
  // 内部凹陷的虚线 PPF（不常被观测到）
  curve(((215, 238), (280, 300), (340, 328), (390, 335), (398, 330)), col: ink, t: 2.4pt, dash: (4pt, 4pt))
  curve(((398, 330), (360, 340), (340, 360), (370, 395)), col: ink, t: 2.4pt, dash: (4pt, 4pt))

  // ---- 观测点 ----
  for p in ((165, 230), (215, 238), (398, 330), (495, 428), (530, 510), (548, 622)) {
    dot(p.at(0), p.at(1), r: 8, fill: rgb("#6e6e6e"))
  }
  dot(442, 370, r: 12, fill: bluegray2)
  circle(425, 395, 12, fill: white, stroke: (paint: ink, thickness: 3pt))

  // ---- 初始观测点标注 ----
  txt(330, 125, [初始 \ 观测点 “O”], size: fs(22), anchor: "north-west")
  ln((385, 195), (440, 362), col: ink, t: 2.6pt)
  txt(414, 379, [O], size: fs(28))

  // ---- 两个象限的说明 ----
  txt(455, 216, [此象限的点 \ 两种商品都更多， \ 若能实现，任何优化者 \ 都会这样做], size: fs(22), anchor: "north-west")
  txt(175, 390, [此象限的点 \ 两种商品都更少， \ 因此任何优化者 \ 都不会这样做], size: fs(22), anchor: "north-west")

  // ---- 右侧灰色说明 ----
  txt(580, 402, [稍后我们将看到为何 \ 只在 PPF 外凸处 \ 观测到生产。], size: fs(21), fill: soft, anchor: "north-west")
  txt(575, 478, [PPF 内凹处的生产可行， \ 但不会被选择。], size: fs(20), fill: soft, anchor: "north-west")
  ln((535, 500), (525, 488), col: soft, t: 1.6pt)
})
