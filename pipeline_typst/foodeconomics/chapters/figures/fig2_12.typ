// 图 2.12 投入—产出曲线（IRC）：投入如何转化为产出
// 原图 664×458；按像素坐标绘制 S 形曲线、阴影区域与标注。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 664
#let H = 458
#let wcm = 12.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let shade = rgb("#d4d4d4")
#let bluegray = rgb("#4b5d6b")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 两个阴影区域 ----
  rect(170, 12, 390, 140, fill: shade)
  rect(425, 165, 650, 405, fill: shade)

  // ---- 坐标轴 ----
  ln((135, 15), (135, 410), col: ink, t: 2.6pt)
  ln((135, 410), (620, 410), col: ink, t: 2.6pt)
  txt(18, 16, [产出数量 \ （例如水果 kg）], size: fs(21), anchor: "north-west")
  txt(240, 428, [投入数量（例如劳动工时）], size: fs(21))

  // ---- 投入—产出曲线（S 形） ----
  curve(((142, 400), (200, 400), (255, 396), (300, 372), (330, 332), (352, 280), (382, 228), (415, 180), (455, 150), (500, 130), (545, 119), (585, 116), (610, 115)), col: ink, t: 2.8pt)

  // ---- 未被选择的低投入区域（双点线） ----
  curve(((205, 407), (275, 394), (312, 360), (330, 318), (340, 270), (348, 240)), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  curve(((225, 409), (288, 396), (322, 364), (340, 320), (348, 275), (356, 245)), col: ink, t: 2.0pt, dash: (2pt, 4pt))

  // ---- 标记点 ----
  circle(142, 400, 10, fill: white, stroke: (paint: ink, thickness: 2.8pt))
  dot(425, 165, r: 12, fill: bluegray)
  circle(530, 120, 11, fill: white, stroke: (paint: ink, thickness: 2.8pt))
  circle(590, 116, 11, fill: white, stroke: (paint: ink, thickness: 2.8pt))

  // ---- 标注文字 ----
  txt(220, 30, [曲线以上 \ 的生产 \ 不可能], size: fs(21), anchor: "north-west")
  txt(435, 168, [曲线以下 \ 的生产 \ 无效率], size: fs(21), anchor: "north-west")
  txt(160, 230, [这些 \ 投入水平 \ 不会被选择], size: fs(21), fill: bluegray, anchor: "north-west")
})
