// 图 3.2 社区供给曲线是各生产者供给量之和
// 原图 919×525；按像素坐标绘制四条个体曲线与社区加总曲线。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 919
#let H = 525
#let wcm = 15.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(25, 16, [社区供给曲线是每个生产者在各价格下产量之和， \ 描绘出每增加一单位产量的边际成本], size: fs(21), weight: "bold", anchor: "north-west")

  // ---- 坐标轴 ----
  txt(20, 150, [X 的价格 \ (\$/kg)], size: fs(24), anchor: "north-west")
  ln((123, 180), (123, 460), col: ink, t: 2.8pt)
  ln((123, 460), (505, 460), col: ink, t: 2.8pt)
  txt(105, 245, [2], size: fs(24))
  txt(105, 365, [1], size: fs(24))
  for (x, t) in ((200, "10"), (290, "20"), (382, "30"), (475, "40")) { txt(x, 478, t, size: fs(24)) }
  txt(350, 500, [X 的数量（吨/年）], size: fs(22))

  // ---- 四个几乎相同的个体供给曲线 ----
  for k in range(4) {
    ln((130 + k * 3, 438), (202 + k * 3, 255), col: soft, t: 2.0pt)
  }
  // 灰色弧形箭头：把四条个体线加总为社区曲线
  curve(((198, 256), (222, 250), (250, 252), (268, 262)), col: soft, t: 2.8pt)
  curve(((268, 262), (288, 252), (310, 252), (326, 262)), col: soft, t: 2.8pt)
  curve(((326, 262), (348, 252), (372, 252), (388, 262)), col: soft, t: 2.8pt)
  arr((382, 258), (402, 252), col: soft, t: 2.8pt, scale: 0.4)

  // ---- 社区供给曲线 ----
  ln((155, 455), (415, 248), col: ink, t: 3.4pt)

  // ---- 文字 ----
  txt(160, 100, [供给曲线可呈任意形状， \ 为简便绘成直线], size: fs(22), fill: soft, anchor: "north-west")
  txt(160, 170, [四个几乎 \ 相同的生产者], size: fs(21), fill: soft, anchor: "north-west")
  txt(470, 160, [社区供给曲线是 \ 每增加一单位的 \ 边际成本（S=MC）], size: fs(22), anchor: "north-west")
  txt(335, 320, [整个社区的供给曲线比任何个人供给更平缓， \ 因为包含所有社区成员的额外生产], size: fs(22), anchor: "north-west")
})
