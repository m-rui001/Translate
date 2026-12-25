// 图 3.13 收入—消费（“恩格尔”）曲线与商品收入弹性分类
// 原图比例按 1170×648 量取；按像素坐标绘制曲线与说明。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1170
#let H = 648
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(275, 14, [收入—消费（“恩格尔”）曲线], size: fs(29), weight: "bold", anchor: "north-west")

  // ---- 坐标轴与轴标题 ----
  txt(15, 86, [各食品和饮料 \ 类别的支出 \ （\$/人/年）], size: fs(24), anchor: "north-west")
  txt(805, 574, [收入（\$/人/年）], size: fs(26))
  ln((295, 150), (295, 520), col: ink, t: 2.4pt, dash: (12pt, 10pt))
  ln((295, 520), (970, 520), col: ink, t: 2.8pt)
  for (x, t) in ((340, "A"), (390, "B"), (487, "C"), (620, "D"), (775, "E")) { txt(x, 532, t, size: fs(24)) }

  // ---- 上层曲线：食品类别 1 ----
  curve(((340, 520), (358, 470), (390, 438), (440, 378), (487, 324), (555, 250), (620, 195), (700, 165), (775, 142), (860, 122), (940, 108)), col: ink, t: 3.0pt)
  // D 点附近两条曲线的双点
  dot(620, 195, r: 11, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  dot(626, 201, r: 11, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  dot(775, 142, r: 11, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  dot(390, 438, r: 11, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  dot(487, 324, r: 11, fill: white, stroke: (paint: ink, thickness: 2.6pt))

  // ---- 下层曲线：食品类别 2 ----
  curve(((340, 520), (355, 488), (390, 472), (430, 448), (476, 425), (540, 398), (622, 381)), col: ink, t: 3.0pt)
  dot(390, 472, r: 11, fill: rgb("#5a5a5a"))
  dot(476, 425, r: 11, fill: rgb("#5a5a5a"))
  dot(622, 381, r: 11, fill: rgb("#5a5a5a"))
  // D 至 E 为水平点线，E 之后为下降虚线
  ln((622, 381), (765, 383), col: ink, t: 2.8pt, dash: (2pt, 5pt))
  dot(765, 383, r: 11, fill: rgb("#5a5a5a"))
  curve(((765, 383), (830, 402), (885, 420), (935, 440)), col: ink, t: 2.8pt, dash: (9pt, 7pt))
  dot(340, 520, r: 12, fill: ink)

  // ---- 分类名称 ----
  txt(800, 76, [食品类别 1（例如鱼）], size: fs(24), anchor: "north-west")
  txt(845, 382, [食品类别 2（例如大米）], size: fs(24), anchor: "north-west")

  // ---- 说明文字 ----
  txt(195, 192, [“单位弹性”商品的 e = 1， \ 因此收入变化时其支出份额不变], size: fs(21), fill: soft, anchor: "north-west")
  txt(95, 358, [“奢侈品”的 e \> 1， \ 因此收入上升时 \ 其支出份额上升], size: fs(21), fill: soft, anchor: "north-west")
  txt(675, 182, [“正常商品”的 0 \< e \< 1， \ 因此收入上升时其支出份额下降， \ 但支出水平继续增加], size: fs(21), fill: soft, anchor: "north-west")
  txt(640, 316, [“完全无弹性”商品的 e = 0， \ 因此收入上升时其支出水平不变], size: fs(21), fill: soft, anchor: "north-west")
  txt(750, 462, [“低档”商品的 e \< 0， \ 因此收入上升时其支出水平下降], size: fs(21), fill: soft, anchor: "north-west")
})
