// 图 5.5 垄断与买方垄断的“加价”：价格高于边际成本 / 低于支付意愿
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 501
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(30, 8, [A monopolist sets quantity where MC=MR, \ charging consumers P#sub[m] along those \ buyers’ demand curve so that their price \ received (Pm) is above their marginal cost \ at that quantity (MC#sub[m]).], size: fs(24), anchor: "north-west")
  txt(580, 8, [A monopsonist sets quantity where D=ME, \ paying producers P#sub[m] along those \ sellers’ supply curve so that their price \ paid (P#sub[m]) is below their willingness-to-pay \ for that quantity (WTP#sub[m]).], size: fs(24), anchor: "north-west")

  // ============ 左：垄断 ============
  txt(18, 272, [以高于成本的 \ 价格卖出 \ 所得利润], size: fs(20), style: "italic", anchor: "north-west")
  txt(140, 190, [P], size: fs(21))
  ln((168, 205), (168, 450), col: ink, t: 2.8pt)
  ln((168, 450), (420, 450), col: ink, t: 2.8pt)
  txt(390, 458, [Q], size: fs(21))
  ln((168, 208), (385, 340), col: gray, t: 3.2pt)                         // D
  ln((168, 418), (330, 288), col: ink, t: 4.0pt)                         // S=MC
  ln((168, 208), (265, 395), col: g8, t: 3.4pt, dash: (9pt, 7pt))         // MR
  ln((180, 255), (235, 255), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  ln((180, 345), (235, 345), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  ln((235, 255), (235, 450), col: ink, t: 2.6pt, dash: (7pt, 6pt))
  circle(235, 255, 11, fill: none, stroke: (paint: ink, thickness: 3pt))
  circle(235, 345, 11, fill: none, stroke: (paint: ink, thickness: 3pt))
  txt(120, 245, [P#sub[m]], size: fs(21))
  txt(112, 356, [MC#sub[m]], size: fs(21))
  txt(222, 468, [Q#sub[m]], size: fs(21))
  arr((150, 272), (150, 338), col: soft, t: 2.8pt, scale: 0.45, both: true)
  txt(305, 285, [S=MC], size: fs(22), weight: "bold", anchor: "north-west")
  txt(300, 336, [D=WTP], size: fs(21), anchor: "north-west")
  txt(225, 398, [垄断者的 MR], size: fs(21), fill: soft, weight: "bold", anchor: "north-west")

  // ============ 右：买方垄断 ============
  txt(523, 268, [以低于支付意愿的 \ 价格买入 \ 所得利润], size: fs(20), style: "italic", anchor: "north-west")
  txt(645, 190, [P], size: fs(21))
  ln((672, 205), (672, 450), col: ink, t: 2.8pt)
  ln((672, 450), (940, 450), col: ink, t: 2.8pt)
  txt(910, 458, [Q], size: fs(21))
  ln((672, 208), (880, 345), col: ink, t: 4.0pt)                         // D
  ln((672, 425), (850, 290), col: gray, t: 3.2pt)                        // S
  ln((672, 208), (790, 405), col: g8, t: 3.4pt, dash: (9pt, 7pt))         // ME
  ln((660, 245), (782, 245), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  ln((660, 345), (782, 345), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  ln((782, 245), (782, 450), col: ink, t: 2.6pt, dash: (7pt, 6pt))
  circle(782, 245, 11, fill: none, stroke: (paint: ink, thickness: 3pt))
  circle(782, 345, 11, fill: none, stroke: (paint: ink, thickness: 3pt))
  txt(590, 234, [WTP#sub[m]], size: fs(21))
  txt(590, 338, [P#sub[m]], size: fs(21))
  txt(770, 468, [Q#sub[m]], size: fs(21))
  arr((710, 262), (710, 328), col: soft, t: 2.8pt, scale: 0.45, both: true)
  txt(760, 196, [买方垄断者的 ME], size: fs(21), fill: soft, weight: "bold", anchor: "north-west")
  txt(800, 310, [S=MC], size: fs(21), anchor: "north-west")
  txt(815, 350, [D=WTP], size: fs(22), weight: "bold", anchor: "north-west")
})
