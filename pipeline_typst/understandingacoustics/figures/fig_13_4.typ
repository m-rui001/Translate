// 图 13.4：斜入射声波在壁面处的几何关系（入射角 θ、声程 c·dt）
#set page(width: 8.75cm, height: 12.14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 22pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 341
#let H = 473
#let u = 8.75 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 灰色壁面（竖直板）
  draw.rect(P(100, 10), P(125, 405), fill: luma(130), stroke: 1.4pt + ink)
  // 虚线辅助框
  let dash = (paint: ink, thickness: 1.2pt, dash: (6pt, 4pt))
  draw.line(P(125, 12), P(190, 12), stroke: dash)
  draw.line(P(190, 12), P(190, 410), stroke: dash)
  draw.line(P(125, 412), P(190, 412), stroke: dash)

  // 水平参考线与入射声线（箭头指向壁面）
  draw.line(P(125, 202), P(338, 202), stroke: 1.8pt + ink)
  draw.line(P(125, 200), P(335, 50), stroke: 1.6pt + ink)
  // 入射方向箭头（在壁面处）
  draw.line(P(125, 200), P(148, 188), stroke: 1.6pt + ink)
  draw.line(P(125, 200), P(150, 205), stroke: 1.6pt + ink)

  // 角度 θ 圆弧（圆心在壁面与水平线交点，半径 205）
  let arc = range(0, 31).map(i => {
    let a = i / 30 * 35.8deg
    P(125 + 205 * calc.cos(a), 202 - 205 * calc.sin(a))
  })
  draw.line(..arc, stroke: 1.4pt + ink)
  let tip = arc.last()
  draw.line(tip, P(291, 62), stroke: 1.4pt + ink)
  draw.line(tip, P(272, 78), stroke: 1.4pt + ink)
  draw.content(P(318, 150), anchor: "center", text(size: 30pt, fill: ink)[θ])

  // 底部声程标注 c·dt（两箭头夹出水平距离）
  draw.line(P(125, 405), P(125, 470), stroke: 1.4pt + ink)
  draw.line(P(190, 412), P(190, 470), stroke: 1.4pt + ink)
  draw.line(P(82, 430), P(125, 430), stroke: 1.6pt + ink)
  draw.line(P(125, 430), P(108, 423), stroke: 1.6pt + ink)
  draw.line(P(125, 430), P(108, 437), stroke: 1.6pt + ink)
  draw.line(P(192, 430), P(252, 430), stroke: 1.6pt + ink)
  draw.line(P(192, 430), P(209, 423), stroke: 1.6pt + ink)
  draw.line(P(192, 430), P(209, 437), stroke: 1.6pt + ink)
  draw.content(P(30, 450), anchor: "center", text(size: 24pt, fill: ink)[c dt])
})
