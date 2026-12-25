// ============================================================
// 图 12-4：线性插值 l0(t)、l1(t) 与目标函数 f(t) 对比（左）；
// 右：二维插值曲线随 t 单调变化。
// 坐标沿用原图 849×342 像素。
// ============================================================
#set page(width: 849pt, height: 342pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 15pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(40, 95, 175)
#let red = rgb(205, 35, 55)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 342), fill: white, stroke: none)

  // ---------- 左图 ----------
  // 坐标轴
  draw.line(P(75, 300), P(420, 300), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.75, fill: black))
  draw.line(P(75, 300), P(75, 28), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.75, fill: black))
  // l0 与 l1
  draw.line(P(78, 212), P(352, 55), stroke: 1.8pt + blue)
  draw.line(P(78, 286), P(358, 160), stroke: 1.8pt + blue)
  // f(t) 曲线：先下凹后陡升
  let fpts = ()
  for i in range(41) {
    let t = i / 40
    let x = 78 + 274 * t
    let y = 192 + 44 * (1 - t) * calc.sin(t * 3.1) - 138 * calc.pow(t, 3.3)
    fpts += (P(x, y),)
  }
  draw.line(..fpts, stroke: 2.2pt + red)
  // 标签
  draw.content(P(360, 52), anchor: "west", text(size: 16pt, fill: blue)[$l_0 (t)$])
  draw.content(P(360, 98), anchor: "west", text(size: 16pt, fill: red)[$f(t)$])
  draw.content(P(362, 160), anchor: "west", text(size: 16pt, fill: blue)[$l_1 (t)$])

  // ---------- 右图 ----------
  draw.line(P(470, 300), P(812, 300), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.75, fill: black))
  draw.line(P(470, 300), P(470, 28), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.75, fill: black))
  // 三条下降曲线（红略曲、蓝两条直线）
  draw.line(P(480, 84), P(790, 270), stroke: 1.8pt + blue)
  draw.line(P(480, 100), P(790, 290), stroke: 1.8pt + blue)
  let rpts = ()
  for i in range(41) {
    let t = i / 40
    let x = 480 + 310 * t
    let y = 92 + 196 * calc.pow(t, 0.86)
    rpts += (P(x, y),)
  }
  draw.line(..rpts, stroke: 2.2pt + red)

  draw.line(P(14, 322), P(836, 322), stroke: 4pt + rgb(0, 71, 49))
})
