// 图 11.8 三条从 A 到 B 的声线（红/绿/蓝）及 C 点到各声线的垂足 E、F、X 与角度
#set page(width: 14cm, height: 11.12cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 796
#let H = 632
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let red = rgb("#c02020")
#let green = rgb("#1f7a2c")
#let blue = rgb("#2020a8")

// 过 A、B 的直线 y = 35 + (612-35)/(722-70)*(x-70)
#let yAB(x) = 35 + (577 / 652) * (x - 70)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴：水平轴与过 C 的竖直虚线
  draw.line(P(5, 337), P(780, 337), stroke: 1.3pt + ink, mark: (end: "stealth", fill: ink, scale: 0.8))
  draw.line(P(594, 15), P(594, 615), stroke: 1.2pt + ink, dash: "dashed")
  // A、B、C 三点
  draw.circle(P(70, 35), radius: 5 * u, fill: ink, stroke: none)
  draw.circle(P(722, 612), radius: 5 * u, fill: ink, stroke: none)
  draw.circle(P(594, 337), radius: 4 * u, fill: red, stroke: none)
  draw.content(P(48, 28), anchor: "east", text(size: 12pt, style: "italic")[A])
  draw.content(P(735, 620), anchor: "west", text(size: 12pt, style: "italic")[B])
  draw.content(P(600, 308), anchor: "west", text(size: 12pt, fill: red, style: "italic")[C])
  // 三条声线：红 A→C→B；绿 A→(520,355)→B；蓝 A→B
  draw.line(P(70, 35), P(594, 337), stroke: 1.5pt + red)
  draw.line(P(594, 337), P(722, 612), stroke: 1.5pt + red)
  draw.line(P(70, 35), P(520, 355), P(722, 612), stroke: 1.5pt + green)
  draw.line(P(70, 35), P(722, 612), stroke: 1.5pt + blue)
  // 垂足 E（红线上）、F（绿线上）、X（蓝线上）
  let E = (480, 271)
  let F = (558, 381)
  let X = (500, 416)
  draw.circle(P(E.at(0), E.at(1)), radius: 4 * u, fill: ink, stroke: none)
  draw.circle(P(F.at(0), F.at(1)), radius: 4 * u, fill: ink, stroke: none)
  draw.circle(P(X.at(0), X.at(1)), radius: 4 * u, fill: ink, stroke: none)
  draw.content(P(E.at(0) - 15, E.at(1) - 12), anchor: "east", text(size: 12pt, style: "italic")[E])
  draw.content(P(F.at(0) + 12, F.at(1) + 18), anchor: "west", text(size: 12pt, style: "italic")[F])
  draw.content(P(X.at(0) - 14, X.at(1) + 18), anchor: "east", text(size: 12pt, style: "italic")[X])
  // 自 C 到 E、F、X 的黑色垂线段
  draw.line(P(594, 337), P(E.at(0), E.at(1)), stroke: 1.6pt + ink)
  draw.line(P(594, 337), P(F.at(0), F.at(1)), stroke: 1.6pt + ink)
  draw.line(P(594, 337), P(X.at(0), X.at(1)), stroke: 1.6pt + ink)
  // 垂直小方块
  draw.line(..(P(E.at(0) + 12, E.at(1) + 6), P(E.at(0) + 22, E.at(1) + 19), P(E.at(0) + 10, E.at(1) + 25)), stroke: 1pt + ink)
  draw.line(..(P(F.at(0) - 16, F.at(1) - 12), P(F.at(0) + 0, F.at(1) - 4), P(F.at(0) + 8, F.at(1) - 20)), stroke: 1pt + ink)
  // 角度弧与 θ 标注
  // 竖直轴与 C→B 之间
  let a1 = ()
  for k in range(13) {
    let a = -90deg + k * 6.4deg
    a1.push(P(594 + 0 + 70 * calc.cos(a), 337 + 70 * calc.sin(a)))
  }
  draw.line(..a1, stroke: 1pt + ink)
  draw.content(P(632, 430), anchor: "center", text(size: 11pt)[$theta_t$])
  // 竖直向上与 C→E 之间
  let a2 = ()
  for k in range(11) {
    let a = 90deg - k * 7deg
    a2.push(P(594 + 75 * calc.cos(a), 337 - 75 * calc.sin(a)))
  }
  draw.line(..a2, stroke: 1pt + red)
  draw.content(P(520, 210), anchor: "center", text(size: 11pt, fill: red)[$theta_i$])
  // C→X 与 C→E 之间
  let a3 = ()
  for k in range(11) {
    let a = -170deg + k * 8deg
    a3.push(P(594 + 100 * calc.cos(a), 337 - 100 * calc.sin(a)))
  }
  draw.line(..a3, stroke: 1pt + ink)
  draw.content(P(475, 305), anchor: "center", text(size: 11pt)[$theta_i$])
  // C→X 与 C→B 之间
  let a4 = ()
  for k in range(12) {
    let a = -75deg + k * 11deg
    a4.push(P(594 + 120 * calc.cos(a), 337 - 120 * calc.sin(a)))
  }
  draw.line(..a4, stroke: 1pt + ink)
  draw.content(P(578, 468), anchor: "center", text(size: 11pt)[$theta_t$])
})
