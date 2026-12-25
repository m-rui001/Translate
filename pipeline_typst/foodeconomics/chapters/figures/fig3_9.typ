// 图 3.9 有贸易时需求增加对出口品与进口品市场的影响
// 原图 1164×699；按像素坐标绘制左右两幅市场图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1164
#let H = 699
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题与说明 ----
  txt(20, 14, [均衡对变化的反应取决于市场结构], size: fs(27), anchor: "north-west")
  txt(35, 70, [在有贸易的市场中，需求移动会改变消费和贸易量，但 \ 价格和产量仍由出口或进口机会决定。], size: fs(24), fill: soft, anchor: "north-west")
  txt(115, 186, [马萨诸塞州食品商品需求增加的影响], size: fs(26), weight: "bold", anchor: "north-west")
  txt(200, 246, [出口产品], size: fs(24), fill: soft, anchor: "north-west")
  txt(605, 246, [进口产品], size: fs(24), fill: soft, anchor: "north-west")

  // ============ 左：出口品（蔓越莓） ============
  txt(130, 300, [价格 \ (\$/kg)], size: fs(24), anchor: "north-west")
  ln((205, 325), (205, 580), col: ink, t: 2.8pt)
  ln((205, 580), (525, 580), col: ink, t: 2.8pt)
  // 需求 D、需求增加 D'（虚线）、供给 S（灰）
  ln((230, 345), (305, 570), col: ink, t: 3.0pt)
  ln((260, 355), (325, 570), col: ink, t: 3.2pt, dash: (9pt, 6pt))
  ln((260, 555), (410, 370), col: soft, t: 3.0pt)
  // 世界价格水平与垂直投影
  ln((185, 378), (402, 378), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  for x in (238, 270, 400) { ln((x, 378), (x, 580), col: soft, t: 2.0pt, dash: (2pt, 4pt)) }
  for x in (238, 270, 400) { circle(x, 378, 12, fill: none, stroke: (paint: gray, thickness: 2pt)) }
  txt(163, 368, [P], size: fs(24))
  txt(222, 340, [D], size: fs(24))
  txt(265, 340, [D'], size: fs(24))
  txt(395, 345, [S], size: fs(24), fill: soft)
  arr((268, 368), (300, 352), col: ink, t: 2.4pt, scale: 0.45)
  txt(236, 602, [$Q_c$], size: fs(24))
  txt(282, 602, [$Q_c'$], size: fs(24))
  txt(392, 602, [$Q_p$], size: fs(24))
  txt(430, 584, [蔓越莓 \ （磅/年）], size: fs(24), weight: "bold", anchor: "north-west")

  // ============ 右：进口品（苹果） ============
  txt(555, 308, [价格 \ (\$/蒲式耳)], size: fs(24), anchor: "north-west")
  ln((628, 330), (628, 585), col: ink, t: 2.8pt)
  ln((628, 585), (955, 585), col: ink, t: 2.8pt)
  ln((668, 345), (835, 570), col: ink, t: 3.0pt)
  ln((700, 345), (890, 570), col: ink, t: 3.2pt, dash: (9pt, 6pt))
  ln((630, 555), (750, 345), col: soft, t: 3.0pt)
  ln((600, 460), (830, 460), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  for x in (685, 790, 825) { ln((x, 460), (x, 585), col: soft, t: 2.0pt, dash: (2pt, 4pt)) }
  for x in (685, 790, 825) { circle(x, 460, 12, fill: none, stroke: (paint: gray, thickness: 2pt)) }
  txt(588, 450, [P], size: fs(24))
  txt(665, 335, [D], size: fs(24))
  txt(700, 335, [D'], size: fs(24))
  txt(750, 330, [S], size: fs(24), fill: soft)
  txt(650, 608, [$Q_p$], size: fs(24))
  txt(788, 608, [$Q_c$], size: fs(24))
  txt(832, 608, [$Q_c'$], size: fs(24))
  txt(878, 590, [苹果 \ （蒲式耳/年）], size: fs(24), weight: "bold", anchor: "north-west")
  txt(880, 380, [改变贸易价格会沿供给和需求曲线 \ 同时改变生产与消费。], size: fs(24), fill: soft, anchor: "north-west")
})
