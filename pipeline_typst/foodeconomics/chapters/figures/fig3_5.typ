// 图 3.5 社区需求曲线是个体需求量的加总
// 原图 1161×682；按像素坐标绘制四条个体需求线与社区需求曲线。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1161
#let H = 682
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(20, 12, [社区需求曲线是每个个体在各价格下消费量之和， \ 描绘出他们对每增加一单位的支付能力和意愿], size: fs(27), weight: "bold", anchor: "north-west")

  // ---- 坐标轴 ----
  txt(35, 202, [X 的价格 \ (\$/kg)], size: fs(24), anchor: "north-west")
  ln((178, 230), (178, 575), col: ink, t: 2.8pt)
  ln((178, 575), (580, 575), col: ink, t: 2.8pt)
  txt(145, 300, [2], size: fs(24))
  txt(145, 438, [1], size: fs(24))
  for (x, t) in ((280, "10"), (380, "20"), (480, "30"), (575, "40")) { txt(x, 592, t, size: fs(24)) }
  txt(460, 612, [X 的数量（吨/年）], size: fs(24))

  // ---- 四个几乎相同的个体需求曲线 ----
  for k in range(4) {
    ln((210 + k * 4, 300), (268 + k * 4, 550), col: soft, t: 2.0pt)
  }
  // 灰色弧形箭头：把个体量加总为社区需求
  curve(((278, 548), (302, 540), (330, 542), (350, 552)), col: soft, t: 2.8pt)
  curve(((350, 552), (372, 542), (400, 542), (420, 552)), col: soft, t: 2.8pt)
  curve(((420, 552), (442, 542), (470, 542), (490, 552)), col: soft, t: 2.8pt)
  arr((486, 550), (510, 546), col: soft, t: 2.8pt, scale: 0.4)

  // ---- 社区需求曲线 ----
  ln((245, 290), (575, 558), col: ink, t: 3.6pt)

  // ---- 文字 ----
  txt(240, 118, [需求曲线可呈任意形状， \ 为简便绘成直线], size: fs(25), fill: soft, anchor: "north-west")
  txt(188, 214, [四个几乎相同的 \ 消费者], size: fs(24), fill: soft, anchor: "north-west")
  txt(370, 254, [整个社区的需求曲线比任何个人需求更平缓， \ 因为包含所有社区成员的额外消费], size: fs(25), anchor: "north-west")
  txt(498, 418, [社区需求曲线是 \ 每增加一单位消费的 \ 支付能力和意愿（D=WTP）], size: fs(25), anchor: "north-west")
})
