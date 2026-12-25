// 图 2.3 预算线：能负担的商品组合（原图右侧有截图裁切）
// 原图 447×486；保留可见文字与裁切状态，像素坐标绘制。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 447
#let H = 486
#let wcm = 12.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部被截断的灰色文字 ----
  txt(-4, -12, [她的 \ s], size: fs(17), fill: soft, anchor: "north-west")
  txt(155, 2, [在资源约束下], size: fs(17), fill: soft, anchor: "north-west")

  // ---- 坐标轴 ----
  ln((28, 22), (28, 410), col: ink, t: 2.0pt)
  ln((28, 410), (430, 410), col: ink, t: 2.0pt)
  txt(332, 428, [X 的数量], size: fs(17))

  // ---- 黑色预算线 ----
  ln((28, 98), (330, 410), col: ink, t: 2.2pt)
  // 灰色较穷者的预算线
  ln((28, 240), (180, 410), col: soft, t: 2.2pt)

  // ---- 纵轴截距处的灰色菱形 ----
  pl(((28, 87), (39, 98), (28, 109), (17, 98)), fill: soft, stroke: (paint: soft, thickness: 1pt), close: true)
  txt(47, 88, [X=0 时仍可负担], size: fs(17), fill: soft, anchor: "north-west")

  // ---- 预算线上的点 ----
  dot(190, 267, r: 9, fill: rgb("#4b5d6b"))

  // ---- 右侧被裁切的说明文字 ----
  txt(170, 130, [每个人为多得 1 单位 X \ 而愿放弃的其他物品数量 \ （rise/run）], size: fs(17), anchor: "north-west")
  txt(270, 268, [以数量计 \ 以价格计], size: fs(17), anchor: "north-west")
  txt(58, 346, [所有物品都更少 \ （更穷的人）], size: fs(17), fill: soft, anchor: "north-west")
  txt(365, 396, [可负担], size: fs(17), fill: soft, anchor: "north-west")
})
