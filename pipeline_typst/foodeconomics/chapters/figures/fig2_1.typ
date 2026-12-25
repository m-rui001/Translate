// 图 2.1 无差异曲线：消费者认为同等满意的商品组合
// 原图 928×630；坐标系按原图像素量取，白底固定包围盒。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 928
#let H = 630
#let wcm = 14.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let shade = rgb("#d6d6d6")
#let halftone = rgb("#7d7d7d")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(26, 18, [无差异曲线是消费者认为 \ 同样有吸引力的商品组合], size: 11.5pt, weight: "bold", anchor: "north-west")

  // ---- 两个阴影象限 ----
  rect(398, 155, 772, 336, fill: shade)
  rect(145, 337, 398, 568, fill: shade)

  // ---- 坐标轴 ----
  ln((145, 150), (145, 568), col: ink, t: 1.6pt)
  ln((145, 568), (722, 568), col: ink, t: 1.6pt)
  txt(40, 98, [所有其他物品 \ 的数量], size: 10.5pt, anchor: "north-west")
  txt(98, 318, [$Q_a$], size: 10.5pt)
  txt(402, 592, [$Q_x$], size: 10.5pt)
  txt(590, 586, [X 的数量], size: 10.5pt)

  // ---- 虚线指示 O 点在两轴上的投影 ----
  ln((118, 337), (398, 337), col: halftone, t: 0.9pt, dash: (1pt, 1.5pt))
  ln((398, 337), (398, 568), col: halftone, t: 0.9pt, dash: (1pt, 1.5pt))

  // ---- 无差异曲线 ----
  curve(((313, 171), (335, 256), (371, 303), (398, 337), (437, 349), (460, 374), (500, 389), (530, 411), (610, 424)), col: ink, t: 1.4pt)

  // ---- 曲线上的观测点（外圈灰、内芯黑） ----
  for p in ((313, 171), (335, 256), (371, 303), (398, 337), (437, 349), (460, 374), (500, 389), (530, 411), (610, 424)) {
    dot(p.at(0), p.at(1), r: 9, fill: halftone)
    dot(p.at(0), p.at(1), r: 6.2, fill: ink)
  }
  // 初始观测点 “O” 的标注
  txt(378, 351, [O], size: 17pt)
  ln((273, 289), (393, 333), col: ink, t: 1.6pt)
  txt(178, 196, [初始 \ 观测点 “O”], size: 11pt, anchor: "north-west")

  // ---- 点 O 的说明 ----
  txt(410, 168, [此象限的点 \ 两种商品都更多， \ 因此任何优化消费者 \ 都更偏好它们而非 “O”], size: 10.2pt, anchor: "north-west")
  txt(156, 352, [此象限的点 \ 两种商品都更少， \ 因此任何优化消费者 \ 都更偏好 “O”], size: 10.2pt, anchor: "north-west")

  // ---- 灰色箭头与脚注 ----
  arr((577, 357), (482, 360), col: gray, t: 2.2pt, scale: 0.7)
  txt(565, 355, [稍后我们将看到为何 \ 这种凹陷并未实际观测到。], size: 10.5pt, fill: gray, anchor: "north-west")

  // ---- 右下结论 ----
  txt(418, 448, [无差异曲线不能向上倾斜， \ 通常向原点凸出，因为一种商品消费增加、 \ 另一种减少会带来递减收益], size: 10.4pt, anchor: "north-west")
})
