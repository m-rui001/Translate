// 图 3.14 税收与数量限制：对卖方征税、对买方征税、配额/许可证
// 原图比例按 1150×640 量取；三个小图并排，像素坐标绘制。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1150
#let H = 640
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题与说明 ----
  txt(35, 10, [对于非贸易服务，税收和许可会抬高买方支付价格，使其高于卖方收取价格], size: fs(23), anchor: "north-west")
  txt(35, 58, [弹性决定价格和数量变化的幅度], size: fs(24), weight: "bold", anchor: "north-west")
  txt(35, 90, [这些图展示三种干预，最终价格和销售量都相同], size: fs(22), fill: soft, anchor: "north-west")
  txt(35, 114, [对卖方或买方征税会使消费者支付 Pc，而卖方收到 Pp。], size: fs(22), fill: soft, anchor: "north-west")
  txt(35, 140, [对于非贸易服务，售出量与购买量相等，均衡位于 Q’。], size: fs(22), fill: soft, anchor: "north-west")
  txt(35, 165, [将数量限制在 Q’ 的政策会产生相同价格，并为许可证持有者创造租金。], size: fs(22), fill: soft, anchor: "north-west")

  // ============ 图 1：对卖方征税 ============
  txt(100, 244, [向卖方征税], size: fs(23), anchor: "north-west")
  txt(32, 266, [价格 \ (\$/餐)], size: fs(21), anchor: "north-west")
  txt(255, 572, [数量 \ （餐数）], size: fs(21), anchor: "north-west")
  ln((110, 300), (110, 560), col: ink, t: 2.8pt)
  ln((110, 560), (325, 560), col: ink, t: 2.8pt)
  ln((110, 510), (320, 315), col: soft, t: 3.0pt)                        // S=MC
  ln((145, 295), (325, 250), col: soft, t: 3.0pt, dash: (10pt, 7pt))      // S'=MC+t
  ln((155, 340), (320, 495), col: soft, t: 3.0pt)                        // D=WTP
  ln((110, 358), (238, 358), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((110, 435), (238, 435), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((238, 358), (238, 560), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  for p in ((195, 358), (238, 435)) { circle(p.at(0), p.at(1), 12, fill: none, stroke: (paint: ink, thickness: 2pt)) }
  txt(75, 348, [$P_c$], size: fs(22), fill: soft)
  txt(75, 425, [$P_p$], size: fs(22), fill: soft)
  ln((112, 362), (112, 431), col: ink, t: 3.0pt)
  arr((112, 390), (112, 364), col: ink, t: 3.0pt, scale: 0.45)
  arr((112, 405), (112, 431), col: ink, t: 3.0pt, scale: 0.45)
  txt(35, 372, [支付 \ 税收], size: fs(20), weight: "bold", anchor: "north-west")
  txt(200, 266, [S' = MC+t], size: fs(21), weight: "bold", anchor: "north-west")
  txt(275, 342, [S=MC], size: fs(21), fill: soft, anchor: "north-west")
  txt(272, 466, [D=WTP], size: fs(21), fill: soft, anchor: "north-west")
  txt(232, 566, [$Q'$], size: fs(21), fill: soft)

  // ============ 图 2：对买方征税 ============
  txt(455, 244, [向买方征税], size: fs(23), anchor: "north-west")
  txt(385, 266, [价格 \ (\$/餐)], size: fs(21), anchor: "north-west")
  txt(610, 572, [数量 \ （餐数）], size: fs(21), anchor: "north-west")
  ln((465, 300), (465, 560), col: ink, t: 2.8pt)
  ln((465, 560), (680, 560), col: ink, t: 2.8pt)
  ln((465, 510), (675, 315), col: soft, t: 3.0pt)
  ln((510, 340), (675, 495), col: soft, t: 3.0pt)
  ln((500, 390), (630, 480), col: soft, t: 3.0pt, dash: (7pt, 5pt))
  ln((465, 358), (588, 358), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((465, 435), (588, 435), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((588, 358), (588, 560), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  for p in ((548, 358), (588, 435)) { circle(p.at(0), p.at(1), 12, fill: none, stroke: (paint: ink, thickness: 2pt)) }
  txt(425, 348, [$P_c$], size: fs(22), fill: soft)
  txt(425, 425, [$P_p$], size: fs(22), fill: soft)
  ln((467, 362), (467, 431), col: ink, t: 3.0pt)
  arr((467, 390), (467, 364), col: ink, t: 3.0pt, scale: 0.45)
  arr((467, 405), (467, 431), col: ink, t: 3.0pt, scale: 0.45)
  txt(390, 372, [支付 \ 税收], size: fs(20), weight: "bold", anchor: "north-west")
  txt(620, 334, [S=MC], size: fs(21), fill: soft, anchor: "north-west")
  txt(630, 468, [D=WTP], size: fs(21), fill: soft, anchor: "north-west")
  txt(620, 520, [D'=WTP−t], size: fs(21), fill: soft, anchor: "north-west")
  txt(582, 566, [$Q'$], size: fs(21), fill: soft)

  // ============ 图 3：配额/许可证 ============
  txt(840, 244, [配额或许可证], size: fs(23), anchor: "north-west")
  txt(748, 266, [价格 \ (\$/餐)], size: fs(21), anchor: "north-west")
  txt(975, 572, [数量 \ （餐数）], size: fs(21), anchor: "north-west")
  ln((830, 300), (830, 560), col: ink, t: 2.8pt)
  ln((830, 560), (1045, 560), col: ink, t: 2.8pt)
  ln((830, 510), (1035, 315), col: soft, t: 3.0pt)
  ln((875, 340), (1040, 495), col: soft, t: 3.0pt)
  ln((940, 318), (940, 560), col: ink, t: 2.6pt)
  ln((965, 318), (965, 560), col: soft, t: 2.4pt)
  ln((830, 358), (940, 358), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((830, 435), (940, 435), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  for p in ((940, 358), (940, 435)) { circle(p.at(0), p.at(1), 12, fill: none, stroke: (paint: ink, thickness: 2pt)) }
  txt(795, 348, [$P_c$], size: fs(22), fill: soft)
  txt(795, 425, [$P_p$], size: fs(22), fill: soft)
  ln((832, 362), (832, 431), col: ink, t: 3.0pt)
  arr((832, 390), (832, 364), col: ink, t: 3.0pt, scale: 0.45)
  arr((832, 405), (832, 431), col: ink, t: 3.0pt, scale: 0.45)
  txt(755, 366, [配额租金 \ （许可证价值）], size: fs(20), weight: "bold", anchor: "north-west")
  txt(995, 334, [S=MC], size: fs(21), fill: soft, anchor: "north-west")
  txt(1000, 466, [D=WTP], size: fs(21), fill: soft, anchor: "north-west")
  txt(935, 566, [$Q'$], size: fs(21), fill: soft)
  arr((1000, 290), (975, 318), col: ink, t: 2.6pt, scale: 0.5)
  txt(1010, 256, [允许的 \ 最大 \ 数量], size: fs(20), weight: "bold", anchor: "north-west")
})
