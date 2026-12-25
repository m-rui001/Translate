// 图 2.14 价格变化使生产者沿 IRC 移动，资源或技术变化使曲线移动
// 原图 928×713；按像素坐标绘制两条 IRC、切线与说明。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 928
#let H = 713
#let wcm = 15.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(22, 20, [价格变化使生产者沿 IRC 移动， \ 资源或技术变化会使曲线移动], size: fs(27), weight: "bold", anchor: "north-west")

  // ---- 坐标轴 ----
  ln((192, 172), (192, 630), col: ink, t: 2.6pt)
  ln((192, 630), (772, 630), col: ink, t: 2.6pt)
  txt(30, 170, [产出数量 \ （例如水果 kg）], size: fs(24), anchor: "north-west")
  txt(297, 656, [投入数量（例如劳动工时）], size: fs(24))

  // ---- 原始 IRC（黑）与退化后的 IRC（灰） ----
  curve(((192, 630), (280, 629), (322, 622), (350, 600), (366, 560), (378, 500), (395, 440), (422, 380), (458, 335), (500, 300), (535, 285), (600, 265), (655, 260), (700, 263), (775, 265)), col: ink, t: 2.8pt)
  curve(((240, 632), (300, 628), (340, 610), (360, 570), (378, 510), (402, 450), (440, 400), (480, 378), (492, 375), (530, 372), (600, 370), (670, 375), (760, 385)), col: soft, t: 3.0pt)

  // ---- 零利润（高投入价格）的灰色虚线 ----
  ln((150, 660), (430, 352), col: soft, t: 3.0pt, dash: (8pt, 6pt))
  dot(430, 352, r: 10, fill: soft)

  // ---- 切线 ----
  ln((455, 322), (610, 255), col: ink, t: 2.8pt)
  ln((430, 420), (510, 388), col: soft, t: 2.6pt)

  // ---- 观测点与无投入点 ----
  dot(535, 285, r: 12, fill: ink)
  dot(492, 390, r: 12, fill: soft)
  arr((522, 334), (478, 382), col: soft, t: 2.2pt, scale: 0.45)
  // 免费投入时产出最大（灰色虚线水平线与空心圆）
  ln((580, 268), (840, 268), col: soft, t: 2.6pt, dash: (8pt, 6pt))
  circle(695, 268, 11, fill: white, stroke: (paint: soft, thickness: 3pt))

  // ---- 文字 ----
  txt(495, 135, [只有投入免费（Pi=0）时， \ 最优投入才能达到最大产出], size: fs(24), fill: soft, anchor: "north-west")
  txt(35, 510, [若投入价格 \ 足够高，最优 \ 投入量可能为零], size: fs(22), anchor: "north-west")
  txt(460, 456, [气候变化、资源减少或技术生产率下降 \ 会导致收入降低，也可能改变农户 \ 选择的投入水平], size: fs(24), fill: soft, anchor: "north-west")
})
