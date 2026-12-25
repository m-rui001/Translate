// 图 4.10 外部成本：生产外部成本与消费外部成本的社会最适量
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1168
#let H = 515
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(30, 8, [外部成本是生产或消费活动带来的非有意有害副作用], size: fs(21), anchor: "north-west")
  txt(38, 52, [The marginal external cost of each unit produced or consumed is the effect on others of that unintended harm. \ These diagrams shown the total social marginal cost of production, or the social marginal benefit of consumption, \ accounting for that harm to show what would be the socially optimal quantity (Q\*). In this version each unit causes a constant amount \ of harm, leading to social curves that parallel the market curves, and there is no trade so a single quantity in the market.], size: fs(20), anchor: "north-west")

  // ============ 左：生产外部成本 ============
  txt(82, 160, [生产的外部成本], size: fs(21), weight: "bold", anchor: "north-west")
  txt(88, 181, [（例如酒吧深夜营业的噪声）], size: fs(18), anchor: "north-west")
  txt(32, 200, [X 的 \ 价格], size: fs(19), anchor: "north-west")
  ln((108, 210), (108, 440), col: ink, t: 3pt)
  ln((108, 440), (420, 440), col: ink, t: 3pt)
  // 阴影区域
  pl(((108, 305), (175, 260), (175, 355), (108, 390)), fill: rgb("#d4d4d4"), stroke: none, close: true)
  for k in range(0, 8) { ln((118 + k * 10, 392 - k * 5), (160 + k * 10, 318 - k * 5), col: gray, t: 1.4pt) }
  // 曲线
  ln((112, 220), (345, 435), col: ink, t: 3pt)
  ln((110, 430), (330, 215), col: gray, t: 3pt)
  ln((108, 372), (370, 225), col: ink, t: 3pt, dash: (10pt, 7pt))
  // 点线
  ln((92, 310), (178, 310), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((92, 352), (212, 352), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((92, 385), (178, 385), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((175, 270), (175, 440), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((210, 345), (210, 440), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  circle(175, 270, 11, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  dot(205, 352, r: 11, fill: ink)
  txt(20, 300, [Q∗ 处的 WTP], size: fs(19))
  txt(44, 342, [P], size: fs(19))
  txt(15, 375, [MC at Q\*], size: fs(19))
  txt(160, 282, [C], size: fs(20), weight: "bold")
  txt(212, 360, [B], size: fs(20), weight: "bold")
  txt(125, 352, [A], size: fs(20), weight: "bold")
  txt(140, 440, [$Q^*$], size: fs(20))
  txt(198, 440, [Q], size: fs(20))
  txt(245, 450, [X 的数量], size: fs(20), anchor: "north-west")
  arr((195, 315), (195, 255), col: ink, t: 2.6pt, scale: 0.45)
  arr((230, 340), (230, 272), col: ink, t: 2.6pt, scale: 0.45)
  txt(155, 210, [生产加污染的边际社会成本 \ （MSC=MC+MEC）], size: fs(20), fill: soft, anchor: "north-west")
  txt(238, 242, [噪声的边际外部成本（MEC）], size: fs(20), weight: "bold", style: "italic", anchor: "north-west")
  txt(215, 312, [市场供给 = MC \ （面向市场生产的 \ 边际私人成本）], size: fs(19), fill: soft, anchor: "north-west")
  txt(210, 382, [市场需求 = WTP \ （消费的边际支付 \ 意愿和能力）], size: fs(19), fill: soft, anchor: "north-west")

  // ============ 右：消费外部成本 ============
  txt(620, 160, [消费的外部成本], size: fs(21), weight: "bold", anchor: "north-west")
  txt(625, 181, [（例如酒吧深夜饮酒的噪声）], size: fs(18), anchor: "north-west")
  ln((765, 200), (765, 440), col: ink, t: 3pt)
  ln((765, 440), (1090, 440), col: ink, t: 3pt)
  pl(((768, 255), (855, 300), (855, 355), (768, 320)), fill: rgb("#d4d4d4"), stroke: none, close: true)
  for k in range(0, 7) { ln((780 + k * 12, 325 - k * 7), (820 + k * 12, 270 - k * 7), col: gray, t: 1.4pt) }
  // Demand、Supply、MSB、MEC
  ln((768, 215), (990, 420), col: ink, t: 3pt)
  ln((765, 430), (990, 245), col: gray, t: 3pt)
  ln((768, 230), (1010, 385), col: ink, t: 3pt, dash: (10pt, 7pt))
  ln((810, 260), (1020, 350), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  ln((745, 310), (858, 310), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((745, 352), (888, 352), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((745, 385), (858, 385), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((855, 300), (855, 440), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((885, 352), (885, 440), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  circle(855, 300, 11, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  dot(885, 352, r: 11, fill: ink)
  txt(745, 280, [P], size: fs(19))
  txt(712, 300, [Q∗ 处的 WTP], size: fs(19))
  txt(733, 345, [P], size: fs(19))
  txt(705, 375, [MC at Q\*], size: fs(19))
  txt(868, 305, [B], size: fs(20), weight: "bold")
  txt(838, 340, [C], size: fs(20), weight: "bold")
  txt(808, 318, [A], size: fs(20), weight: "bold")
  txt(850, 447, [$Q^*$], size: fs(20))
  txt(878, 447, [Q], size: fs(20))
  txt(915, 450, [X 的数量], size: fs(20), anchor: "north-west")
  arr((892, 330), (897, 392), col: ink, t: 2.6pt, scale: 0.45)
  arr((925, 360), (930, 420), col: ink, t: 2.6pt, scale: 0.45)
  txt(845, 240, [供给 = MC], size: fs(20), fill: soft, anchor: "north-west")
  txt(865, 355, [需求 = WTP], size: fs(20), fill: soft, anchor: "north-west")
  txt(920, 370, [噪声的边际外部成本（MEC）], size: fs(20), weight: "bold", style: "italic", anchor: "north-west")
  txt(935, 400, [扣除对他人损害后的消费边际社会收益 \ （MSB=WTP−MEC）], size: fs(19), fill: soft, anchor: "north-west")
})
