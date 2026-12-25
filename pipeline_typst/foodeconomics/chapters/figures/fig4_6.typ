// 图 4.6 用字母标记经济剩余区域：出口与进口的完整核算
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1150
#let H = 659
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")
#let gd = rgb("#b5b5b5")
#let gd2 = rgb("#d6d6d6")
#let hatch(x0, x1, y0, y1) = {
  for k in range(-25, 35) {
    let xs = x0 + k * 16
    let xa = calc.max(x0, xs)
    let xb = calc.min(x1, xs + (y1 - y0))
    if xa < xb { ln((xa, y1 - (xa - xs)), (xb, y0), col: ink, t: 1.5pt) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(18, 10, [用字母标注经济剩余区域，可以完整核算因果], size: fs(21), anchor: "north-west")
  txt(32, 58, [用字母代替数字的定性分析揭示了出人意料的结果], size: fs(22), weight: "bold", anchor: "north-west")
  txt(80, 104, [Movements along the curves could be entry or exit of different people, or different quantities per person. \ Welfare effects are just the change from one scenario to the next, shown here as the net effect on this \ society from having free trade instead of self-sufficiency (“autarky”).], size: fs(21), fill: soft, anchor: "north-west")

  // ============ 左：出口 ============
  txt(65, 174, [出口], size: fs(21), weight: "bold", anchor: "north-west")
  txt(65, 194, [（贸易价格高于自给自足价格）], size: fs(19), fill: soft, anchor: "north-west")
  ln((108, 232), (108, 572), col: ink, t: 3pt)
  ln((108, 572), (315, 572), col: ink, t: 3pt)
  ln((108, 572), (280, 250), col: gray, t: 3pt)
  ln((108, 250), (292, 572), col: ink, t: 3pt)
  // 阴影区域
  pl(((108, 250), (190, 316), (108, 316)), fill: gd, stroke: (paint: gd, thickness: 0.8pt), close: true)
  pl(((108, 316), (245, 316), (240, 402), (108, 402)), fill: rgb("#e2e2e2"), stroke: none, close: true)
  hatch(108, 240, 316, 402)
  pl(((108, 402), (108, 572), (222, 572)), fill: gd2, stroke: (paint: gd2, thickness: 0.8pt), close: true)
  pl(((108, 402), (222, 572), (245, 402)), fill: gd, stroke: (paint: gd, thickness: 0.8pt), close: true)
  ln((90, 316), (285, 316), col: ink, t: 2.4pt, dash: (10pt, 7pt))
  ln((90, 402), (318, 402), col: ink, t: 2.4pt, dash: (10pt, 7pt))
  for x in (188, 222, 282) { ln((x, 316), (x, 572), col: ink, t: 2.0pt, dash: (2pt, 4pt)) }
  dot(190, 316, r: 12, fill: ink)
  circle(240, 402, 11, fill: white, stroke: (paint: ink, thickness: 2.8pt))
  dot(282, 316, r: 11, fill: g8)
  dot(282, 402, r: 12, fill: ink)
  txt(32, 308, [$P_t$], size: fs(20))
  txt(35, 394, [$P_a$], size: fs(20))
  txt(185, 582, [$Q_c$], size: fs(20))
  txt(218, 582, [$Q_a$], size: fs(20))
  txt(272, 582, [$Q_p$], size: fs(20))
  txt(125, 286, [C], size: fs(20))
  txt(185, 350, [A], size: fs(20))
  txt(222, 345, [B], size: fs(20))
  txt(145, 420, [D], size: fs(20))
  // 表格
  txt(278, 198, [自给自足], size: fs(19), fill: soft, anchor: "north-west")
  txt(375, 198, [贸易], size: fs(19), fill: soft, anchor: "north-west")
  txt(480, 190, [贸易效应], size: fs(18), fill: soft, anchor: "north-west")
  ln((268, 220), (540, 220), col: ink, t: 2.0pt)
  for (y, a, b, c, d) in ((240, "Cons. surplus", "CA", "C", "-A"), (278, "Prod. surplus", "D", "DAB", "+AB"), (314, "Whole society", "CAD", "CABD", "+B")) {
    txt(272, y, a, size: fs(19), fill: soft, anchor: "north-west")
    txt(372, y, b, size: fs(19), fill: soft)
    txt(432, y, c, size: fs(19), fill: soft)
    txt(510, y, d, size: fs(19), fill: soft)
  }
  ln((268, 300), (540, 300), col: ink, t: 2.0pt)
  txt(512, 350, [贸易 \ 净收益 \ （三角形）], size: fs(20), weight: "bold", style: "italic", anchor: "north-west")
  arr((497, 382), (285, 365), col: ink, t: 2.4pt, scale: 0.45)

  // ============ 右：进口 ============
  txt(650, 174, [进口], size: fs(21), weight: "bold", anchor: "north-west")
  txt(650, 194, [（贸易价格低于自给自足价格）], size: fs(19), fill: soft, anchor: "north-west")
  ln((688, 232), (688, 572), col: ink, t: 3pt)
  ln((688, 572), (895, 572), col: ink, t: 3pt)
  ln((688, 572), (860, 250), col: gray, t: 3pt)
  ln((688, 250), (872, 572), col: ink, t: 3pt)
  pl(((688, 250), (745, 316), (688, 316)), fill: gd, stroke: (paint: gd, thickness: 0.8pt), close: true)
  rect(688, 316, 852, 382, fill: rgb("#e2e2e2"))
  hatch(688, 852, 316, 382)
  pl(((688, 382), (688, 572), (750, 572)), fill: gd2, stroke: (paint: gd2, thickness: 0.8pt), close: true)
  pl(((688, 382), (750, 572), (852, 382)), fill: gd, stroke: (paint: gd, thickness: 0.8pt), close: true)
  ln((675, 316), (860, 316), col: ink, t: 2.4pt, dash: (10pt, 7pt))
  ln((675, 382), (855, 382), col: ink, t: 2.4pt, dash: (10pt, 7pt))
  for x in (695, 750, 850) { ln((x, 316), (x, 572), col: ink, t: 2.0pt, dash: (2pt, 4pt)) }
  circle(748, 316, 12, fill: white, stroke: (paint: ink, thickness: 2.8pt))
  dot(748, 382, r: 11, fill: g8)
  dot(850, 382, r: 12, fill: ink)
  dot(852, 330, r: 12, fill: ink)
  txt(612, 308, [$P_a$], size: fs(20))
  txt(615, 374, [$P_t$], size: fs(20))
  txt(678, 582, [$Q_p$], size: fs(20))
  txt(742, 582, [$Q_a$], size: fs(20))
  txt(842, 582, [$Q_c$], size: fs(20))
  txt(705, 285, [C], size: fs(20))
  txt(722, 355, [A], size: fs(20))
  txt(790, 346, [B], size: fs(20))
  txt(715, 420, [D], size: fs(20))
  // 表格
  txt(768, 198, [自给自足], size: fs(19), fill: soft, anchor: "north-west")
  txt(855, 198, [贸易], size: fs(19), fill: soft, anchor: "north-west")
  txt(940, 190, [贸易效应], size: fs(18), fill: soft, anchor: "north-west")
  ln((755, 220), (1020, 220), col: ink, t: 2.0pt)
  for (y, a, b, c, d) in ((240, "Cons. surplus", "C", "CAB", "+AB"), (278, "Prod. surplus", "AD", "D", "-A"), (314, "Whole society", "CAD", "CABD", "+B")) {
    txt(758, y, a, size: fs(19), fill: soft, anchor: "north-west")
    txt(840, y, b, size: fs(19), fill: soft)
    txt(905, y, c, size: fs(19), fill: soft)
    txt(975, y, d, size: fs(19), fill: soft)
  }
  ln((755, 300), (1020, 300), col: ink, t: 2.0pt)
  txt(965, 388, [贸易 \ 净收益 \ （三角形）], size: fs(20), weight: "bold", style: "italic", anchor: "north-west")
  arr((960, 420), (872, 385), col: ink, t: 2.4pt, scale: 0.45)
})
