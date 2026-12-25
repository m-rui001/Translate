// 图 5.4 线性曲线下的垄断与买方垄断：M R/M E 比 D/S 陡一倍
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 560
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(25, 10, [利用线性供求曲线，可以进行定性分析，而不需具体数字。], size: fs(22), anchor: "north-west")
  txt(22, 56, [垄断者在供给（=MC）等于边际收益（MR）处选择销售量， \ 买方垄断者在需求（=WTP）等于边际支出（ME）处选择数量。], size: fs(22), fill: soft, anchor: "north-west")
  // 左栏公式
  txt(120, 108, [Monopoly sellers decide how much to sell to buyers; if \ the buyers’ demand curve is linear: \ $P = a - b Q$ \ then the monopolist’s total revenue is: \ $T R = Q dot P = a Q - b Q^2$ \ and their marginal revenue from each unit sold is: \ $M R = Delta T R / Delta Q = a - 2b Q$ \ =>  M R is 2x steeper than the D curve], size: fs(19), anchor: "north-west")
  // 右栏公式
  txt(600, 108, [Monopsony buyers decide how much to buy from sellers; if the \ sellers’ supply curve is linear: \ $P = m + n Q$ \ then the monopsonist’s total expenditure is: \ $T E = Q dot P = m Q + n Q^2$ \ and their marginal expenditure from each unit bought is: \ $M E = Delta T E / Delta Q = m + 2n Q$ \ =>  M E is 2x steeper than the S curve], size: fs(19), anchor: "north-west")

  // ============ 左图：垄断 ============
  txt(120, 312, [P], size: fs(21))
  ln((145, 330), (145, 505), col: ink, t: 2.8pt)
  ln((145, 505), (480, 505), col: ink, t: 2.8pt)
  txt(405, 512, [Q], size: fs(21))
  ln((145, 338), (355, 455), col: ink, t: 4.0pt)                        // Demand=WTP
  ln((145, 478), (330, 360), col: ink, t: 4.0pt)                        // Supply=MC
  ln((145, 338), (280, 428), col: g8, t: 3.6pt, dash: (8pt, 6pt))       // M R
  dot(252, 402, r: 10, fill: rgb("#b5b5b5"))
  txt(175, 330, [垄断者总利润在 MR 与 MC \ 相交处最高], size: fs(19), fill: soft, anchor: "north-west")
  arr((225, 370), (250, 398), col: soft, t: 2.0pt, scale: 0.35)
  txt(255, 365, [供给=MC], size: fs(21), anchor: "north-west")
  txt(330, 440, [需求=WTP], size: fs(21), anchor: "north-west")
  txt(162, 468, [垄断者的 \ 边际收益（MR）], size: fs(21), fill: soft, weight: "bold", anchor: "north-west")

  // ============ 右图：买方垄断 ============
  txt(615, 312, [P], size: fs(21))
  ln((630, 330), (630, 505), col: ink, t: 2.8pt)
  ln((630, 505), (960, 505), col: ink, t: 2.8pt)
  txt(900, 512, [Q], size: fs(21))
  ln((630, 345), (848, 470), col: ink, t: 4.0pt)                        // Demand=WTP
  ln((630, 468), (820, 350), col: g8, t: 3.6pt)                        // Supply=MC
  ln((630, 345), (778, 430), col: g8, t: 3.6pt, dash: (8pt, 6pt))      // M E
  dot(702, 403, r: 10, fill: rgb("#b5b5b5"))
  txt(430, 365, [买方垄断者总利润在 \ ME 与 WTP 相交处最高], size: fs(19), fill: soft, anchor: "north-west")
  arr((645, 380), (695, 400), col: soft, t: 2.0pt, scale: 0.35)
  txt(675, 368, [买方垄断者的 \ 边际支出（ME）], size: fs(21), fill: soft, weight: "bold", anchor: "north-west")
  txt(815, 372, [供给=MC], size: fs(21), anchor: "north-west")
  txt(813, 438, [需求=WTP], size: fs(21), weight: "bold", anchor: "north-west")
})
