// =====================================================================
// 图 5.3 —— 欠阻尼二阶系统的瞬态响应（衰减振荡）
// 原图：figures/fig05-03.png（922×592 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let Hpx = 592
#let u = W / 922
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(922, 592), fill: white, stroke: none)

  // 坐标轴
  let x0 = 170
  let y0 = 340
  draw.line(P(x0, 480), P(x0, 160), stroke: 2.2pt)
  draw.line(P(x0, 480), P(x0 + 620, 480), stroke: 2.2pt)
  draw.line(P(x0, 160), P(x0 - 10, 185), stroke: 2.2pt)
  draw.line(P(x0, 160), P(x0 + 10, 185), stroke: 2.2pt)
  draw.line(P(x0 + 620, 480), P(x0 + 592, 471), stroke: 2.2pt)
  draw.line(P(x0 + 620, 480), P(x0 + 592, 489), stroke: 2.2pt)
  draw.content(P(x0 - 25, 145), text(size: fs(26))[$x$], anchor: "center")
  draw.content(P(x0 + 660, 480), text(size: fs(26))[$t$], anchor: "center")
  draw.content(P(x0 - 25, y0), text(size: fs(26))[0], anchor: "center")
  // 零线
  draw.line(P(x0, y0), P(x0 + 640, y0), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))

  // 指数衰减包络（上下两条虚线）
  let ptsU = ()
  let ptsL = ()
  for i in range(41) {
    let t = i / 40
    let x = x0 + t * 600
    let env = 175 * calc.exp(-2.2 * t)
    ptsU.push(P(x, y0 - env))
    ptsL.push(P(x, y0 + env))
  }
  draw.line(..ptsU, curve: "catmull-rom", stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  draw.line(..ptsL, curve: "catmull-rom", stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))

  // 振荡响应曲线（从 x=0 出发，先向下）
  let pts = ()
  for i in range(81) {
    let t = i / 80
    let x = x0 + t * 600
    let env = 175 * calc.exp(-2.2 * t)
    let y = y0 + env * calc.sin(t * 3 * calc.pi - 0.15)
    pts.push(P(x, y))
  }
  draw.line(..pts, curve: "catmull-rom", stroke: 3pt)
})
