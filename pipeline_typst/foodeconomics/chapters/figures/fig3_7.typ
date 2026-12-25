// 图 3.7 马萨诸塞州的三种食品市场：本地服务、出口品、进口品
// 原图比例按 1053×636 量取；三幅小图并排。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1053
#let H = 636
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题与说明 ----
  txt(22, 14, [价格和数量由买卖双方的市场互动产生， \ 因此观测结果取决于市场结构。], size: fs(19), anchor: "north-west")
  txt(88, 58, [在完全竞争市场中，买卖双方进入并沿 \ 供求曲线移动，直到增量 WTP 和 MC 等于市场价格], size: fs(17), fill: soft, anchor: "north-west")
  txt(125, 138, [马萨诸塞州的三种食品市场], size: fs(18), weight: "bold", anchor: "north-west")

  // ============ 图 1：餐饮服务（本地） ============
  txt(100, 152, [餐饮服务 \ （消费 = 生产）], size: fs(16), fill: soft, anchor: "north-west")
  txt(28, 200, [价格 \ (\$/片)], size: fs(16), anchor: "north-west")
  ln((90, 220), (90, 395), col: ink, t: 2.6pt)
  ln((90, 395), (310, 395), col: ink, t: 2.6pt)
  ln((170, 205), (310, 315), col: ink, t: 2.8pt)
  ln((125, 315), (272, 205), col: soft, t: 2.8pt)
  txt(170, 178, [D=WTP], size: fs(16), anchor: "north-west")
  txt(262, 174, [S=MC], size: fs(16), fill: soft, anchor: "north-west")
  ln((235, 262), (320, 262), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((78, 262), (240, 262), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((238, 262), (238, 395), col: soft, t: 2.2pt, dash: (2pt, 4pt))
  circle(238, 262, 12, fill: none, stroke: (paint: ink, thickness: 2pt), )
  txt(66, 254, [P], size: fs(17))
  txt(242, 408, [Q], size: fs(17))
  txt(262, 400, [热披萨 \ （片/年）], size: fs(17), weight: "bold", anchor: "north-west")
  arr((190, 435), (235, 408), col: ink, t: 2.2pt, scale: 0.5)
  txt(68, 420, [单一 \ 数量 \ （无出口或进口）], size: fs(16), fill: soft, anchor: "north-west")

  // ============ 图 2：出口品（蔓越莓） ============
  txt(365, 148, [出口产品 \ （消费 < 生产）], size: fs(16), fill: soft, anchor: "north-west")
  txt(302, 194, [价格 \ (\$/kg)], size: fs(16), anchor: "north-west")
  ln((340, 205), (340, 395), col: ink, t: 2.6pt)
  ln((340, 395), (565, 395), col: ink, t: 2.6pt)
  ln((352, 200), (460, 360), col: ink, t: 2.8pt)
  ln((405, 360), (555, 205), col: soft, t: 2.8pt)
  txt(373, 178, [D=WTP], size: fs(16), anchor: "north-west")
  txt(488, 172, [S=MC], size: fs(16), fill: soft, anchor: "north-west")
  ln((325, 215), (530, 215), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  ln((356, 215), (356, 398), col: soft, t: 2.2pt, dash: (2pt, 4pt))
  ln((525, 215), (525, 398), col: soft, t: 2.2pt, dash: (2pt, 4pt))
  for p in ((356, 215), (525, 215)) {
    circle(p.at(0), p.at(1), 12, fill: none, stroke: (paint: ink, thickness: 2pt))
  }
  txt(326, 206, [P], size: fs(17))
  txt(350, 405, [$Q_c$], size: fs(17))
  txt(512, 405, [$Q_p$], size: fs(17))
  arr((388, 412), (470, 412), col: ink, t: 2.2pt, scale: 0.45, both: true)
  txt(404, 418, [出口到别处的 \ 数量], size: fs(16), fill: soft, anchor: "north-west")
  txt(485, 405, [蔓越莓 \ （磅/年）], size: fs(17), weight: "bold", anchor: "north-west")

  // ============ 图 3：进口品（苹果） ============
  txt(745, 146, [进口产品 \ （消费 > 生产）], size: fs(16), fill: soft, anchor: "north-west")
  txt(585, 195, [价格 \ (\$/蒲式耳)], size: fs(16), anchor: "north-west")
  ln((650, 205), (650, 395), col: ink, t: 2.6pt)
  ln((650, 395), (890, 395), col: ink, t: 2.6pt)
  ln((665, 200), (890, 330), col: ink, t: 2.8pt)
  ln((655, 340), (790, 200), col: soft, t: 2.8pt)
  txt(673, 178, [D=WTP], size: fs(16), anchor: "north-west")
  txt(760, 172, [S=MC], size: fs(16), fill: soft, anchor: "north-west")
  ln((643, 280), (845, 280), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((708, 280), (708, 398), col: soft, t: 2.2pt, dash: (2pt, 4pt))
  ln((845, 280), (845, 398), col: soft, t: 2.2pt, dash: (2pt, 4pt))
  for p in ((708, 280), (845, 280)) {
    circle(p.at(0), p.at(1), 12, fill: none, stroke: (paint: ink, thickness: 2pt))
  }
  txt(618, 272, [P], size: fs(17))
  txt(685, 405, [$Q_p$], size: fs(17))
  txt(828, 405, [$Q_c$], size: fs(17))
  arr((733, 412), (805, 412), col: ink, t: 2.2pt, scale: 0.45, both: true)
  txt(718, 418, [从别处进口的 \ 数量], size: fs(16), fill: soft, anchor: "north-west")
  txt(832, 405, [苹果 \ （蒲式耳/年）], size: fs(17), weight: "bold", anchor: "north-west")
})
