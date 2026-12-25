// 图 2.17 成本线：两种投入的组合价值
// 原图 924×595；按像素坐标绘制等成本线、曲线与标注。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 924
#let H = 595
#let wcm = 15.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let bluegray = rgb("#4b5d6b")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(25, 16, [成本线表示其他条件不变时 \ 两种投入的组合价值], size: fs(24), weight: "bold", anchor: "north-west")

  // ---- 坐标轴 ----
  ln((198, 170), (198, 520), col: ink, t: 2.6pt)
  ln((198, 520), (635, 520), col: ink, t: 2.6pt)
  txt(42, 172, [另一种投入的数量，$Q_y$ \ （例如机械或畜力， \ 以马力·小时/年计）], size: fs(21), anchor: "north-west")
  txt(280, 542, [投入的数量，$Q_x$ \ （例如体力劳动，以人·小时/年计）], size: fs(21), anchor: "north-west")

  // ---- 等成本线（黑：观测点；灰：较高劳动价格；灰虚线：极低劳动价格） ----
  ln((305, 240), (420, 445), col: ink, t: 2.8pt)
  ln((328, 202), (490, 470), col: soft, t: 3.0pt)
  ln((270, 395), (660, 522), col: soft, t: 2.6pt, dash: (8pt, 6pt))

  // ---- 曲线（黑） ----
  curve(((330, 205), (336, 260), (355, 310), (370, 347), (390, 382), (415, 398), (441, 405), (480, 420), (530, 428)), col: ink, t: 2.8pt)

  // ---- 观测点 ----
  circle(198, 520, 10, fill: white, stroke: (paint: ink, thickness: 2.8pt))
  circle(330, 205, 11, fill: white, stroke: (paint: soft, thickness: 3pt))
  dot(370, 347, r: 12, fill: ink)
  dot(441, 405, r: 11, fill: soft)

  // ---- 文字 ----
  txt(223, 108, [与所有分析图一样，每条曲线都穿过 \ 观测点，并保持其他条件不变], size: fs(20), fill: soft, anchor: "north-west")
  txt(310, 246, [每条成本线的斜率是 \ 一种投入可换取另一种投入的数量], size: fs(20), anchor: "north-west")
  txt(355, 288, [以数量计，该斜率为 $Delta Q_x / Delta Q_y$ \ 以价格计，该斜率为 $P_x / P_y$], size: fs(20), fill: bluegray, anchor: "north-west")
  txt(232, 352, [观测点是在给定产出下 \ 成本最低的水平], size: fs(20), anchor: "north-west")
  txt(530, 365, [生产者不会选择曲线外凸处的投入 \ 水平。本例中，若劳动相对价格足够低， \ 役畜或机械的使用将为零], size: fs(20), fill: soft, anchor: "north-west")
  arr((610, 452), (640, 502), col: ink, t: 2.2pt, scale: 0.45)
})
