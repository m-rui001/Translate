// 图 2.14  静电四极透镜（左：截面；右：立体示意与剖面）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.42cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#let W = 332
#let H = 120
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ============ 左图：截面 ============
  draw.rect(P(4, 22), P(150, 108), stroke: (paint: rgb("#888"), thickness: 0.4pt), fill: none)
  draw.line(P(0, 52), P(140, 52), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(60, 112), P(60, 26), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(142, 46), anchor: "east", text(6pt)[$z$])
  draw.content(P(64, 30), anchor: "west", text(6pt)[$x$])
  // 电极轮廓（左半为弧线，带电压标注）
  draw.line(P(54, 34), P(68, 30), P(80, 32), P(88, 40), P(90, 52), P(88, 64), P(80, 72), P(68, 74), P(54, 70),
    stroke: (paint: rgb("#2a4f8f"), thickness: 0.6pt))
  draw.line(P(54, 82), P(68, 78), P(80, 80), P(88, 88),
    stroke: (paint: rgb("#2a4f8f"), thickness: 0.6pt))
  draw.content(P(36, 44), anchor: "center", text(6pt)[$V_1$])
  draw.content(P(78, 44), anchor: "center", text(6pt)[$V_2$])
  draw.content(P(84, 96), anchor: "center", text(6pt)[$V_3$])
  draw.content(P(36, 92), anchor: "center", text(6pt)[$L_2$])
  draw.content(P(104, 92), anchor: "center", text(6pt)[$L_1$])
  draw.content(P(122, 92), anchor: "center", text(6pt)[$D$])
  // 左下：栅格/剖面图
  draw.line(P(12, 106), P(142, 106), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(20, 100), P(20, 120), stroke: 0.5pt)
  draw.line(P(124, 100), P(124, 120), stroke: 0.5pt)
  draw.line(P(136, 100), P(136, 120), stroke: 0.5pt)
  draw.content(P(30, 112), anchor: "center", text(6pt)[$V_1$])
  draw.content(P(100, 112), anchor: "center", text(6pt)[$V_2$])
  draw.content(P(132, 116), anchor: "center", text(6pt)[$D$])
  draw.content(P(146, 106), anchor: "west", text(6pt)[$z$])

  // ============ 右图：立体视图 ============
  draw.rect(P(170, 22), P(328, 86), stroke: (paint: rgb("#888"), thickness: 0.4pt), fill: none)
  // 扇形电极与极面轮廓（弧形）
  draw.line(P(190, 72), P(196, 50), P(210, 34), P(232, 28), P(256, 28), P(278, 34), P(294, 50),
    stroke: (paint: rgb("#2a4f8f"), thickness: 0.6pt))
  draw.line(P(196, 78), P(204, 58), P(218, 44), P(240, 38), P(262, 38), P(284, 44), P(300, 58),
    stroke: (paint: rgb("#2a4f8f"), thickness: 0.5pt))
  draw.line(P(204, 82), P(212, 66), P(226, 54), P(246, 48), P(266, 48), P(288, 54),
    stroke: (paint: rgb("#2a4f8f"), thickness: 0.5pt))
  // 电极支撑线
  draw.line(P(240, 20), P(240, 40), stroke: 0.5pt)
  draw.line(P(268, 20), P(268, 40), stroke: 0.5pt)
  draw.line(P(286, 54), P(304, 42), stroke: 0.5pt)
  draw.content(P(200, 40), anchor: "center", text(6pt)[$L$])
  draw.content(P(240, 32), anchor: "center", text(6pt)[$X$])
  draw.content(P(266, 52), anchor: "center", text(6pt)[$y$])
  draw.content(P(300, 36), anchor: "center", text(6pt)[$Z$])
  draw.line(P(174, 66), P(310, 66), stroke: 0.5pt)
  draw.content(P(300, 76), anchor: "center", text(6pt)[$x$])
  draw.content(P(210, 64), anchor: "center", text(6pt)[$D$])
  draw.content(P(270, 40), anchor: "center", text(6pt)[$X_0(0)$])
  // 右图下方：纵剖面（阴影电极与轴）
  draw.line(P(170, 96), P(326, 96), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(188, 88), P(188, 106), stroke: 0.5pt)
  draw.line(P(192, 90), P(260, 90), stroke: (paint: rgb("#2a4f8f"), thickness: 1.2pt))
  draw.line(P(192, 102), P(260, 102), stroke: (paint: rgb("#2a4f8f"), thickness: 1.2pt))
  draw.line(P(260, 84), P(300, 84), stroke: (paint: rgb("#2a4f8f"), thickness: 1.2pt))
  draw.line(P(260, 108), P(300, 108), stroke: (paint: rgb("#2a4f8f"), thickness: 1.2pt))
  draw.line(P(260, 90), P(260, 108), stroke: 0.5pt)
  draw.content(P(224, 96), anchor: "center", text(6pt)[$V_0$])
  draw.content(P(280, 96), anchor: "center", text(6pt)[$a times V_0$])
  draw.content(P(320, 94), anchor: "center", text(6pt)[$Z$])
  draw.content(P(176, 110), anchor: "center", text(6pt)[$z$])
})
