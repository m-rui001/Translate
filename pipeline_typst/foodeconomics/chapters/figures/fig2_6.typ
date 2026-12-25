// 图 2.6 购买 X 商品的人选择了不同数量
// 原图 927×716；同一价格下不同人的切点、L 形无差异曲线与预算线。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 927
#let H = 716
#let wcm = 15.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let bluegray = rgb("#4b5d6b")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(27, 16, [购买 X 商品的人选择了不同数量], size: fs(26), weight: "bold", anchor: "north-west")

  // ---- 坐标轴 ----
  ln((155, 120), (155, 646), col: ink, t: 2.2pt)
  ln((155, 646), (795, 646), col: ink, t: 2.2pt)
  txt(24, 130, [所有其他物品 \ 的数量], size: fs(22), anchor: "north-west")
  txt(620, 672, [X 的数量], size: fs(22))

  // ---- 预算线（不同人的价格/收入） ----
  ln((155, 120), (690, 646), col: ink, t: 2.6pt)
  ln((155, 255), (520, 646), col: ink, t: 2.2pt, dash: (9pt, 6pt))
  ln((155, 390), (385, 646), col: ink, t: 2.2pt, dash: (2pt, 4pt))

  // ---- 各人无差异曲线的切点（空心圆、灰点、蓝灰实心） ----
  for p in ((230, 198), (230, 330), (335, 450), (450, 558), (230, 470), (285, 535), (350, 590)) {
    circle(p.at(0), p.at(1), 10, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  }
  dot(435, 400, r: 12, fill: bluegray)
  for p in ((335, 450),) { dot(p.at(0), p.at(1), r: 9, fill: soft) }

  // ---- 细灰色无差异曲线与虚线构造 ----
  curve(((195, 125), (230, 198), (272, 225), (350, 232)), col: rgb("#c9c9c9"), t: 1.8pt)
  curve(((198, 138), (226, 185), (258, 208), (345, 219)), col: rgb("#c9c9c9"), t: 1.4pt)
  curve(((205, 255), (230, 330), (268, 345), (310, 330)), col: rgb("#c9c9c9"), t: 1.6pt)
  curve(((205, 430), (230, 470), (258, 480), (300, 470)), col: rgb("#c9c9c9"), t: 1.6pt)
  curve(((268, 508), (285, 535), (318, 540), (348, 528)), col: rgb("#c9c9c9"), t: 1.6pt)
  curve(((318, 572), (350, 590), (380, 598), (405, 592)), col: rgb("#c9c9c9"), t: 1.6pt)

  // ---- 黑色 L 形与平滑无差异曲线（关键观测点） ----
  curve(((345, 245), (360, 300), (400, 355), (435, 400), (530, 460), (600, 490)), col: ink, t: 3.0pt)
  curve(((435, 400), (500, 435), (560, 452), (605, 462)), col: ink, t: 2.6pt)
  // 右下方 L 形曲线（用折线近似直角）
  pl(((455, 488), (455, 558), (530, 558)), stroke: (paint: rgb("#b8b8b8"), thickness: 2.0pt))
  pl(((455, 500), (468, 558)), stroke: (paint: rgb("#b8b8b8"), thickness: 1.6pt))
  // 各空心圆附近的 L 形虚线
  for p in ((230, 330), (335, 450), (450, 558), (230, 470), (285, 535), (350, 590)) {
    pl(((p.at(0) - 8, p.at(1) - 45), (p.at(0) - 8, p.at(1)), (p.at(0) + 50, p.at(1))), stroke: (paint: rgb("#a8a8a8"), thickness: 1.8pt), dash: (2pt, 4pt))
  }

  // ---- 顶部说明 ----
  txt(240, 104, [在按给定价格购买的人中，每增加一单位 \ 必须值相同数量的其他物品], size: fs(22), anchor: "north-west")
  txt(395, 195, [每个人的购买量不同， \ 但每位买者都买到其无差异曲线斜率 \ 等于支付价格为止], size: fs(22), anchor: "north-west")
  txt(490, 336, [每个人的无差异曲线形状 \ 反映其在 X 与其他物品之间 \ 的替代意愿], size: fs(20), fill: bluegray, anchor: "north-west")
  txt(600, 515, [L 形无差异曲线 \ => 替代很少], size: fs(20), fill: soft, anchor: "north-west")
})
