// 图 4.1 小渔村中需求与供给的阶梯曲线
// 原图 1168×709；按像素坐标绘制左右两幅阶梯图与图例。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1168
#let H = 709
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let bluegray = rgb("#4b5d6b")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题与说明 ----
  txt(25, 18, [我们的分析图旨在展示真实个体的实际选择], size: fs(25), anchor: "north-west")
  txt(65, 80, [我们可以在一个虚构的小渔村中看到经济学原理的实际作用], size: fs(24), weight: "bold", anchor: "north-west")
  txt(105, 120, [列出字母海滩可能买卖鱼的个人， \ 可追踪每次思想实验中每个人的得失。], size: fs(25), fill: soft, anchor: "north-west")

  // ---- 两栏标题 ----
  txt(175, 206, [需求], size: fs(24), weight: "bold", anchor: "north-west")
  txt(172, 232, [（消费者每天对鱼的支付能力和意愿）], size: fs(20), fill: soft, anchor: "north-west")
  txt(675, 206, [供给], size: fs(24), weight: "bold", anchor: "north-west")
  txt(675, 232, [（生产者每天捕鱼的边际成本）], size: fs(20), fill: soft, anchor: "north-west")

  // ============ 左：需求阶梯 ============
  ln((113, 275), (113, 610), col: ink, t: 3.0pt)
  ln((113, 610), (455, 610), col: ink, t: 3.0pt)
  txt(62, 232, [每条鱼 \ 价格], size: fs(20), anchor: "north-west")
  for (y, t) in ((285, "9"), (348, "7"), (410, "5"), (470, "3"), (532, "1")) { txt(105, y, t, size: fs(21)) }
  for (x, t) in ((165, "1"), (235, "2"), (305, "3"), (372, "4"), (435, "5")) { txt(x, 626, t, size: fs(21)) }
  txt(345, 646, [食用鱼数量], size: fs(22))
  // 个体需求的细灰竖线
  for (x, y) in ((158, 290), (163, 350), (168, 410), (173, 470), (178, 532)) {
    ln((x, y), (x, 610), col: lgray, t: 2.0pt)
  }
  // 灰色阶梯轮廓（单个个体）
  pl(((175, 295), (175, 355), (240, 355), (240, 415), (310, 415), (310, 475), (378, 475), (378, 537), (440, 537), (440, 610)), stroke: (paint: rgb("#bdbdbd"), thickness: 2.4pt))
  // 黑色市场需求阶梯
  pl(((148, 290), (165, 290), (165, 350), (235, 350), (235, 410), (305, 410), (305, 470), (372, 470), (372, 532), (435, 532), (435, 610)), stroke: (paint: ink, thickness: 3.6pt))
  // 个体空心点与名字
  for (x, y, name) in ((150, 290, "Ana"), (150, 350, "Bob"), (170, 410, "Cat"), (173, 470, "Deb"), (178, 532, "Ed")) {
    circle(x, y, 6.5, fill: white, stroke: (paint: soft, thickness: 2.2pt))
    txt(135, y - 2, name, size: fs(20), fill: soft, style: "italic")
  }
  // 市场需求点与标注
  for (x, y) in ((165, 290), (235, 350), (305, 410), (372, 470), (435, 532)) { dot(x, y, r: 11, fill: ink) }
  txt(165, 272, [安娜], size: fs(20), weight: "bold", style: "italic")
  txt(212, 328, [安娜 \ +鲍勃], size: fs(20), weight: "bold", style: "italic")
  txt(278, 388, [安娜+鲍勃 \ +凯特], size: fs(20), weight: "bold", style: "italic")
  txt(340, 446, [安娜+鲍勃+凯特 \ +黛布], size: fs(20), weight: "bold", style: "italic")
  txt(395, 506, [安娜+鲍勃+凯特+黛布 \ +埃德], size: fs(20), weight: "bold", style: "italic")
  // 图例
  circle(310, 325, 7, fill: white, stroke: (paint: soft, thickness: 2.2pt))
  txt(330, 315, [个人需求], size: fs(20), fill: soft, style: "italic", anchor: "north-west")
  dot(310, 358, r: 10, fill: ink)
  txt(330, 348, [市场需求], size: fs(20), weight: "bold", style: "italic", anchor: "north-west")

  // ============ 右：供给阶梯 ============
  ln((645, 415), (645, 615), col: ink, t: 3.0pt)
  ln((645, 615), (1045, 615), col: ink, t: 3.0pt)
  for (y, t) in ((435, "4"), (500, "2"), (533, "1")) { txt(630, y, t, size: fs(21)) }
  for (x, t) in ((768, "2"), (880, "4"), (1015, "6")) { txt(x, 630, t, size: fs(21)) }
  txt(935, 650, [捕获鱼数量], size: fs(22))
  // 灰色市场供给阶梯
  pl(((655, 534), (772, 534), (772, 494), (884, 494), (884, 439), (1020, 439), (1020, 615)), stroke: (paint: rgb("#8f8f8f"), thickness: 3.2pt))
  // 个体供给阶梯
  pl(((655, 530), (768, 530), (768, 490), (880, 490), (880, 435), (1015, 435), (1015, 615)), stroke: (paint: gray, thickness: 2.2pt))
  for (y, name) in ((435, "Hijo"), (490, "Gio"), (530, "Fio")) {
    circle(768, y, 7, fill: white, stroke: (paint: soft, thickness: 2.2pt))
    txt(690, y - 12, name, size: fs(20), fill: soft, style: "italic", anchor: "north-west")
  }
  dot(768, 492, r: 10, fill: rgb("#8f8f8f"))
  dot(880, 438, r: 10, fill: rgb("#8f8f8f"))
  dot(1015, 438, r: 12, fill: rgb("#8f8f8f"))
  txt(805, 470, [菲奥+希奥], size: fs(20), weight: "bold", style: "italic", fill: rgb("#8f8f8f"))
  txt(930, 412, [菲奥+希奥+希霍], size: fs(20), weight: "bold", style: "italic", fill: rgb("#8f8f8f"))
  // 图例
  circle(730, 325, 7, fill: white, stroke: (paint: soft, thickness: 2.2pt))
  txt(750, 315, [个人供给], size: fs(20), fill: soft, style: "italic", anchor: "north-west")
  dot(730, 358, r: 11, fill: rgb("#8f8f8f"))
  txt(750, 346, [市场供给], size: fs(20), weight: "bold", style: "italic", fill: rgb("#8f8f8f"), anchor: "north-west")
})
