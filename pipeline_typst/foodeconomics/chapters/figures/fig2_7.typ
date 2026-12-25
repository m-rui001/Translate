// 图 2.7 人们对 X 价格上涨的反应：替代效应与收入效应（原图左右有裁切）
// 原图 656×570；按像素坐标绘制预算线与无差异曲线。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 656
#let H = 570
#let wcm = 13.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let bluegray = rgb("#4b5d6b")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部被裁切的纵轴文字与标题 ----
  txt(0, 10, [of], size: fs(20), anchor: "north-west")
  txt(55, 16, [例如：人们会如何响应 X 的价格上涨？], size: fs(18), weight: "bold", anchor: "north-west")

  // ---- 坐标轴 ----
  ln((17, 75), (17, 528), col: ink, t: 1.4pt)
  ln((17, 528), (560, 528), col: ink, t: 1.4pt)
  txt(365, 540, [X 的数量], size: fs(22))

  // ---- 原预算线、新预算线与补偿收入虚线 ----
  ln((17, 75), (500, 528), col: ink, t: 2.6pt)
  ln((17, 75), (275, 528), col: ink, t: 2.6pt, dash: (2pt, 4pt))
  ln((142, 78), (420, 365), col: soft, t: 1.8pt, dash: (8pt, 6pt))
  ln((88, 300), (165, 410), col: soft, t: 1.8pt, dash: (8pt, 6pt))

  // ---- 无差异曲线 ----
  curve(((175, 150), (178, 185), (215, 210), (225, 260), (250, 310), (340, 335), (430, 366)), col: ink, t: 3.0pt)
  curve(((250, 310), (320, 340), (380, 360)), col: ink, t: 2.6pt)
  curve(((165, 355), (195, 385), (230, 380)), col: soft, t: 2.6pt)

  // ---- 观测点与假想点 ----
  circle(190, 225, 10, fill: white, stroke: (paint: soft, thickness: 3pt))
  dot(250, 310, r: 10, fill: bluegray)
  dot(165, 355, r: 9, fill: soft)
  circle(195, 385, 10, fill: white, stroke: (paint: soft, thickness: 3pt))

  // ---- 注释 ----
  txt(190, 170, [假设的较高价格纯替代效应 \ （若福利不变）], size: fs(17), fill: soft, anchor: "north-west")
  txt(45, 360, [价格上升，预算线 \ 更陡且更低 \ => 消费更少、 \ 福利更低], size: fs(17.5), anchor: "north-west")
  txt(245, 400, [假设的较高价格纯收入效应 \ （无替代效应）], size: fs(17), fill: soft, anchor: "north-west")
})
