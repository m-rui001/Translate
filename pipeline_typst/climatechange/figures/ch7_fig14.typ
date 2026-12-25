// =====================================================================
// 图 7-14 —— 硅酸盐风化率—温度关系的滞后回线（稳态转移）
// 原图：figures/ch7_fig14.png（1200×660）
// 红色实线：生物增强后的风化率曲线（两个分支）；红色虚线：稳态
// 之间的跃迁；绿色水平线：火山 CO₂ 释放速率；蓝点为稳态 ES1/ES1′。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 660
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, curve, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.curve, kit.circle)
#let u = kit.u

#set page(width: 15.60cm, height: 8.32cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#let c-blue = rgb("#2c5fa8")
#let c-red = rgb("#d92b2b")
#let c-green = rgb("#2f7a3a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(90, 20), P(90, 580), stroke: st(c-blue, 4pt))
  draw.line(P(90, 580), P(760, 580), stroke: st(c-blue, 4pt))

  // 绿色火山 CO2 释放速率线
  draw.line(P(90, 345), P(555, 345), stroke: st(c-green, 4pt))
  txt(565, 345, [火山 CO₂ 释放速率], size: 14pt, anchor: "west")

  // 红色实线：上支（初始）与下支；在 x≈275 处跃升，在 x≈520 处汇合后陡升
  // 上支曲线（生物未增强/较高稳态）
  curve(((90, 455), (160, 440), (230, 425), (250, 418)), stroke: st(c-red, 3.2pt))
  curve(((250, 418), (258, 380), (262, 320), (272, 280), (295, 250), (340, 225), (395, 215), (440, 220), (475, 260), (490, 330), (500, 345)), stroke: st(c-red, 3.2pt))
  // 下支曲线
  curve(((90, 505), (160, 490), (230, 478), (252, 468)), stroke: st(c-red, 3.2pt))
  curve(((252, 468), (266, 430), (266, 390), (272, 370), (295, 330), (340, 295), (395, 280), (445, 285), (485, 310), (500, 345)), stroke: st(c-red, 3.2pt))
  // 右侧高温暖化支（两分支继续上升）
  curve(((500, 345), (530, 300), (560, 260), (600, 210), (640, 150), (680, 80), (710, 35)), stroke: st(c-red, 3.2pt))
  curve(((495, 360), (530, 330), (580, 280), (630, 205), (680, 125), (710, 95)), stroke: st(c-red, 3.2pt))
  // 红色虚线：稳态之间的跃迁路径
  curve(((252, 468), (330, 430), (410, 390), (500, 355)), stroke: st(c-red, 3.2pt, dash: "dashed"))
  curve(((250, 418), (345, 395), (430, 368), (500, 345)), stroke: st(c-red, 2.8pt, dash: "dashed"))

  // 稳态点 ES1′ 与 ES1（绿色线 y=345 附近）
  circle(270, 340, 14, fill: c-blue, stroke: none)
  circle(310, 352, 14, fill: c-blue, stroke: none)
  txt(255, 310, [ES 1′], size: 13pt, anchor: "east")
  txt(322, 392, [ES 1], size: 13pt, anchor: "west")

  // 黑色向上箭头（表示可风化性增加的效应）
  for (x, y0, y1) in ((190, 430, 365), (410, 275, 205), (640, 290, 205)) {
    draw.line(P(x, y0), P(x, y1), stroke: st(ink, 2pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  }

  // 轴文字
  txt(36, 300, [硅酸盐风化速率], size: 14pt, angle: 90deg)
  txt(112, 110, [↑], size: 14pt)
  txt(420, 630, [全球温度 →], size: 15pt)

  // 右侧图例框
  ln((850, 330), (850, 415), stroke: st(c-blue, 1.2pt, dash: "dashed"))
  ln((850, 330), (1080, 330), stroke: st(c-blue, 1.2pt, dash: "dashed"))
  ln((850, 415), (1080, 415), stroke: st(c-blue, 1.2pt, dash: "dashed"))
  ln((1080, 330), (1080, 415), stroke: st(c-blue, 1.2pt, dash: "dashed"))
  circle(888, 372, 13, fill: c-blue, stroke: none)
  txt(910, 372, [稳态], size: 13pt, anchor: "west")

  ln((850, 440), (850, 590), stroke: st(c-blue, 1.2pt, dash: "dashed"))
  ln((850, 440), (1120, 440), stroke: st(c-blue, 1.2pt, dash: "dashed"))
  ln((850, 590), (1120, 590), stroke: st(c-blue, 1.2pt, dash: "dashed"))
  ln((1120, 440), (1120, 590), stroke: st(c-blue, 1.2pt, dash: "dashed"))
  draw.line(P(886, 548), P(886, 475), stroke: st(ink, 2pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  txt(910, 492, [增加的影响], size: 13pt, anchor: "west")
  txt(910, 522, [全球可风化性], size: 13pt, anchor: "west")
})
