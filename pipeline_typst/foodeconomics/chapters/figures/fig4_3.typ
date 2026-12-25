// 图 4.3 完全竞争均衡下的消费者剩余与生产者剩余
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1168
#let H = 651
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let cs = rgb("#bdbdbd")
#let ps = rgb("#d0d0d0")
#let g8 = rgb("#8f8f8f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(25, 14, [分析图使我们既能预测也能评估互动的结果], size: fs(24), anchor: "north-west")
  txt(52, 74, [供求曲线揭示买卖双方从贸易中获得的收益], size: fs(24), weight: "bold", anchor: "north-west")
  txt(100, 114, [Economic surplus is the gap between willingness to pay or marginal cost and price paid or received: \ Consumer surplus is the area between the demand curve (WTP) and price paid \ Producer surplus is the area between the supply curve (MC) and price received \ These areas are measured in value terms (for example \$/fish x fish/day = \$/day)], size: fs(23), fill: soft, anchor: "north-west")
  // 左图
  txt(25, 238, [每条鱼 \ 价格], size: fs(20), anchor: "north-west")
  ln((130, 255), (130, 555), col: ink, t: 3pt)
  ln((130, 555), (500, 555), col: ink, t: 3pt)
  for (y, t) in ((258, "9"), (310, "7"), (370, "5"), (420, "3"), (475, "1")) { txt(115, y, t, size: fs(21)) }
  for (x, t) in ((180, "1"), (250, "2"), (320, "3"), (387, "4"), (452, "5")) { txt(x, 570, t, size: fs(21)) }
  txt(320, 586, [食用鱼数量], size: fs(22))
  pl(((130, 299), (160, 299), (160, 355), (235, 355), (235, 410), (305, 410), (305, 435), (130, 435)), fill: cs, stroke: (paint: rgb("#9a9a9a"), thickness: 1.2pt), close: true)
  rect(305, 420, 372, 435, fill: g8)
  rect(130, 435, 200, 490, fill: ps)
  rect(200, 385, 335, 435, fill: ps)
  pl(((148, 290), (165, 290), (165, 350), (235, 350), (235, 410), (305, 410), (305, 470), (372, 470), (372, 532), (435, 532), (435, 560)), stroke: (paint: ink, thickness: 3.6pt))
  pl(((130, 490), (200, 490), (200, 385), (335, 385), (335, 330), (480, 330), (480, 560)), stroke: (paint: g8, thickness: 3.6pt))
  ln((135, 435), (500, 435), col: ink, t: 3pt, dash: (10pt, 7pt))
  for (x, y) in ((165, 290), (235, 350), (305, 410), (372, 470), (435, 532)) { dot(x, y, r: 10, fill: ink) }
  for (x, y) in ((200, 490), (200, 385), (335, 330), (480, 330)) { dot(x, y, r: 9, fill: g8) }
  txt(150, 272, [安娜], size: fs(19), weight: "bold", style: "italic")
  txt(198, 342, [……+鲍勃], size: fs(19), weight: "bold", style: "italic")
  txt(268, 402, [……+凯特], size: fs(19), weight: "bold", style: "italic")
  txt(338, 462, [……+黛布], size: fs(19), weight: "bold", style: "italic")
  txt(393, 524, [...+Ed], size: fs(19), weight: "bold", style: "italic")
  txt(190, 502, [菲奥], size: fs(19), weight: "bold", style: "italic", fill: g8)
  rect(280, 225, 305, 248, fill: cs)
  dot(300, 232, r: 9, fill: ink)
  txt(318, 222, [消费者剩余], size: fs(19), weight: "bold", style: "italic", anchor: "north-west")
  rect(280, 280, 305, 303, fill: ps)
  dot(300, 287, r: 9, fill: g8)
  txt(318, 277, [生产者剩余], size: fs(19), weight: "bold", style: "italic", fill: soft, anchor: "north-west")
  // 右侧表
  txt(535, 240, [完全竞争均衡下的经济剩余（价格=2.5）], size: fs(20), anchor: "north-west")
  txt(558, 270, [消费者], size: fs(20), weight: "bold", anchor: "north-west")
  txt(840, 270, [生产者], size: fs(20), weight: "bold", anchor: "north-west")
  txt(652, 292, [高度 \ （WTP）], size: fs(19), fill: soft, anchor: "north-west")
  txt(742, 292, [宽度 \ （数量）], size: fs(19), fill: soft, anchor: "north-west")
  txt(812, 292, [价值 \ （CS）], size: fs(19), fill: soft, anchor: "north-west")
  txt(928, 292, [高度 \ （P−MC）], size: fs(19), fill: soft, anchor: "north-west")
  txt(1010, 292, [宽度 \ （数量）], size: fs(19), fill: soft, anchor: "north-west")
  txt(1082, 292, [价值 \ （PS）], size: fs(19), fill: soft, anchor: "north-west")
  for (y, a, b, c, d) in ((336, "Ana", "6.5", "1", "6.5"), (365, "Bob", "4.5", "1", "4.5"), (394, "Cat", "2.5", "1", "2.5"), (424, "Deb", "0.5", "1", "0.5")) {
    txt(555, y, a, size: fs(19), fill: soft, anchor: "north-west")
    txt(670, y, b, size: fs(19), fill: soft)
    txt(758, y, c, size: fs(19), fill: soft)
    txt(830, y, d, size: fs(19), fill: soft)
  }
  for (y, a, b, c, d) in ((380, "Fio", "1.5", "2", "3"), (410, "Gio", "0.5", "2", "1")) {
    txt(865, y, a, size: fs(19), fill: soft, anchor: "north-west")
    txt(965, y, b, size: fs(19), fill: soft)
    txt(1040, y, c, size: fs(19), fill: soft)
    txt(1115, y, d, size: fs(19), fill: soft)
  }
  ln((535, 450), (815, 450), col: ink, t: 2.8pt)
  ln((840, 450), (1125, 450), col: ink, t: 2.8pt)
  txt(555, 462, [消费者总剩余], size: fs(19), anchor: "north-west")
  txt(780, 462, [14], size: fs(19))
  txt(855, 462, [生产者总剩余], size: fs(19), anchor: "north-west")
  txt(1100, 462, [4], size: fs(19))
  txt(535, 522, [In a perfectly competitive equilibrium, individual optimization leads to the \ highest possible level of total economic surplus (here, 14+4=18). \ In other settings, market failures and imperfect competition would ensure \ that the market equilibrium does not maximize economic surplus.], size: fs(19), anchor: "north-west")
})
