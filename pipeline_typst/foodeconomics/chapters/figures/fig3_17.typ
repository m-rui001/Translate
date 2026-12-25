// 图 3.17 进口关税与进口配额对国内价格、生产与消费的影响
// 原图比例按 1168×661 量取；左右两幅小图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1168
#let H = 661
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题与说明 ----
  txt(25, 14, [政府常限制国际贸易，在进口品过境时征税], size: fs(26), anchor: "north-west")
  txt(65, 76, [进口限制可以是关税或配额], size: fs(26), weight: "bold", anchor: "north-west")
  txt(85, 152, [关税或配额使国内消费者支付、生产者收取的价格 \ 上升，高于与世界其他地区的贸易价格。], size: fs(26), fill: soft, anchor: "north-west")

  // ============ 左：进口关税 ============
  txt(195, 252, [进口税或关税], size: fs(24), fill: soft, anchor: "north-west")
  ln((155, 310), (155, 598), col: ink, t: 2.8pt)
  ln((155, 598), (510, 598), col: ink, t: 2.8pt)
  txt(106, 348, [$P'$], size: fs(26))
  txt(118, 432, [P], size: fs(26), fill: soft)
  arr((110, 382), (110, 356), col: ink, t: 2.6pt, scale: 0.45)
  txt(80, 364, [$t$], size: fs(24))
  ln((315, 312), (185, 520), col: soft, t: 3.0pt)                       // 国内需求 D
  ln((195, 520), (378, 312), col: soft, t: 3.0pt)                       // 国内供给 S
  ln((145, 360), (450, 360), col: ink, t: 3.2pt, dash: (9pt, 7pt))       // P'
  ln((145, 445), (490, 445), col: soft, t: 3.2pt)                       // 世界价格 P
  ln((238, 445), (238, 598), col: ink, t: 2.8pt)
  ln((270, 360), (270, 598), col: ink, t: 2.8pt)
  ln((375, 360), (375, 598), col: ink, t: 2.8pt)
  ln((410, 445), (410, 598), col: ink, t: 2.8pt)
  for p in ((270, 354), (375, 354)) { rect(p.at(0) - 15, p.at(1) - 15, p.at(0) + 15, p.at(1) + 15, stroke: (paint: ink, thickness: 3pt)) }
  for p in ((238, 442), (410, 442)) { circle(p.at(0), p.at(1), 14, fill: none, stroke: (paint: ink, thickness: 3pt)) }
  curve(((238, 430), (238, 390), (252, 368), (270, 358)), col: soft, t: 3.0pt)
  curve(((410, 430), (410, 390), (396, 368), (378, 358)), col: soft, t: 3.0pt)
  txt(312, 300, [D], size: fs(22), fill: soft)
  txt(342, 300, [S], size: fs(22), fill: soft)
  txt(222, 610, [$Q_p$], size: fs(26), fill: soft)
  txt(270, 610, [$Q_p'$], size: fs(26))
  txt(365, 610, [$Q_c'$], size: fs(26))
  txt(410, 610, [$Q_c$], size: fs(26), fill: soft)

  // ============ 右：进口配额 ============
  txt(735, 252, [进口配额或许可证], size: fs(24), fill: soft, anchor: "north-west")
  ln((765, 310), (765, 598), col: ink, t: 2.8pt)
  ln((765, 598), (1105, 598), col: ink, t: 2.8pt)
  txt(708, 348, [$P'$], size: fs(26))
  txt(725, 432, [P], size: fs(26), fill: soft)
  txt(625, 412, [配额 \ 租金], size: fs(22), fill: soft, anchor: "north-west")
  arr((742, 368), (742, 438), col: soft, t: 2.8pt, scale: 0.45, both: true)
  ln((930, 315), (802, 518), col: soft, t: 3.0pt)
  ln((800, 518), (970, 312), col: soft, t: 3.0pt)
  ln((915, 520), (1075, 312), col: ink, t: 3.0pt, dash: (9pt, 7pt))
  ln((755, 360), (1058, 360), col: ink, t: 3.2pt, dash: (2pt, 4pt))
  ln((755, 445), (1075, 445), col: soft, t: 3.2pt)
  arr((955, 345), (1040, 345), col: ink, t: 2.6pt, scale: 0.45)
  txt(995, 320, [$q$], size: fs(24))
  txt(1050, 292, [$S'=S+q$], size: fs(24))
  ln((838, 445), (838, 598), col: ink, t: 2.8pt)
  ln((880, 360), (880, 598), col: ink, t: 2.8pt)
  ln((990, 360), (990, 598), col: ink, t: 2.8pt)
  ln((1038, 445), (1038, 598), col: ink, t: 2.8pt)
  for p in ((880, 354), (990, 354)) { rect(p.at(0) - 15, p.at(1) - 15, p.at(0) + 15, p.at(1) + 15, stroke: (paint: ink, thickness: 3pt)) }
  for p in ((838, 442), (1038, 442)) { circle(p.at(0), p.at(1), 14, fill: none, stroke: (paint: ink, thickness: 3pt)) }
  curve(((838, 430), (838, 390), (852, 368), (870, 358)), col: soft, t: 3.0pt)
  curve(((1038, 430), (1038, 390), (1024, 368), (1004, 358)), col: soft, t: 3.0pt)
  txt(895, 300, [D], size: fs(22), fill: soft)
  txt(935, 300, [S], size: fs(22), fill: soft)
  txt(825, 610, [$Q_p$], size: fs(26), fill: soft)
  txt(868, 610, [$Q_p'$], size: fs(26))
  txt(978, 610, [$Q_c'$], size: fs(26))
  txt(1022, 610, [$Q_c$], size: fs(26), fill: soft)
})
