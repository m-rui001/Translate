// 图 11.3 厚度 L 的中间层内的多次反射：各波矢方向与界面 y=0、y=L
#set page(width: 12.2cm, height: 11.45cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 543
#let H = 510
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 矢量箭头辅助：从 a 指向 b
#let arr(a, b) = draw.line(a, b, stroke: 1.3pt + ink, mark: (end: "stealth", fill: ink, scale: 0.8))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 竖直 +y 虚线轴
  draw.line(P(218, 440), P(218, 20), stroke: 1.4pt + ink, dash: "dashed", mark: (end: "stealth", fill: ink, scale: 0.8))
  draw.content(P(220, 14), anchor: "center", text(size: 11pt)[$+y$])
  // 两个界面 y = L 与 y = 0
  draw.line(P(5, 160), P(480, 160), stroke: 1.5pt + ink)
  draw.line(P(5, 345), P(480, 345), stroke: 1.5pt + ink)
  draw.content(P(492, 160), anchor: "west", text(size: 11pt)[$y = L$])
  draw.content(P(492, 345), anchor: "west", text(size: 11pt)[$y = 0$])
  // 入射波 k_i（向下）
  arr(P(145, 35), P(145, 135))
  draw.content(P(165, 140), anchor: "east", text(size: 11pt)[$arrow(k)_i$])
  // 反射波 k_r（向上）
  arr(P(330, 130), P(330, 40))
  draw.content(P(350, 40), anchor: "west", text(size: 11pt)[$arrow(k)_r$])
  // 层内向下波 k_down
  arr(P(145, 205), P(145, 300))
  draw.content(P(165, 310), anchor: "east", text(size: 11pt)[$arrow(k)_"down"$])
  // 层内向上波 k_up
  arr(P(320, 300), P(320, 205))
  draw.content(P(345, 245), anchor: "west", text(size: 11pt)[$arrow(k)_"up"$])
  // 透射波 k_t（向下）
  arr(P(145, 370), P(145, 430))
  draw.content(P(165, 455), anchor: "east", text(size: 11pt)[$arrow(k)_t$])
})
