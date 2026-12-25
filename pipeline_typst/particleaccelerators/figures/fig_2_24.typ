// 图 2.24  水平相空间（Y-Y'）闭合轨迹与坐标轴
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 9.5cm, height: 6.83cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 171
#let H = 123
#let u = 9.5 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框与坐标轴（点线）
  draw.rect(P(8, 8), P(164, 114), stroke: (paint: black, thickness: 0.5pt), fill: none)
  let axis = (paint: black, thickness: 0.5pt, dash: "dotted")
  draw.line(P(28, 12), P(28, 110), stroke: axis)
  draw.line(P(12, 62), P(160, 62), stroke: axis)
  // 刻度标注
  draw.content(P(26, 8), anchor: "center", text(4.5pt)[$Y'$])
  draw.content(P(165, 62), anchor: "west", text(4.5pt)[$Y$])
  for k in range(-3, 4) {
    draw.content(P(31 + k * 18, 66), anchor: "west", text(3.8pt)[$#k$])
  }
  // 上支：闭合轨道（自左轴上升至峰顶再下降）
  let top = ()
  for k in range(41) {
    let x = 30 + k * 122 / 40
    let t = k / 40
    let y = 62 - 46 * calc.sin(calc.pi * t) * (0.75 + 0.25 * t)
    top.push(P(x, y))
  }
  draw.line(..top, stroke: (paint: black, thickness: 0.8pt))
  // 下支：返回路径
  let bot = ()
  for k in range(41) {
    let x = 30 + k * 122 / 40
    let t = k / 40
    let y = 62 + 46 * calc.sin(calc.pi * t)
    bot.push(P(x, y))
  }
  draw.line(..bot, stroke: (paint: black, thickness: 0.8pt))
  // 右侧折返竖线
  draw.line(P(152, 16), P(152, 108), stroke: (paint: black, thickness: 0.5pt))
  // 箭头表示方向
  draw.line(P(60, 46), P(70, 34), stroke: (paint: black, thickness: 0.6pt),
    mark: (end: "stealth", fill: black, scale: 0.45))
})
