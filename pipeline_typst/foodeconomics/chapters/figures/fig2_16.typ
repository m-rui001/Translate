// 图 2.16 生产可能集：给定产出下投入越少越好，更多投入则无效率
// 原图 577×552；按像素坐标绘制曲线、阴影矩形与标注。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 577
#let H = 552
#let wcm = 12.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let shade = rgb("#d4d4d4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴（纵轴标题在左侧被裁切） ----
  ln((30, 108), (30, 470), col: ink, t: 2.6pt)
  ln((30, 470), (540, 470), col: ink, t: 2.6pt)
  txt(-4, 92, [of \ ut \ r)], size: fs(22), anchor: "north-west")
  txt(250, 488, [投入数量（例如劳动）], size: fs(22))

  // ---- 两块阴影区域 ----
  rect(32, 292, 250, 470, fill: shade)
  rect(250, 170, 445, 300, fill: shade)

  // ---- 边界曲线（黑色）及其虚线邻域 ----
  curve(((190, 95), (195, 130), (195, 185), (205, 230), (230, 290), (250, 330), (290, 370), (340, 385), (420, 395), (465, 410), (490, 440), (520, 470)), col: ink, t: 2.8pt)
  curve(((300, 378), (350, 388), (430, 402), (472, 425), (496, 452), (525, 470)), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  curve(((330, 370), (380, 384), (450, 398), (480, 420), (492, 482)), col: ink, t: 2.0pt, dash: (2pt, 4pt))

  // ---- 观测点 ----
  circle(30, 470, 10, fill: white, stroke: (paint: ink, thickness: 2.8pt))
  circle(195, 185, 10, fill: white, stroke: (paint: ink, thickness: 2.8pt))
  dot(230, 292, r: 12, fill: ink)
  circle(290, 368, 10, fill: white, stroke: (paint: ink, thickness: 2.8pt))
  circle(520, 470, 10, fill: white, stroke: (paint: ink, thickness: 2.8pt))

  // ---- 文字 ----
  txt(95, 14, [与所有分析图一样，每条曲线都穿过 \ 观测点，并保持其他条件不变], size: fs(22), fill: soft, anchor: "north-west")
  txt(255, 172, [以更多投入 \ 生产同样产出 \ 无效率], size: fs(22), anchor: "north-west")
  txt(70, 296, [以更少投入 \ 生产同样产出 \ 不可能], size: fs(22), anchor: "north-west")
})
