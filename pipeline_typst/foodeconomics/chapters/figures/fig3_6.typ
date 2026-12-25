// 图 3.6 需求曲线上的移动与整条需求曲线的移动
// 原图 921×591；按像素坐标绘制三条需求线与价格水平虚线。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 921
#let H = 591
#let wcm = 14.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(28, 12, [价格变化引起沿需求曲线移动。 \ 当消费者偏好改变、收入或购买力增减时，整条曲线会左右移动], size: fs(22), anchor: "north-west")

  // ---- 坐标轴 ----
  txt(15, 150, [X 的价格 \ (\$/kg)], size: fs(23), anchor: "north-west")
  ln((145, 175), (145, 520), col: ink, t: 2.8pt)
  ln((145, 520), (510, 520), col: ink, t: 2.8pt)
  txt(108, 262, [2], size: fs(23))
  txt(108, 380, [1], size: fs(23))
  for (x, t) in ((230, "10"), (315, "20"), (395, "30"), (485, "40")) { txt(x, 536, t, size: fs(23)) }
  txt(330, 550, [X 的数量（吨/年）], size: fs(23))

  // ---- 三条需求曲线 ----
  ln((205, 230), (355, 480), col: soft, t: 2.6pt, dash: (9pt, 6pt))
  ln((205, 230), (450, 475), col: ink, t: 3.0pt)
  ln((215, 235), (535, 400), col: soft, t: 3.0pt)
  // 价格水平虚线
  ln((190, 262), (560, 262), col: soft, t: 2.0pt, dash: (2pt, 4pt))
  ln((190, 380), (540, 380), col: soft, t: 2.0pt, dash: (2pt, 4pt))

  // ---- 观测点 ----
  for p in ((215, 262), (320, 380)) { circle(p.at(0), p.at(1), 9, fill: white, stroke: (paint: soft, thickness: 3pt)) }
  dot(240, 262, r: 10, fill: ink)
  dot(395, 380, r: 10, fill: ink)
  dot(275, 262, r: 11, fill: soft)
  dot(520, 380, r: 11, fill: soft)

  // ---- 箭头（沿曲线移动、曲线平移） ----
  arr((335, 262), (285, 262), col: ink, t: 2.8pt, scale: 0.45)
  arr((500, 325), (555, 380), col: ink, t: 2.8pt, scale: 0.45)
  arr((500, 485), (400, 518), col: soft, t: 2.8pt, scale: 0.45)
  arr((470, 500), (530, 405), col: soft, t: 2.8pt, scale: 0.45)

  // ---- 文字 ----
  txt(555, 280, [价格变化引起 \ 沿各曲线 \ 移动], size: fs(23), anchor: "north-west")
  txt(545, 402, [收入更高或 \ 更偏好 X], size: fs(23), anchor: "north-west")
  txt(165, 456, [收入较低或对 X 的偏好较弱], size: fs(23), fill: soft, anchor: "north-west")
})
