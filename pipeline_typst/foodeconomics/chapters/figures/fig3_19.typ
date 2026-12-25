// 图 3.19 生产补贴在有贸易与无贸易市场中的不同影响
// 原图比例按 1168×661 量取；三个小图并排。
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
  txt(25, 14, [政府对生产的干预会移动供给，但可能不影响消费], size: fs(24), anchor: "north-west")
  txt(25, 72, [生产补贴的影响取决于市场结构], size: fs(25), weight: "bold", anchor: "north-west")
  txt(35, 96, [无贸易市场中，供给增加使价格下降、消费上升。 \ 多数产品市场价格由贸易机会决定，因此供给增加 \ 会提高出口或减少进口。], size: fs(24), fill: soft, anchor: "north-west")
  txt(55, 192, [有贸易和无贸易市场中生产补贴与供给移动], size: fs(24), anchor: "north-west")
  txt(95, 218, [非贸易服务], size: fs(24), fill: soft, anchor: "north-west")
  txt(400, 218, [出口产品], size: fs(24), fill: soft, anchor: "north-west")
  txt(760, 218, [进口产品], size: fs(24), fill: soft, anchor: "north-west")

  // ============ 图 1：非贸易服务 ============
  ln((60, 330), (60, 585), col: ink, t: 2.8pt)
  ln((60, 585), (350, 585), col: ink, t: 2.8pt)
  txt(22, 380, [P], size: fs(24))
  txt(22, 416, [$P'$], size: fs(24))
  ln((110, 510), (260, 268), col: soft, t: 3.0pt)                        // S
  ln((110, 530), (260, 310), col: ink, t: 3.0pt, dash: (9pt, 7pt))       // S'
  ln((130, 290), (300, 515), col: ink, t: 3.0pt)                        // D
  ln((55, 390), (185, 390), col: soft, t: 3.2pt)
  ln((55, 425), (195, 425), col: ink, t: 3.2pt)
  ln((165, 390), (165, 585), col: soft, t: 2.2pt, dash: (2pt, 4pt))
  ln((190, 425), (190, 585), col: soft, t: 2.2pt, dash: (2pt, 4pt))
  circle(175, 390, 14, fill: none, stroke: (paint: ink, thickness: 3pt))
  rect(175, 410, 205, 440, stroke: (paint: ink, thickness: 3.4pt))
  txt(250, 262, [S], size: fs(22), fill: soft)
  txt(245, 305, [S'], size: fs(22))
  txt(168, 598, [Q], size: fs(24))
  txt(198, 598, [$Q'$], size: fs(24))

  // ============ 图 2：出口品 ============
  ln((445, 330), (445, 578), col: ink, t: 2.8pt)
  ln((445, 578), (720, 578), col: ink, t: 2.8pt)
  txt(412, 378, [P], size: fs(24))
  ln((500, 520), (635, 310), col: soft, t: 3.0pt)                        // S
  ln((510, 545), (670, 315), col: ink, t: 3.0pt, dash: (9pt, 7pt))        // S'
  ln((535, 305), (600, 540), col: ink, t: 3.0pt)                        // D
  ln((435, 370), (675, 370), col: soft, t: 3.2pt)                       // 世界价格 P
  ln((525, 370), (525, 578), col: soft, t: 2.2pt, dash: (2pt, 4pt))
  ln((625, 370), (625, 578), col: soft, t: 2.2pt, dash: (2pt, 4pt))
  ln((660, 362), (660, 578), col: soft, t: 2.2pt, dash: (2pt, 4pt))
  for p in ((525, 370), (625, 370)) { circle(p.at(0), p.at(1), 14, fill: none, stroke: (paint: ink, thickness: 2.6pt)) }
  rect(642, 344, 674, 376, stroke: (paint: ink, thickness: 3.4pt))
  txt(618, 294, [S], size: fs(22), fill: soft)
  txt(660, 280, [S'], size: fs(22))
  txt(518, 592, [$Q_c$], size: fs(24))
  txt(610, 592, [$Q_p$], size: fs(24))
  txt(652, 592, [$Q_p'$], size: fs(24))

  // ============ 图 3：进口品 ============
  ln((820, 330), (820, 585), col: ink, t: 2.8pt)
  ln((820, 585), (1090, 585), col: ink, t: 2.8pt)
  txt(785, 448, [P], size: fs(24))
  ln((830, 520), (930, 300), col: soft, t: 3.0pt)                        // S
  ln((860, 545), (975, 330), col: ink, t: 3.0pt, dash: (9pt, 7pt))        // S'
  ln((860, 305), (1010, 525), col: ink, t: 3.0pt)                       // D
  ln((810, 460), (1000, 460), col: soft, t: 3.2pt)                      // 世界价格 P
  ln((870, 460), (870, 585), col: soft, t: 2.2pt, dash: (2pt, 4pt))
  ln((920, 452), (920, 585), col: soft, t: 2.2pt, dash: (2pt, 4pt))
  ln((990, 460), (990, 585), col: soft, t: 2.2pt, dash: (2pt, 4pt))
  circle(870, 460, 14, fill: none, stroke: (paint: ink, thickness: 2.6pt))
  circle(990, 460, 14, fill: none, stroke: (paint: ink, thickness: 2.6pt))
  rect(904, 436, 936, 468, stroke: (paint: ink, thickness: 3.4pt))
  txt(920, 292, [S], size: fs(22), fill: soft)
  txt(965, 310, [S'], size: fs(22))
  txt(855, 598, [$Q_p$], size: fs(24))
  txt(902, 598, [$Q_p'$], size: fs(24))
  txt(978, 598, [$Q_c$], size: fs(24))
})
