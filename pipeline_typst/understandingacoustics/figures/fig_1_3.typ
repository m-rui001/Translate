// 图 1.3：两幅恢复力曲线（左：F 随 x 先下降后跳变；右：F 随 θ 的正弦型变化）
#set page(width: 14cm, height: 4.6cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 15pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1100
#let H = 360
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左图：F(x) =====
  draw.line(P(48, 355), P(48, 12), stroke: 2pt + ink)
  draw.line(P(48, 12), P(40, 26), stroke: 2pt + ink)
  draw.line(P(48, 12), P(56, 26), stroke: 2pt + ink)
  draw.line(P(48, 158), P(478, 158), stroke: 2pt + ink)
  draw.line(P(478, 158), P(464, 152), stroke: 2pt + ink)
  draw.line(P(478, 158), P(464, 164), stroke: 2pt + ink)
  draw.content(P(22, 30), anchor: "center", text(size: 18pt, fill: ink)[F])
  draw.content(P(486, 162), anchor: "west", text(size: 18pt, fill: ink)[x])
  // 曲线：从 (112,10) 平滑下降，过 x₀=(258,158)，到 (362,300)，垂直跳变后水平
  let c1 = ((112, 10), (118, 32), (130, 62), (148, 92), (172, 118), (205, 138), (240, 152),
    (258, 158), (280, 170), (310, 198), (335, 232), (352, 268), (362, 300))
  draw.line(..c1.map(((x, y)) => P(x, y)), stroke: 2.4pt + ink)
  draw.line(P(362, 300), P(362, 190), stroke: 2.4pt + ink)
  draw.line(P(362, 190), P(470, 186), stroke: 2.2pt + ink)
  // x₀ 处短竖线与标注
  draw.line(P(258, 152), P(258, 168), stroke: 2pt + ink)
  draw.content(P(268, 198), anchor: "center", text(size: 17pt, style: "italic", fill: ink)[x₀])

  // ===== 右图：F(θ) =====
  draw.line(P(812, 355), P(812, 12), stroke: 2pt + ink)
  draw.line(P(812, 12), P(804, 26), stroke: 2pt + ink)
  draw.line(P(812, 12), P(820, 26), stroke: 2pt + ink)
  draw.line(P(562, 158), P(1072, 158), stroke: 2pt + ink)
  draw.line(P(1072, 158), P(1058, 152), stroke: 2pt + ink)
  draw.line(P(1072, 158), P(1058, 164), stroke: 2pt + ink)
  draw.content(P(838, 30), anchor: "center", text(size: 18pt, fill: ink)[F])
  draw.content(P(1088, 160), anchor: "west", text(size: 18pt, fill: ink)[θ])
  // 正弦型曲线：峰值 (618,68)、过零点 (812,158)、谷值 (930,290)
  let c2 = range(0, 201).map(i => {
    let x = 562 + i * 2.5
    let y = 170 - 122 * calc.sin((x - 690) / 170)
    P(x, y)
  })
  draw.line(..c2, stroke: 2.4pt + ink)
})
