// 图 11.19 声速梯度聚焦：左侧声速剖面与声线，右侧双曲线声线聚焦几何
#set page(width: 14cm, height: 7.04cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 953
#let H = 479
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let red = rgb("#c22a2a")
#let green = rgb("#2f8a3a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：声速剖面与中心声源 C =====
  draw.line(P(95, 8), P(95, 400), stroke: 1.3pt + ink)
  draw.line(P(200, 8), P(200, 400), stroke: 1.3pt + ink)
  // 深度层横线
  for (y, x0, x1) in ((30, 60, 140), (135, 35, 150), (240, 35, 150), (365, 35, 150)) {
    draw.line(P(x0, y), P(x1, y), stroke: 0.9pt + ink)
  }
  // 6 cm 标注（双向箭头）
  draw.line(P(50, 40), P(50, 125), stroke: 0.9pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.6))
  draw.line(P(50, 250), P(50, 355), stroke: 0.9pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.6))
  draw.content(P(42, 88), anchor: "east", text(size: 8pt)[6 cm])
  draw.content(P(42, 302), anchor: "east", text(size: 8pt)[6 cm])
  // 声速刻度
  draw.content(P(95, 425), anchor: "center", text(size: 8pt)[1,340 m/sec])
  draw.content(P(200, 425), anchor: "center", text(size: 8pt)[1,400 m/sec])
  // 声源 C 与两条射线
  draw.circle(P(110, 200), radius: 5 * u, fill: ink, stroke: none)
  draw.line(P(110, 200), P(200, 30), stroke: 1.4pt + red)
  draw.line(P(110, 200), P(200, 365), stroke: 1.4pt + green)
  draw.content(P(112, 200), anchor: "east", text(size: 10pt, style: "italic")[C])
  // ===== 右：聚焦图 =====
  draw.line(P(290, 38), P(855, 38), stroke: 1.3pt + ink)
  draw.line(P(855, 38), P(855, 408), stroke: 1.3pt + ink)
  draw.line(P(290, 408), P(855, 408), stroke: 1.3pt + ink)
  draw.line(P(290, 210), P(855, 210), stroke: 0.9pt + ink, dash: "dashed")
  // 上/下声线（双曲线弧段）
  let up = ()
  let lo = ()
  for k in range(40) {
    let t = k / 39
    let x = 855 - 445 * t
    let dy = 145 * (1 - t * t)
    up.push(P(x, 65 + dy))
    lo.push(P(x, 345 - dy))
  }
  draw.line(..up, stroke: 1.4pt + red)
  draw.line(..lo, stroke: 1.4pt + green)
  // 焦点后的直线段
  draw.line(P(410, 210), P(378, 152), stroke: 1.4pt + red, mark: (end: "stealth", fill: red, scale: 0.75))
  draw.line(P(410, 210), P(378, 268), stroke: 1.4pt + green, mark: (end: "stealth", fill: green, scale: 0.75))
  // 焦平面竖线与 D 尺寸
  draw.line(P(410, 152), P(410, 408), stroke: 1.2pt + ink)
  draw.line(P(410, 390), P(855, 390), stroke: 1.0pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(632, 376), anchor: "center", text(size: 9pt)[$D$])
  draw.content(P(410, 430), anchor: "center", text(size: 9pt)[焦距])
  draw.content(P(855, 430), anchor: "center", text(size: 9pt)[$X = 0$])
  draw.line(P(870, 30), P(870, 70), stroke: 1.2pt + red)
  draw.content(P(885, 60), anchor: "west", text(size: 8.5pt, fill: red)[上声线])
  draw.line(P(870, 315), P(870, 355), stroke: 1.2pt + green)
  draw.content(P(885, 345), anchor: "west", text(size: 8.5pt, fill: green)[下声线])
})
