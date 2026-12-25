// 图 4.6：集合函数 f 与 g 的阶梯曲线及区间划分
#set page(width: 15cm, height: 7.94cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1510.0
#let PH = 799.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

// 画阶梯曲线：levels 各段高度，gx 为竖直分隔线位置
#let stairs(gx, levels, color, stroke: 1.8pt) = {
  for i in range(levels.len()) {
    let x0 = gx.at(i)
    let x1 = gx.at(i + 1)
    let y = levels.at(i)
    draw.line(P(x0, y), P(x1, y), stroke: stroke + color)
    if i + 1 < levels.len() {
      draw.line(P(x1, y), P(x1, levels.at(i + 1)), stroke: stroke + color)
    }
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(60, 30), P(60, 700), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.6))
  draw.line(P(60, 700), P(1470, 700), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.6))

  // 竖直分隔线（gamma_1..gamma_5）与 6 个区间
  let gx = (60, 300, 520, 760, 1020, 1245, 1470)
  for i in range(1, 6) {
    draw.line(P(gx.at(i), 90), P(gx.at(i), 700), stroke: 1.0pt)
    draw.content(P(gx.at(i), 745), anchor: "center", text(size: 13pt)[$gamma_#i$])
  }

  // 红色阶梯 f：从左到右递减（屏幕 y 增大）
  stairs(gx, (470, 470, 365, 365, 300, 250), rgb("#d13b3b"))
  // 蓝色阶梯 g：从高到低（屏幕 y 增大）
  stairs(gx, (640, 640, 580, 470, 470, 390), rgb("#3b6fd1"))

  // 标签与集合符号
  draw.content(P(1435, 210), anchor: "center", text(size: 13pt)[$f$])
  draw.content(P(1435, 360), anchor: "center", text(size: 13pt)[$g$])
  for i in range(6) {
    draw.content(P((gx.at(i) + gx.at(i + 1)) / 2, 655), anchor: "center", text(size: 13pt)[$G_#(i + 1)$])
  }
})
