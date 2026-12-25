// 图 3.15 需求弹性相对大小决定餐馆税由谁承担
// 原图比例按 1160×690 量取；左右两幅税收归宿图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1160
#let H = 690
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let blue2 = rgb("#2b5f8e")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题与说明 ----
  txt(25, 12, [市场中弹性较小的一方承担更大税负份额], size: fs(24), anchor: "north-west")
  txt(25, 68, [相对弹性决定谁承担税收], size: fs(24), weight: "bold", anchor: "north-west")
  txt(25, 98, [弹性之和决定数量变化], size: fs(23), anchor: "north-west")
  txt(155, 158, [餐馆税的影响], size: fs(24), weight: "bold", anchor: "north-west")
  txt(155, 196, [（此处以销售额百分比表示，例如 6.5%）], size: fs(22), fill: soft, anchor: "north-west")

  // ============ 左：富有弹性的需求 ============
  txt(155, 228, [弹性需求], size: fs(22), fill: soft, anchor: "north-west")
  ln((155, 265), (155, 565), col: ink, t: 2.8pt)
  ln((155, 565), (500, 565), col: ink, t: 2.8pt)
  txt(48, 326, [$P_c$], size: fs(26))
  txt(132, 398, [P], size: fs(26), fill: soft)
  txt(42, 456, [$P_p$], size: fs(26))
  // 供给、税后供给、需求
  ln((155, 525), (330, 335), col: soft, t: 3.0pt)
  ln((155, 525), (320, 260), col: ink, t: 2.8pt, dash: (10pt, 7pt))
  ln((165, 375), (395, 368), col: soft, t: 3.0pt)
  ln((155, 375), (355, 375), col: ink, t: 2.8pt)
  ln((155, 345), (255, 345), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((155, 450), (250, 450), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((255, 345), (255, 565), col: blue2, t: 2.4pt, dash: (2pt, 4pt))
  ln((320, 385), (320, 565), col: ink, t: 2.8pt)
  // 方块、三角、圆
  rect(241, 331, 270, 360, stroke: (paint: ink, thickness: 3pt))
  pl(((232, 464), (250, 432), (268, 464)), stroke: (paint: ink, thickness: 3pt), close: true)
  circle(320, 382, 15, fill: none, stroke: (paint: ink, thickness: 3pt))
  txt(245, 558, [$Q'$], size: fs(24), fill: blue2)
  txt(310, 558, [Q], size: fs(24), fill: soft)
  txt(308, 330, [S=MC], size: fs(23), fill: soft, anchor: "north-west")
  txt(262, 250, [S' = MC × (1+t)], size: fs(23), fill: soft, anchor: "north-west")
  txt(345, 386, [当买方容易转向别处时， \ 税收对卖方收取价格的影响 \ 大于对买方支付价格的影响], size: fs(22), fill: soft, anchor: "north-west")

  // ============ 右：缺乏弹性的需求 ============
  txt(720, 228, [非弹性需求], size: fs(22), fill: soft, anchor: "north-west")
  ln((715, 265), (715, 565), col: ink, t: 2.8pt)
  ln((715, 565), (1060, 565), col: ink, t: 2.8pt)
  txt(625, 302, [$P_c$], size: fs(26))
  txt(690, 364, [P], size: fs(26), fill: soft)
  txt(625, 414, [$P_p$], size: fs(26))
  ln((715, 525), (845, 300), col: soft, t: 3.0pt)
  ln((715, 525), (885, 265), col: ink, t: 2.8pt, dash: (10pt, 7pt))
  ln((845, 260), (920, 430), col: soft, t: 3.0pt)
  ln((715, 345), (845, 345), col: ink, t: 2.8pt)
  ln((715, 305), (850, 305), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((715, 395), (845, 395), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((850, 305), (850, 565), col: blue2, t: 2.4pt, dash: (2pt, 4pt))
  ln((885, 370), (885, 565), col: ink, t: 2.8pt)
  rect(835, 286, 865, 316, stroke: (paint: ink, thickness: 3pt))
  pl(((835, 412), (850, 380), (865, 412)), stroke: (paint: ink, thickness: 3pt), close: true)
  circle(885, 352, 15, fill: none, stroke: (paint: ink, thickness: 3pt))
  txt(842, 558, [$Q'$], size: fs(24), fill: blue2)
  txt(878, 558, [Q], size: fs(24), fill: soft)
  txt(842, 322, [S=MC], size: fs(23), fill: soft, anchor: "north-west")
  txt(870, 250, [S' = MC × (1 + t)], size: fs(23), fill: soft, anchor: "north-west")
  txt(905, 376, [当买方无法转向别处时， \ 税收对其支付价格的影响 \ 大于对卖方收取价格的影响], size: fs(22), fill: soft, anchor: "north-west")
})
