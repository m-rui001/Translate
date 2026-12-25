// 图 5.3 完全价格歧视
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 543
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(22, 12, [垄断者有时可以向需求更大的顾客收取更高价格], size: fs(23), weight: "bold", anchor: "north-west")
  txt(35, 56, [Successful price discrimination requires segmenting the market, charging each type of customer a \ different price based on their own willingness to pay. \ Completely perfect price discrimination would allow monopolists to expand production to the perfectly \ competitive level, collecting all available consumer surplus as monopoly profits.], size: fs(21), fill: soft, anchor: "north-west")
  txt(40, 188, [每条鱼 \ 价格], size: fs(20), anchor: "north-west")
  ln((98, 205), (98, 470), col: ink, t: 2.8pt)
  ln((98, 470), (390, 470), col: ink, t: 2.8pt)
  for (y, t) in ((210, "9"), (265, "7"), (320, "5"), (365, "3"), (400, "2"), (435, "1")) { txt(85, y, t, size: fs(20)) }
  for (x, t) in ((145, "1"), (190, "2"), (240, "3"), (285, "4"), (330, "5"), (380, "6")) { txt(x, 482, t, size: fs(20)) }
  txt(240, 498, [食用鱼数量], size: fs(21))
  pl(((135, 222), (145, 222), (145, 265), (190, 265), (190, 310), (240, 310), (240, 365), (285, 365), (285, 395), (330, 395), (330, 445), (380, 445), (380, 470)), stroke: (paint: ink, thickness: 4.0pt))
  pl(((135, 440), (190, 440), (190, 385), (240, 385), (240, 335), (380, 335), (380, 470)), stroke: (paint: g8, thickness: 4.0pt))
  pl(((145, 265), (145, 440), (190, 440), (190, 385), (240, 385), (240, 365), (285, 365), (285, 395), (330, 395), (330, 420), (380, 420), (380, 470)), stroke: (paint: g8, thickness: 3.0pt), dash: (6pt, 5pt))
  for (x, y) in ((145, 222), (190, 265), (240, 310), (285, 365), (330, 395)) { dot(x, y, r: 10, fill: ink) }
  for (x, y) in ((190, 440), (240, 385), (380, 335)) { dot(x, y, r: 11, fill: g8) }
  txt(120, 202, [安娜], size: fs(20), weight: "bold", style: "italic")
  txt(175, 248, [……+鲍勃], size: fs(20), weight: "bold", style: "italic")
  txt(220, 294, [……+凯特], size: fs(20), weight: "bold", style: "italic")
  txt(265, 352, [……+黛布], size: fs(20), weight: "bold", style: "italic")
  txt(310, 382, [...+Ed], size: fs(20), weight: "bold", style: "italic")
  txt(140, 452, [菲奥], size: fs(20), fill: soft, style: "italic")
  txt(252, 390, [……+希奥], size: fs(20), fill: soft, style: "italic")
  txt(345, 372, [……+希霍], size: fs(20), fill: soft, style: "italic")
  txt(120, 330, [MR], size: fs(23), weight: "bold", fill: g8)
  txt(270, 208, [价格歧视垄断者的 \ 边际收益（MR）曲线 \ 遵循每个个体的边际支付意愿], size: fs(20), fill: soft, anchor: "north-west")
  arr((270, 315), (192, 350), col: soft, t: 2.0pt, scale: 0.35)
  txt(568, 198, [需求], size: fs(21), weight: "bold", anchor: "north-west")
  txt(690, 185, [完全价格歧视 \ 垄断者], size: fs(21), weight: "bold", anchor: "north-west")
  txt(878, 198, [供给], size: fs(21), weight: "bold", anchor: "north-west")
  txt(545, 238, [销售 \ 数量], size: fs(19), fill: soft, anchor: "north-west")
  txt(603, 238, [WTP], size: fs(19), fill: soft, anchor: "north-west")
  txt(660, 238, [总 \ 收入], size: fs(19), fill: soft, anchor: "north-west")
  txt(745, 238, [边际 \ 收益（MR）], size: fs(19), fill: soft, anchor: "north-west")
  txt(830, 238, [MC], size: fs(19), fill: soft, style: "italic", anchor: "north-west")
  txt(878, 238, [生产者], size: fs(19), fill: soft, anchor: "north-west")
  for (y, a, b, c, d, e, f, g) in (
    (288, "A", "1", "9", "9= 9", "9-0 = 9", "1", "Fio"),
    (322, "A+B", "2", "7", "9+7= 16", "9-16 = 7", "1", "Fio"),
    (356, "A+B+C", "3", "5", "16+5 = 21", "21-16 = 5", "2", "Fio+Gio"),
    (390, "A+B+C+D", "4", "3", "21+3 = 24", "24-21 = 3", "2", "Fio+Gio"),
    (424, "A+B+C+D+E", "5", "1", "24+1 = 25", "25-24 = 1", "4", "F+G+H"),
  ) {
    txt(545, y, a, size: fs(19), fill: soft, style: "italic", anchor: "north-west")
    txt(598, y, b, size: fs(19), fill: soft)
    txt(635, y, c, size: fs(19), fill: soft)
    txt(680, y, d, size: fs(19), fill: soft)
    txt(760, y, e, size: fs(19), fill: soft)
    txt(835, y, f, size: fs(19), fill: soft, style: "italic")
    txt(878, y, g, size: fs(19), fill: soft)
  }
  ln((820, 360), (840, 360), col: g8, t: 2.0pt)
  ln((820, 394), (840, 394), col: g8, t: 2.0pt)
  ln((840, 360), (845, 377), col: g8, t: 2.0pt)
  ln((840, 394), (845, 377), col: g8, t: 2.0pt)
  txt(455, 454, [完全价格歧视要求把同样的鱼按不同价格卖给每位买者， \ *并且*确切知道该买者愿意且能够支付多少。], size: fs(20), fill: soft, anchor: "north-west")
  arr((822, 398), (800, 450), col: soft, t: 2.0pt, scale: 0.35)
})
