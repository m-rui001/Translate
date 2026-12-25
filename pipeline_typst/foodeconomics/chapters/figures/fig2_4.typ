// 图 2.4 观测选择位于预算线上、每人能达到的最高无差异曲线（右侧截图裁切）
// 原图 552×501；按像素坐标绘制预算线、无差异曲线与文字。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 552
#let H = 501
#let wcm = 13.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题（顶部略被裁切） ----
  txt(22, -3, [观测选择沿预算线分布，位于 \ 每个人可达到的最高无差异曲线上], size: fs(18), weight: "bold", anchor: "north-west")

  // ---- 坐标轴 ----
  ln((88, 85), (88, 450), col: ink, t: 2.0pt)
  ln((88, 450), (442, 450), col: ink, t: 2.0pt)
  txt(25, 62, [所有其他物品 \ 的数量], size: fs(17), anchor: "north-west")
  txt(310, 468, [X 的数量], size: fs(17))

  // ---- 预算线：绕纵轴截距旋转 ----
  ln((88, 155), (355, 450), col: ink, t: 2.2pt)
  ln((88, 155), (210, 450), col: soft, t: 2.2pt)
  ln((88, 155), (243, 462), col: soft, t: 1.8pt, dash: (7pt, 5pt))

  // ---- 预算线旋转说明与箭头 ----
  arr((150, 118), (92, 156), col: ink, t: 2.0pt, scale: 0.55)
  txt(162, 46, [X 商品价格变化不改变 \ 可负担的其他物品数量， \ 因此预算线绕此点旋转。], size: fs(16.5), anchor: "north-west")
  txt(200, 130, [平行预算线表示 \ 相同价格下不同收入水平], size: fs(16), fill: soft, anchor: "north-west")
  txt(340, 186, [更高福利水平 \ 仅在较低价格或], size: fs(16), fill: soft, anchor: "north-west")

  // ---- 虚线构造线 ----
  ln((230, 130), (270, 150), col: ink, t: 2.4pt, dash: (5pt, 4pt))
  ln((270, 150), (350, 260), col: ink, t: 2.4pt, dash: (5pt, 4pt))
  ln((325, 210), (305, 425), col: ink, t: 2.4pt, dash: (5pt, 4pt))
  ln((150, 140), (390, 255), col: soft, t: 2.2pt, dash: (2pt, 4pt))

  // ---- 黑色无差异曲线：经过观测点 ----
  curve(((88, 155), (118, 112), (165, 95), (205, 112), (230, 165), (222, 225), (220, 298), (265, 310), (322, 320)), col: ink, t: 2.6pt)
  // 灰色无差异曲线：经过较穷者的观测点 ----
  curve(((110, 365), (132, 330), (160, 318), (180, 340), (190, 372), (225, 405), (262, 418)), col: soft, t: 2.4pt)

  // ---- 观测点 ----
  dot(220, 300, r: 8.5, fill: rgb("#4b5d6b"))
  dot(155, 355, r: 8.5, fill: soft)
  circle(132, 330, 8, fill: white, stroke: (paint: soft, thickness: 2.4pt))

  // ---- 右侧说明（右端裁切） ----
  txt(345, 270, [该框架揭示互动如何导致…… \ 偏好由……表示； \ 价格由预算线表示； \ 收入由预算线表示], size: fs(16), fill: soft, anchor: "north-west")
})
