// 图 2.15 总产出、平均产出与边际产出
// 原图 692×445；按像素坐标绘制投入—产出曲线、平均产出虚线与公式说明。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 692
#let H = 445
#let wcm = 13.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let shade = rgb("#d4d4d4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  ln((100, 22), (100, 370), col: ink, t: 2.6pt)
  ln((100, 370), (555, 370), col: ink, t: 2.6pt)
  txt(62, 54, [总产出 \ = $Q_o$], size: fs(20), anchor: "north-west")
  txt(50, 122, [（例如水果 kg/年）], size: fs(19), fill: soft, anchor: "north-west")
  txt(422, 382, [总投入 = $Q_i$  （例如劳动小时/年）], size: fs(20), anchor: "north-west")

  // ---- 平均产出虚线（从原点出发的射线） ----
  ln((95, 372), (362, 110), col: soft, t: 2.0pt, dash: (2pt, 4pt))
  ln((104, 110), (360, 110), col: soft, t: 2.0pt, dash: (6pt, 4pt))
  txt(135, 20, [单位投入的 \ 平均产量 \ = $Q_o / Q_i$], size: fs(18), fill: soft, anchor: "north-west")

  // ---- 边际产出的直角三角区域（灰底） ----
  rect(302, 58, 368, 110, fill: shade)
  txt(312, 22, [单位投入的 \ 边际产量 \ = $Delta Q_o / Delta Q_i$], size: fs(20), anchor: "north-west")

  // ---- 投入—产出曲线 ----
  curve(((102, 372), (180, 370), (230, 364), (260, 340), (285, 292), (305, 235), (335, 165), (358, 132), (362, 113), (400, 95), (450, 88), (510, 89), (552, 90)), col: ink, t: 2.8pt)
  // 经过切点的边际产出切线段
  ln((328, 142), (405, 99), col: ink, t: 2.4pt)
  dot(362, 113, r: 10, fill: ink)

  // ---- 右侧公式说明 ----
  txt(400, 112, [Producers will move along the \ IRC to the highest profit level, \ where the IRC’s slope is: \ $Delta Q_o / Delta Q_i = P_i / P_o$ \ and therefore: \ $P_o times Delta Q_o = P_i times Delta Q_i$ \ Units of measure cancel: \ \$/kg × kg = \$/hr × hr \ So value of marginal \ product=marginal cost], size: fs(20), fill: soft, anchor: "north-west")
})
