// 图 3.10 有贸易时供给增加对出口品与进口品市场的影响
// 原图 1164×650；按像素坐标绘制左右两幅市场图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1164
#let H = 650
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题与说明 ----
  txt(22, 14, [与其他地区贸易使需求与供给分离], size: fs(26), anchor: "north-west")
  txt(35, 70, [在有贸易的市场中，供给移动会改变生产和贸易量，但 \ 价格和消费量仍由出口或进口机会决定。], size: fs(24), fill: soft, anchor: "north-west")
  txt(105, 175, [马萨诸塞州食品商品供给增加的影响], size: fs(26), weight: "bold", anchor: "north-west")
  txt(190, 232, [出口产品], size: fs(24), fill: soft, anchor: "north-west")
  txt(590, 232, [进口产品], size: fs(24), fill: soft, anchor: "north-west")

  // ============ 左：出口品（蔓越莓） ============
  txt(120, 290, [价格 \ (\$/kg)], size: fs(24), anchor: "north-west")
  ln((190, 320), (190, 575), col: ink, t: 2.8pt)
  ln((190, 575), (510, 575), col: ink, t: 2.8pt)
  ln((215, 350), (235, 535), col: ink, t: 3.0pt)                          // 需求 D
  ln((255, 550), (385, 370), col: soft, t: 3.0pt)                       // 原供给 S
  ln((265, 575), (420, 370), col: ink, t: 3.2pt, dash: (9pt, 6pt))       // 新供给 S'
  ln((168, 380), (402, 380), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  for x in (228, 380, 410) { ln((x, 380), (x, 575), col: soft, t: 2.0pt, dash: (2pt, 4pt)) }
  for x in (228, 380, 410) { circle(x, 380, 12, fill: none, stroke: (paint: gray, thickness: 2pt)) }
  txt(140, 372, [P], size: fs(24))
  txt(225, 336, [D], size: fs(24))
  txt(378, 352, [S], size: fs(24), fill: soft)
  txt(418, 352, [S'], size: fs(24), fill: soft)
  arr((402, 370), (432, 360), col: ink, t: 2.4pt, scale: 0.45)
  txt(220, 598, [$Q_c$], size: fs(24))
  txt(365, 598, [$Q_p$], size: fs(24))
  txt(408, 598, [$Q_p'$], size: fs(24))
  txt(420, 580, [蔓越莓 \ （磅/年）], size: fs(24), weight: "bold", anchor: "north-west")

  // ============ 右：进口品（苹果） ============
  txt(528, 300, [价格 \ (\$/蒲式耳)], size: fs(24), anchor: "north-west")
  ln((605, 335), (605, 590), col: ink, t: 2.8pt)
  ln((605, 590), (945, 590), col: ink, t: 2.8pt)
  ln((640, 348), (810, 575), col: ink, t: 3.0pt)
  ln((620, 555), (735, 345), col: soft, t: 3.0pt)
  ln((660, 580), (780, 345), col: ink, t: 3.2pt, dash: (9pt, 6pt))
  ln((570, 460), (785, 460), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  for x in (665, 680, 765) { ln((x, 460), (x, 590), col: soft, t: 2.0pt, dash: (2pt, 4pt)) }
  for x in (665, 680, 765) { circle(x, 460, 12, fill: none, stroke: (paint: gray, thickness: 2pt)) }
  txt(565, 452, [P], size: fs(24))
  txt(635, 336, [D], size: fs(24))
  txt(720, 332, [S], size: fs(24), fill: soft)
  txt(755, 322, [S'], size: fs(24), fill: soft)
  txt(642, 612, [$Q_p$], size: fs(24))
  txt(700, 612, [$Q_p'$], size: fs(24))
  txt(760, 612, [$Q_c$], size: fs(24))
  txt(872, 598, [苹果 \ （蒲式耳/年）], size: fs(24), weight: "bold", anchor: "north-west")
  txt(875, 375, [若该地供给占世界其余地区 \ 足够大份额，其供给移动 \ 可能改变贸易价格。], size: fs(24), fill: soft, anchor: "north-west")
})
