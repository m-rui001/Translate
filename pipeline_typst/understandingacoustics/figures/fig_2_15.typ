// 图 2.15：谐波振荡器自动控制方框图（VCO、移相器、混频器与积分器闭环）
#set page(width: 14cm, height: 15.4cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 15pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 720
#let H = 790
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 方框与圆形 =====
  // 谐波振荡器
  draw.rect(P(262, 5), P(448, 135), stroke: 2.4pt + ink)
  draw.content(P(355, 42), anchor: "center", text(size: 16pt, fill: ink)[谐波])
  draw.content(P(355, 78), anchor: "center", text(size: 16pt, fill: ink)[振荡器])
  // VCO 控制
  draw.rect(P(5, 375), P(190, 470), stroke: 2.4pt + ink)
  draw.content(P(98, 408), anchor: "center", text(size: 18pt, fill: ink)[VCO])
  draw.content(P(98, 450), anchor: "center", text(size: 16pt, fill: ink)[控制])
  // 移相器
  draw.rect(P(365, 380), P(495, 455), stroke: 2.4pt + ink)
  draw.content(P(430, 418), anchor: "center", text(size: 19pt, fill: ink)[Δφ])
  // 混频器圆
  draw.circle(P(577, 290), radius: 78 * u, stroke: 2.4pt + ink)
  draw.line(P(522, 235), P(632, 345), stroke: 2.2pt + ink)
  draw.line(P(522, 345), P(632, 235), stroke: 2.2pt + ink)
  // 积分器
  draw.rect(P(377, 628), P(568, 725), stroke: 2.4pt + ink)
  draw.line(P(398, 650), P(560, 710), stroke: 2pt + ink)
  draw.content(P(540, 708), anchor: "center", text(size: 16pt, style: "italic", fill: ink)[$f$])

  // ===== 连线与箭头 =====
  // VCO 顶到振荡器（Drive）
  draw.line(P(98, 375), P(98, 70), P(258, 70), stroke: 2pt + ink)
  draw.line(P(258, 70), P(244, 63), stroke: 2pt + ink)
  draw.line(P(258, 70), P(244, 77), stroke: 2pt + ink)
  draw.content(P(168, 52), anchor: "center", text(size: 16pt, fill: ink)[驱动])
  // 振荡器输出（Signal）到混频器顶部
  draw.line(P(448, 70), P(577, 70), P(577, 208), stroke: 2pt + ink)
  draw.line(P(577, 208), P(570, 222), stroke: 2pt + ink)
  draw.line(P(577, 208), P(584, 222), stroke: 2pt + ink)
  draw.content(P(475, 36), anchor: "center", text(size: 16pt, fill: ink)[信号])
  // VCO 到移相器（Reference）
  draw.line(P(190, 422), P(361, 422), stroke: 2pt + ink)
  draw.line(P(361, 422), P(347, 415), stroke: 2pt + ink)
  draw.line(P(361, 422), P(347, 429), stroke: 2pt + ink)
  draw.content(P(270, 400), anchor: "center", text(size: 16pt, fill: ink)[参考])
  // 移相器到混频器底部
  draw.line(P(495, 422), P(530, 422), P(530, 350), P(577, 350), P(577, 372), stroke: 2pt + ink)
  draw.line(P(577, 372), P(570, 358), stroke: 2pt + ink)
  draw.line(P(577, 372), P(584, 358), stroke: 2pt + ink)
  // 混频器输出到积分器（右侧反馈）
  draw.line(P(655, 290), P(712, 290), P(712, 700), P(572, 700), stroke: 2pt + ink)
  draw.line(P(572, 700), P(586, 693), stroke: 2pt + ink)
  draw.line(P(572, 700), P(586, 707), stroke: 2pt + ink)
  // 积分器输出到 VCO（Error Signal）
  draw.line(P(377, 700), P(98, 700), P(98, 474), stroke: 2pt + ink)
  draw.line(P(98, 474), P(91, 488), stroke: 2pt + ink)
  draw.line(P(98, 474), P(105, 488), stroke: 2pt + ink)
  // 手动复位
  draw.line(P(480, 790), P(480, 729), stroke: 2pt + ink)
  draw.line(P(480, 729), P(473, 743), stroke: 2pt + ink)
  draw.line(P(480, 729), P(487, 743), stroke: 2pt + ink)

  // ===== 文字标注 =====
  draw.content(P(448, 305), anchor: "center", text(size: 16pt, fill: ink)[混频器])
  draw.content(P(430, 485), anchor: "center", text(size: 15pt, fill: ink)[移相器])
  draw.content(P(472, 595), anchor: "center", text(size: 16pt, fill: ink)[积分器])
  draw.content(P(475, 752), anchor: "center", text(size: 16pt, fill: ink)[手动])
  draw.content(P(475, 778), anchor: "center", text(size: 16pt, fill: ink)[复位])
  draw.content(P(228, 655), anchor: "center", text(size: 16pt, fill: ink)[误差])
  draw.content(P(228, 683), anchor: "center", text(size: 16pt, fill: ink)[信号])
})
