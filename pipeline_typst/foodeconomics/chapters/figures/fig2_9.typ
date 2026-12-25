// 图 2.9 收益线：生产者出售部分或全部产品换取其他商品所得的商品集合
// 原图 928×661；按像素坐标绘制 PPF、收益线与说明文字。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 928
#let H = 661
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
  txt(20, 22, [收入线表示生产者通过出售部分或全部产品 \ 换取其他物品所能获得的商品组合], size: fs(22.5), weight: "bold", anchor: "north-west")

  // ---- 坐标轴 ----
  ln((118, 165), (118, 590), col: ink, t: 2.2pt)
  ln((118, 590), (755, 590), col: ink, t: 2.2pt)
  txt(30, 114, [所有其他物品 \ 的数量], size: fs(24), anchor: "north-west")
  txt(630, 615, [X 的数量], size: fs(22))
  txt(66, 312, [$Q_a$], size: fs(22))
  txt(395, 622, [$Q_x$], size: fs(20))
  // 纵轴截距处的空心圆
  circle(118, 215, 10, fill: white, stroke: (paint: ink, thickness: 2.8pt))

  // ---- 生产可能性边界 ----
  curve(((118, 215), (180, 225), (230, 260), (320, 305), (405, 358), (440, 395), (475, 470), (490, 585)), col: ink, t: 2.8pt)

  // ---- 收益线（灰色虚线，经过观测点） ----
  ln((118, 300), (530, 490), col: soft, t: 1.8pt, dash: (8pt, 6pt))
  dot(405, 358, r: 12, fill: bluegray)

  // ---- 两个方向的交易箭头 ----
  arr((395, 338), (230, 185), col: ink, t: 2.8pt, scale: 0.55)
  arr((425, 382), (560, 462), col: ink, t: 2.8pt, scale: 0.55)

  // ---- 说明文字 ----
  txt(185, 122, [朝此方向，他们会 \ 卖掉部分 X， \ 换取更多其他物品], size: fs(19), fill: soft, anchor: "north-west")
  txt(420, 188, [该收入线斜率是用 1 单位 X \ 可换得的其他物品数量（rise/run）], size: fs(19), anchor: "north-west")
  txt(455, 282, [以数量计，该斜率为 −ΔQa/ΔQx \ 以价格计，该斜率为 −Px/Pa], size: fs(19), fill: bluegray, anchor: "north-west")
  txt(520, 462, [朝此方向，他们会 \ 买入更多 X， \ 换取其他物品], size: fs(19), fill: soft, anchor: "north-west")
  txt(134, 398, [每个生产者只有一条 PPF， \ 由其可用资源和技术决定], size: fs(19), fill: soft, anchor: "north-west")
})
