// 图 11.2 油–水介质界面：入射侧（油）与透射侧（水）的声阻抗定义
#set page(width: 12.2cm, height: 9.66cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 543
#let H = 430
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 竖直 +y 虚线轴
  draw.line(P(148, 425), P(148, 20), stroke: 1.4pt + ink, dash: "dashed", mark: (end: "stealth", fill: ink, scale: 0.8))
  draw.content(P(150, 14), anchor: "center", text(size: 11pt)[$+y$])
  // 水平 y=0 实线轴
  draw.line(P(5, 205), P(490, 205), stroke: 1.4pt + ink, mark: (end: "stealth", fill: ink, scale: 0.8))
  draw.content(P(505, 205), anchor: "west", text(size: 11pt)[$y = 0$])
  // 上半区（油）
  draw.content(P(340, 82), anchor: "center", text(size: 12pt, style: "italic")[油])
  draw.content(P(335, 130), anchor: "center", text(size: 12pt)[$z_i = rho_i c_i$])
  // 下半区（水）
  draw.content(P(340, 335), anchor: "center", text(size: 12pt, style: "italic")[水])
  draw.content(P(335, 385), anchor: "center", text(size: 12pt)[$z_t = rho_t c_t$])
})
