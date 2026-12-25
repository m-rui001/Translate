// 图 2.22：受基础激励的质量-弹簧-阻尼器系统（位移 x₀ cos ωt、刚度 k_s、阻尼 R 与质量 m）
#set page(width: 14cm, height: 6.2cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 14pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 700
#let H = 310
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 地面：水平线和斜剖面线
  draw.line(P(0, 255), P(700, 255), stroke: 2pt + ink)
  for k in range(0, 36) {
    draw.line(P(15 + k * 20, 305), P(35 + k * 20, 260), stroke: 1.4pt + ink)
  }
  // 固定壁块（带斜剖面线）
  draw.rect(P(138, 95), P(192, 255), stroke: 2pt + ink)
  for k in range(0, 8) {
    draw.line(P(142, 120 + k * 18), P(188, 104 + k * 18), stroke: 1.6pt + ink)
  }
  // 顶部位移激励标注 x₀ cos ωt 与双向箭头
  draw.content(P(95, 25), anchor: "center", text(size: 17pt, fill: ink)[$x_0 cos omega t$])
  draw.line(P(38, 62), P(152, 62), stroke: 1.8pt + ink)
  draw.line(P(38, 62), P(54, 55), stroke: 1.8pt + ink)
  draw.line(P(38, 62), P(54, 69), stroke: 1.8pt + ink)
  draw.line(P(152, 62), P(136, 55), stroke: 1.8pt + ink)
  draw.line(P(152, 62), P(136, 69), stroke: 1.8pt + ink)
  draw.line(P(100, 68), P(150, 55), stroke: 1.8pt + ink)
  draw.line(P(100, 68), P(100, 180), stroke: 1.8pt + ink)

  // 底部滑轮系统（左侧圆盘与连杆）
  draw.circle(P(32, 200), radius: 34 * u, stroke: 2pt + ink)
  draw.circle(P(26, 185), radius: 4 * u, stroke: 1.4pt + ink)
  draw.circle(P(38, 203), radius: 4 * u, stroke: 1.4pt + ink)
  draw.line(P(32, 200), P(4, 235), stroke: 1.8pt + ink)
  draw.line(P(4, 235), P(130, 235), stroke: 1.8pt + ink)
  draw.line(P(32, 200), P(110, 220), stroke: 1.8pt + ink)
  draw.line(P(110, 220), P(138, 220), stroke: 1.8pt + ink)
  draw.line(P(110, 220), P(110, 200), stroke: 1.8pt + ink)
  draw.line(P(110, 200), P(240, 200), stroke: 2pt + ink)

  // 弹簧（k_s）：从壁块右侧到质量块左侧
  draw.line(P(192, 195), P(238, 195), stroke: 2pt + ink)
  for k in range(0, 11) {
    let cx = 252 + k * 22
    draw.circle(P(cx, 195), radius: 11 * u, stroke: 1.8pt + ink)
  }
  draw.line(P(482, 195), P(492, 195), stroke: 2pt + ink)
  draw.content(P(300, 160), anchor: "center", text(size: 20pt, style: "italic", fill: ink)[k$sub[s]$])

  // 阻尼器 R（上方方框）
  draw.line(P(192, 95), P(352, 95), stroke: 2pt + ink)
  draw.rect(P(352, 60), P(415, 130), stroke: 2pt + ink)
  draw.line(P(384, 60), P(384, 130), stroke: 1.8pt + ink)
  draw.line(P(415, 95), P(492, 95), stroke: 2pt + ink)
  draw.content(P(384, 42), anchor: "center", text(size: 20pt, style: "italic", fill: ink)[R])

  // 质量块 m
  draw.rect(P(492, 75), P(600, 255), stroke: 2.2pt + ink)
  draw.content(P(546, 162), anchor: "center", text(size: 24pt, weight: "bold", fill: ink)[m])
})
