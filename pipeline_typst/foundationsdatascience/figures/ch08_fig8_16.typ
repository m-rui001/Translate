// 图 8.16：顶点 i 的期望度数 d_i(t) 随顶点编号 i 的衰减与阈值 d
#set page(width: 16cm, height: 5.78cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1731.0
#let PH = 625.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(248, 10), P(248, 490), stroke: 1.2pt)
  draw.line(P(248, 490), P(1710, 490), stroke: 1.2pt)

  // 曲线：δ sqrt(t/i)，随 i 增大下降
  let pts = range(0, 81).map(i => {
    let t = i / 80
    // 从左上角 (248, 20) 平滑下降到 (1700, 430)
    let x = 248 + t * 1450
    let y = 25 + 390 * calc.sqrt(t)
    P(x, y)
  })
  draw.line(..pts, stroke: 1.2pt)

  // 水平虚线 y = d
  draw.line(P(248, 345), P(1710, 345), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))
  draw.content(P(225, 345), anchor: "center", text(size: 14pt)[$d$])

  // 竖直虚线：i = δ²t/d²
  draw.line(P(1210, 410), P(1210, 560), stroke: (paint: black, thickness: 1.0pt, dash: "dotted"))

  // 两个花括号（d_i(t) > d 与 d_i(t) < d）
  draw.line(P(260, 455), P(275, 440), P(700, 440), P(725, 425), P(750, 440), P(1160, 440), P(1180, 455), stroke: 3.0pt)
  draw.line(P(1225, 455), P(1240, 440), P(1420, 440), P(1445, 425), P(1470, 440), P(1680, 440), P(1700, 455), stroke: 3.0pt)

  // 曲线标签 δ sqrt(t/i)
  draw.content(P(680, 290), anchor: "center", text(size: 15pt)[$delta sqrt(t/i)$])
  draw.line(P(560, 290), P(610, 290), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.7))

  // d_i(t) 与 d 的比较
  draw.content(P(640, 390), anchor: "center", text(size: 15pt)[$d_i (t) > d$])
  draw.content(P(1385, 390), anchor: "center", text(size: 15pt)[$d_i (t) < d$])

  // 坐标标签
  draw.content(P(140, 290), anchor: "center", text(size: 15pt)[
    expected \
    degree
  ])
  draw.content(P(300, 560), anchor: "center", text(size: 14pt)[$i = 1, 2, 3$])
  draw.content(P(1210, 560), anchor: "center", text(size: 14pt)[$i = frac(delta^2, d^2) t$])
  draw.content(P(1650, 560), anchor: "center", text(size: 14pt)[$i = t$])
  draw.content(P(980, 595), anchor: "center", text(size: 15pt)[$arrow.l.r$ 顶点编号 $arrow.r.l$])
})
