// 图 1.4：恢复力曲线的放大细节（左：F(x) 与 x₀ 处的快速下跌；右：F(θ) 的正弦型恢复力）
#set page(width: 14cm, height: 4.5cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 16pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 357
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左图：F(x) =====
  draw.line(P(50, 345), P(50, 8), stroke: 2.2pt + ink)
  draw.line(P(50, 8), P(42, 24), stroke: 2.2pt + ink)
  draw.line(P(50, 8), P(58, 24), stroke: 2.2pt + ink)
  draw.line(P(50, 178), P(458, 178), stroke: 2.2pt + ink)
  draw.line(P(458, 178), P(444, 172), stroke: 2.2pt + ink)
  draw.line(P(458, 178), P(444, 184), stroke: 2.2pt + ink)
  draw.content(P(28, 32), anchor: "center", text(size: 20pt, fill: ink)[F])
  draw.content(P(485, 180), anchor: "center", text(size: 20pt, fill: ink)[x])
  let fx = ((140, 10), (150, 32), (165, 62), (185, 95), (210, 128), (240, 155), (265, 178),
    (290, 198), (315, 230), (338, 265), (352, 292), (360, 307))
  draw.line(..fx.map(((x, y)) => P(x, y)), stroke: 2.4pt + ink)
  draw.line(P(360, 307), P(360, 188), stroke: 2.4pt + ink)
  draw.line(P(360, 188), P(450, 186), stroke: 2.2pt + ink)
  draw.line(P(265, 170), P(265, 186), stroke: 2pt + ink)
  draw.content(P(278, 214), anchor: "center", text(size: 19pt, style: "italic", fill: ink)[x₀])

  // ===== 右图：F(θ) =====
  draw.line(P(820, 345), P(820, 8), stroke: 2.2pt + ink)
  draw.line(P(820, 8), P(812, 24), stroke: 2.2pt + ink)
  draw.line(P(820, 8), P(828, 24), stroke: 2.2pt + ink)
  draw.line(P(580, 180), P(1092, 180), stroke: 2.2pt + ink)
  draw.line(P(1092, 180), P(1078, 174), stroke: 2.2pt + ink)
  draw.line(P(1092, 180), P(1078, 186), stroke: 2.2pt + ink)
  draw.content(P(842, 32), anchor: "center", text(size: 20pt, fill: ink)[F])
  draw.content(P(1105, 180), anchor: "center", text(size: 20pt, fill: ink)[θ])
  let fth = ((580, 94), (598, 82), (620, 76), (645, 74), (675, 78), (710, 89), (745, 107),
    (780, 135), (820, 180), (860, 232), (900, 285), (935, 306), (960, 313), (990, 311),
    (1025, 300), (1055, 288), (1090, 282))
  draw.line(..fth.map(((x, y)) => P(x, y)), stroke: 2.4pt + ink)
})
