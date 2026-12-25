// 图 4.4 与外国人贸易的净收益及收入分配（出口与进口）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1173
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
#let hb = rgb("#d9d9d9")
// 斜线填充带
#let hatch(x0, x1, y0, y1) = {
  let st = 16
  for k in range(-20, 30) {
    let xs = x0 + k * st
    let xa = calc.max(x0, xs)
    let xb = calc.min(x1, xs + (y1 - y0))
    if xa < xb { ln((xa, y1 - (xa - xs)), (xb, y0), col: ink, t: 1.5pt) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(22, 12, [与外国人贸易产生净收益，并对本社区收入分配产生重大影响], size: fs(24), anchor: "north-west")
  txt(80, 62, [Exporting helps producers (in this case raising income for Fio & Gio who are joined by Hijo), but \ harms consumers (in this case harming Ana, Bob & Cat with Deb no longer able to buy fish at all). \ Importing helps consumers (in this case lowering price for Ana, Bob, Cat & Deb, plus allows Ed to buy, \ but such a low price harms producers (in this case Fio & Gio lose income and Gio must stop fishing. \ Note that winners’ gains exceed the cost to those who suffer, so losers could be compensated.], size: fs(22), fill: soft, anchor: "north-west")

  // ============ 左：出口 ============
  txt(98, 180, [出口], size: fs(22), weight: "bold", anchor: "north-west")
  txt(92, 204, [（外国人愿以高价购买，例如 5）], size: fs(20), fill: soft, anchor: "north-west")
  txt(30, 238, [每条鱼 \ 价格], size: fs(18), anchor: "north-west")
  ln((120, 280), (120, 560), col: ink, t: 3pt)
  ln((120, 560), (480, 560), col: ink, t: 3pt)
  for (y, t) in ((286, "9"), (320, "7"), (354, "5"), (430, "3"), (490, "1")) { txt(105, y, t, size: fs(19)) }
  for (x, t) in ((165, "1"), (230, "2"), (298, "3"), (362, "4"), (425, "5")) { txt(x, 572, t, size: fs(19)) }
  txt(310, 588, [食用鱼数量], size: fs(20))
  rect(120, 300, 165, 354, fill: cs)
  rect(165, 320, 230, 354, fill: cs)
  rect(230, 354, 480, 400, fill: hb)
  hatch(230, 480, 354, 400)
  rect(298, 400, 362, 430, fill: g8)
  rect(120, 430, 210, 490, fill: ps)
  rect(210, 385, 345, 430, fill: ps)
  pl(((150, 292), (165, 292), (165, 322), (230, 322), (230, 354), (298, 354), (298, 430), (362, 430), (362, 490), (425, 490), (425, 560)), stroke: (paint: ink, thickness: 3.6pt))
  pl(((120, 490), (210, 490), (210, 385), (345, 385), (345, 330), (475, 330), (475, 560)), stroke: (paint: g8, thickness: 3.6pt))
  ln((125, 354), (480, 354), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((125, 430), (480, 430), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  for (x, y) in ((165, 292), (230, 322), (298, 354), (362, 430), (425, 490)) { dot(x, y, r: 10, fill: ink) }
  for (x, y) in ((210, 490), (210, 385), (345, 330), (475, 330)) { dot(x, y, r: 9, fill: g8) }
  txt(148, 274, [安娜], size: fs(18), weight: "bold", style: "italic")
  txt(195, 306, [……+鲍勃], size: fs(18), weight: "bold", style: "italic")
  txt(255, 346, [……+凯特], size: fs(18), weight: "bold", style: "italic")
  txt(330, 412, [……+黛布], size: fs(18), weight: "bold", style: "italic")
  txt(392, 472, [...+Ed], size: fs(18), weight: "bold", style: "italic")
  txt(195, 505, [菲奥], size: fs(18), weight: "bold", style: "italic", fill: g8)
  txt(265, 444, [……+希奥], size: fs(18), weight: "bold", style: "italic", fill: g8)
  txt(410, 362, [……+希霍], size: fs(18), weight: "bold", style: "italic", fill: g8)
  rect(265, 208, 288, 230, fill: cs)
  dot(283, 215, r: 9, fill: ink)
  txt(300, 206, [消费者剩余], size: fs(19), weight: "bold", style: "italic", anchor: "north-west")
  rect(265, 262, 288, 284, fill: ps)
  dot(283, 271, r: 9, fill: g8)
  txt(300, 260, [生产者剩余], size: fs(19), weight: "bold", style: "italic", fill: soft, anchor: "north-west")
  rect(265, 322, 330, 352, fill: hb)
  hatch(265, 330, 322, 352)
  txt(338, 322, [贸易带来的变化], size: fs(19), weight: "bold", style: "italic", anchor: "north-west")
  txt(430, 416, [贸易 \ 净收益], size: fs(20), weight: "bold", style: "italic", anchor: "north-west")
  arr((425, 436), (365, 400), col: ink, t: 2.4pt, scale: 0.45)

  // ============ 右：进口 ============
  txt(835, 180, [进口], size: fs(22), weight: "bold", anchor: "north-west")
  txt(785, 204, [（外国人愿以低价出售，例如 1）], size: fs(20), fill: soft, anchor: "north-west")
  txt(722, 238, [每条鱼 \ 价格], size: fs(18), anchor: "north-west")
  ln((810, 280), (810, 560), col: ink, t: 3pt)
  ln((810, 560), (1170, 560), col: ink, t: 3pt)
  for (y, t) in ((286, "9"), (320, "7"), (354, "5"), (430, "3"), (490, "1")) { txt(795, y, t, size: fs(19)) }
  for (x, t) in ((855, "1"), (920, "2"), (988, "3"), (1052, "4"), (1115, "5")) { txt(x, 572, t, size: fs(19)) }
  txt(990, 588, [食用鱼数量], size: fs(20))
  rect(810, 300, 855, 445, fill: cs)
  rect(855, 320, 920, 445, fill: cs)
  rect(920, 354, 1040, 445, fill: cs)
  rect(988, 430, 1052, 445, fill: g8)
  rect(810, 445, 1170, 495, fill: hb)
  hatch(810, 1170, 445, 495)
  pl(((840, 292), (855, 292), (855, 322), (920, 322), (920, 354), (988, 354), (988, 430), (1052, 430), (1052, 490), (1115, 490), (1115, 560)), stroke: (paint: ink, thickness: 3.6pt))
  pl(((810, 490), (900, 490), (900, 385), (1035, 385), (1035, 330), (1160, 330), (1160, 560)), stroke: (paint: g8, thickness: 3.6pt))
  ln((815, 445), (1170, 445), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  for (x, y) in ((855, 292), (920, 322), (988, 354), (1052, 430), (1115, 490)) { dot(x, y, r: 10, fill: ink) }
  for (x, y) in ((900, 490), (900, 385), (1035, 330), (1160, 330)) { dot(x, y, r: 9, fill: g8) }
  txt(838, 274, [安娜], size: fs(18), weight: "bold", style: "italic")
  txt(885, 306, [……+鲍勃], size: fs(18), weight: "bold", style: "italic")
  txt(945, 346, [……+凯特], size: fs(18), weight: "bold", style: "italic")
  txt(1020, 412, [……+黛布], size: fs(18), weight: "bold", style: "italic")
  txt(1082, 472, [...+Ed], size: fs(18), weight: "bold", style: "italic")
  txt(885, 505, [菲奥], size: fs(18), weight: "bold", style: "italic", fill: g8)
  txt(955, 366, [……+希霍], size: fs(18), weight: "bold", style: "italic", fill: g8)
  rect(995, 208, 1018, 230, fill: cs)
  dot(1013, 215, r: 9, fill: ink)
  txt(1030, 206, [消费者剩余], size: fs(19), weight: "bold", style: "italic", anchor: "north-west")
  rect(995, 262, 1018, 284, fill: ps)
  dot(1013, 271, r: 9, fill: g8)
  txt(1030, 260, [生产者剩余], size: fs(19), weight: "bold", style: "italic", fill: soft, anchor: "north-west")
  rect(995, 322, 1060, 352, fill: hb)
  hatch(995, 1060, 322, 352)
  txt(1068, 322, [贸易带来的变化], size: fs(19), weight: "bold", style: "italic", anchor: "north-west")
  txt(1100, 416, [贸易 \ 净收益], size: fs(20), weight: "bold", style: "italic", anchor: "north-west")
  arr((1095, 436), (1040, 406), col: ink, t: 2.4pt, scale: 0.45)
})
