// 图 3.18 出口税与出口配额使市场走向自给自足
// 原图比例按 1168×664 量取；左右两幅小图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1168
#let H = 664
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题与说明 ----
  txt(45, 14, [一些政府向农产品出口征税以降低国内价格], size: fs(25), anchor: "north-west")
  txt(15, 72, [出口限制推动向自给自足转变], size: fs(26), weight: "bold", anchor: "north-west")
  txt(65, 148, [出口税或配额使国内消费者支付、生产者收取的价格 \ 下降，低于与世界其他地区的贸易价格。], size: fs(25), fill: soft, anchor: "north-west")

  // ============ 左：出口税 ============
  txt(255, 250, [出口税或征费], size: fs(24), fill: soft, anchor: "north-west")
  ln((205, 310), (205, 588), col: ink, t: 2.8pt)
  ln((205, 588), (560, 588), col: ink, t: 2.8pt)
  txt(158, 332, [P], size: fs(26), fill: soft)
  txt(128, 386, [$P'$], size: fs(26))
  txt(50, 366, [$t$], size: fs(24))
  arr((128, 382), (128, 408), col: ink, t: 2.6pt, scale: 0.45)
  ln((280, 312), (485, 520), col: ink, t: 3.0pt)                       // 国内需求 D
  ln((215, 500), (545, 312), col: ink, t: 3.0pt)                        // 国内供给 S
  ln((200, 345), (540, 345), col: soft, t: 3.2pt)                       // 世界价格 P
  ln((200, 375), (540, 375), col: ink, t: 3.2pt, dash: (9pt, 7pt))      // P'
  ln((295, 345), (295, 588), col: ink, t: 2.8pt)
  ln((340, 375), (340, 588), col: ink, t: 2.8pt)
  ln((430, 375), (430, 588), col: ink, t: 2.8pt)
  ln((500, 345), (500, 588), col: ink, t: 2.8pt)
  for p in ((295, 342), (500, 342)) { circle(p.at(0), p.at(1), 14, fill: none, stroke: (paint: ink, thickness: 3pt)) }
  for p in ((340, 375), (430, 375)) { rect(p.at(0) - 15, p.at(1) - 15, p.at(0) + 15, p.at(1) + 15, stroke: (paint: ink, thickness: 3pt)) }
  curve(((300, 328), (305, 340), (320, 358), (340, 366)), col: soft, t: 3.0pt)
  curve(((492, 328), (480, 342), (458, 356), (430, 366)), col: soft, t: 3.0pt)
  txt(270, 600, [$Q_c$], size: fs(26), fill: soft)
  txt(320, 600, [$Q_c'$], size: fs(26))
  txt(415, 600, [$Q_p'$], size: fs(26))
  txt(488, 600, [$Q_p$], size: fs(26), fill: soft)

  // ============ 右：出口配额 ============
  txt(855, 250, [出口配额或许可证], size: fs(24), fill: soft, anchor: "north-west")
  ln((790, 310), (790, 588), col: ink, t: 2.8pt)
  ln((790, 588), (1140, 588), col: ink, t: 2.8pt)
  txt(742, 332, [P], size: fs(26), fill: soft)
  txt(718, 388, [$P'$], size: fs(26))
  txt(690, 362, [配额 \ 租金], size: fs(22), fill: soft, anchor: "north-west")
  arr((770, 350), (770, 395), col: soft, t: 2.8pt, scale: 0.45, both: true)
  ln((855, 312), (1035, 520), col: ink, t: 3.0pt)
  ln((805, 500), (1100, 312), col: ink, t: 3.0pt)
  ln((805, 438), (1015, 290), col: ink, t: 3.0pt, dash: (9pt, 7pt))
  ln((780, 350), (1080, 350), col: soft, t: 3.2pt)
  ln((780, 395), (1005, 395), col: ink, t: 3.2pt, dash: (2pt, 4pt))
  arr((1000, 302), (930, 302), col: ink, t: 2.6pt, scale: 0.45)
  txt(1010, 270, [$S'=S - q$], size: fs(24), weight: "bold")
  txt(1060, 300, [S], size: fs(22), fill: soft)
  ln((845, 348), (845, 588), col: ink, t: 2.8pt)
  ln((870, 395), (870, 588), col: ink, t: 2.8pt)
  ln((980, 395), (980, 588), col: ink, t: 2.8pt)
  ln((1065, 348), (1065, 588), col: ink, t: 2.8pt)
  for p in ((845, 346), (1065, 346)) { circle(p.at(0), p.at(1), 14, fill: none, stroke: (paint: ink, thickness: 3pt)) }
  for p in ((870, 395), (980, 395)) { rect(p.at(0) - 15, p.at(1) - 15, p.at(0) + 15, p.at(1) + 15, stroke: (paint: ink, thickness: 3pt)) }
  curve(((850, 332), (852, 350), (860, 378), (872, 388)), col: soft, t: 3.0pt)
  curve(((1058, 332), (1045, 355), (1010, 382), (985, 388)), col: soft, t: 3.0pt)
  txt(828, 600, [$Q_c$], size: fs(26), fill: soft)
  txt(868, 600, [$Q_c'$], size: fs(26))
  txt(965, 600, [$Q_p'$], size: fs(26))
  txt(1052, 600, [$Q_p$], size: fs(26), fill: soft)
})
