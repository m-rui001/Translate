// 图 3.4 从无差异曲线到需求曲线：替代效应与收入效应
// 原图 1168×761；按像素坐标绘制左右两幅图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1168
#let H = 761
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部说明 ----
  txt(30, 20, [When the indifference curve has all other goods on the Y axis, its slope is the \ quantity of all other goods given up for one more unit of X. A consumer’s ability \ and willingness to pay for X involves both substitution and income effects.], size: fs(24), anchor: "north-west")

  // =============== 左图：无差异曲线与预算线 ===============
  txt(15, 145, [所有其他物品 \ 的数量], size: fs(23), anchor: "north-west")
  ln((128, 100), (128, 660), col: ink, t: 2.8pt)
  ln((128, 660), (532, 660), col: ink, t: 2.8pt)
  txt(375, 695, [X 的数量（kg）], size: fs(24))
  // 预算线（黑：较低价格；灰虚线：较高价格）
  ln((128, 100), (510, 560), col: ink, t: 3.0pt)
  ln((128, 100), (305, 515), col: soft, t: 3.0pt, dash: (9pt, 6pt))
  ln((305, 515), (390, 575), col: soft, t: 3.0pt, dash: (9pt, 6pt))
  // 黑色无差异曲线
  curve(((320, 255), (330, 300), (355, 330), (390, 365), (420, 410), (445, 440), (475, 455), (535, 480)), col: ink, t: 3.0pt)
  // 灰色虚线无差异曲线
  curve(((265, 330), (262, 420), (280, 470), (305, 515), (330, 545), (375, 555), (395, 555)), col: soft, t: 2.8pt, dash: (9pt, 6pt))
  curve(((305, 515), (320, 550), (350, 575)), col: soft, t: 2.8pt, dash: (9pt, 6pt))
  // 观测点与补贴收入线
  dot(420, 410, r: 12, fill: ink)
  circle(305, 515, 11, fill: white, stroke: (paint: soft, thickness: 3pt))
  arr((315, 505), (410, 418), col: soft, t: 3.0pt, scale: 0.5)
  txt(160, 552, [价格上升， \ 消费下降 \ （偏好较低）], size: fs(23), fill: soft, anchor: "north-west")
  txt(445, 505, [斜率 = −1], size: fs(23), anchor: "north-west")
  txt(335, 560, [斜率 = −2], size: fs(22), fill: soft, anchor: "north-west")

  // =============== 右图：需求曲线 ===============
  txt(490, 168, [以其他物品计的 \ X 价格 \ （比索/kg）], size: fs(23), anchor: "north-west")
  ln((642, 270), (642, 660), col: ink, t: 2.8pt)
  ln((642, 660), (1040, 660), col: ink, t: 2.8pt)
  txt(935, 695, [X 的数量（kg）], size: fs(24))
  // 需求曲线（黑）
  ln((690, 380), (900, 590), col: ink, t: 3.0pt)
  // 价格水平虚线
  ln((642, 465), (770, 465), col: soft, t: 2.0pt, dash: (2pt, 4pt))
  ln((642, 530), (840, 530), col: soft, t: 2.0pt, dash: (2pt, 4pt))
  ln((770, 465), (770, 660), col: soft, t: 1.8pt, dash: (2pt, 4pt))
  ln((840, 530), (840, 660), col: soft, t: 1.8pt, dash: (2pt, 4pt))
  // 点标记
  circle(770, 465, 8, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  ln((763, 458), (777, 472), col: ink, t: 2.2pt)
  ln((777, 458), (763, 472), col: ink, t: 2.2pt)
  dot(840, 530, r: 12, fill: rgb("#6e6e6e"), stroke: (paint: ink, thickness: 2.4pt))
  txt(565, 450, [Px’=2], size: fs(22))
  txt(565, 518, [Px=1], size: fs(22))
  txt(895, 580, [需求=WTP], size: fs(24), anchor: "north-west")
  txt(665, 222, [需求曲线描绘各价格下的消费量， \ 也即消费者在每个消费量上 \ 对额外一单位的支付能力和意愿], size: fs(23), fill: soft, anchor: "north-west")
  txt(735, 375, [价格上升， \ 消费下降 \ （偏好较低）], size: fs(23), fill: soft, anchor: "north-west")
})
