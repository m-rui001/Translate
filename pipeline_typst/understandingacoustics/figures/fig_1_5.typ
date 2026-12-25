// 图 1.5：单摆的几何关系（摆长 L、偏角 θ 与高度差 h(θ)）
#set page(width: 8.2cm, height: 14cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 15pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 338
#let H = 577
#let u = 8.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 天花板与斜线
  draw.line(P(4, 42), P(250, 42), stroke: 2pt + ink)
  for k in range(0, 13) {
    draw.line(P(8 + k * 19, 42), P(24 + k * 19, 12), stroke: 1.4pt + ink)
  }
  // 摆杆
  draw.line(P(105, 44), P(297, 327), stroke: 2pt + ink)
  // 摆球
  draw.circle(P(302, 338), radius: 30 * u, fill: white, stroke: 2.2pt + ink)
  draw.circle(P(302, 338), radius: 2.5 * u, fill: ink, stroke: none)
  // 竖直虚线
  draw.line(P(105, 46), P(105, 365), stroke: (paint: ink, thickness: 1.6pt, dash: (7pt, 5pt)))
  // 角度弧与 θ
  let arc = range(0, 31).map(i => {
    let a = 90deg - i * 1.8deg
    P(105 + 74 * calc.cos(a), 46 + 74 * calc.sin(a))
  })
  draw.line(..arc, stroke: 1.8pt + ink)
  draw.line(P(105 + 74 * calc.cos(36deg), 46 + 74 * calc.sin(36deg)), P(126, 105), stroke: 1.8pt + ink)
  draw.line(P(105 + 74 * calc.cos(36deg), 46 + 74 * calc.sin(36deg)), P(146, 92), stroke: 1.8pt + ink)
  draw.content(P(140, 126), anchor: "center", text(size: 17pt, style: "italic", fill: ink)[θ])
  // 摆长 L 尺寸线
  draw.line(P(42, 48), P(42, 215), stroke: 1.8pt + ink)
  draw.line(P(42, 48), P(36, 62), stroke: 1.8pt + ink)
  draw.line(P(42, 48), P(48, 62), stroke: 1.8pt + ink)
  draw.line(P(42, 215), P(42, 310), stroke: 1.8pt + ink)
  draw.line(P(42, 310), P(36, 296), stroke: 1.8pt + ink)
  draw.line(P(42, 310), P(48, 296), stroke: 1.8pt + ink)
  draw.content(P(42, 262), anchor: "center", text(size: 17pt, fill: ink)[L])
  // h(θ) 标注
  draw.line(P(42, 310), P(100, 310), stroke: 1.8pt + ink)
  draw.line(P(150, 338), P(220, 338), stroke: 1.8pt + ink)
  draw.line(P(150, 400), P(248, 400), stroke: 1.8pt + ink)
  draw.line(P(194, 230), P(194, 330), stroke: 1.8pt + ink)
  draw.line(P(194, 330), P(188, 316), stroke: 1.8pt + ink)
  draw.line(P(194, 330), P(200, 316), stroke: 1.8pt + ink)
  draw.line(P(194, 478), P(194, 408), stroke: 1.8pt + ink)
  draw.line(P(194, 408), P(188, 422), stroke: 1.8pt + ink)
  draw.line(P(194, 408), P(200, 422), stroke: 1.8pt + ink)
  draw.content(P(198, 372), anchor: "center", text(size: 17pt, fill: ink)[h(θ)])
})
