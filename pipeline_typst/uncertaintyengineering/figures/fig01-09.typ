// =====================================================================
// 图 1.9 —— 功能目标的三要素三角与多目标优化可行域
// 原图：pipeline_typst/uncertaintyengineering/figures/fig01-09.png（925×471 px）
// 画面：(a) 三角形：顶点可接受性=F3、左下努力=F1、右下可用性=F2，内部
// “系统的功能 g(x)≤0”；(b) 优化问题公式（最小化努力、最大化可用性与可接受性，
// 约束 g(x)≤0），下方为目标函数等值线、可行设计空间与最优设计点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 925
#set page(width: 14cm, height: 471 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 箭头线
#let arrow(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.1pt + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(x1, y1),
            P(x1 - 10 * ux + 5 * uy, y1 - 10 * uy - 5 * ux),
            P(x1 - 10 * ux - 5 * uy, y1 - 10 * uy + 5 * ux),
            close: true, fill: ink, stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(925, 471), fill: white, stroke: none)

  // ================ (a) 目标三角 ================
  // 灰色三角形
  draw.line(P(300, 80), P(120, 330), P(475, 330), close: true,
            fill: rgb("#e8e8e8"), stroke: 1.2pt + ink)
  // 三个方向的箭头
  draw.line(P(300, 92), P(300, 55), stroke: 1.2pt + ink)
  draw.line(P(300, 55), P(292, 68), P(308, 68), close: true, fill: ink, stroke: none)
  draw.line(P(140, 300), P(105, 345), stroke: 1.2pt + ink)
  draw.line(P(105, 345), P(120, 340), P(114, 330), close: true, fill: ink, stroke: none)
  draw.line(P(455, 300), P(490, 345), stroke: 1.2pt + ink)
  draw.line(P(490, 345), P(475, 340), P(481, 330), close: true, fill: ink, stroke: none)

  // 文字
  draw.content(P(300, 130), text(size: 11.5pt)[可接受性], anchor: "center")
  draw.content(P(300, 165), text(size: 11.5pt)[$= F_3$], anchor: "center")
  draw.content(P(120, 290), text(size: 11.5pt)[努力], anchor: "center")
  draw.content(P(120, 325), text(size: 11.5pt)[$= F_1$], anchor: "center")
  draw.content(P(480, 290), text(size: 11.5pt)[可用性], anchor: "center")
  draw.content(P(480, 325), text(size: 11.5pt)[$= F_2$], anchor: "center")
  draw.content(P(300, 250), text(size: 11.5pt)[系统的功能], anchor: "center")
  draw.content(P(300, 283), text(size: 11.5pt)[$g(x) <= 0$], anchor: "center")
  draw.content(P(300, 390), text(size: 12pt)[(a)], anchor: "center")

  // ================ (b) 优化公式与可行域 ================
  // 顶部公式文字
  draw.content(P(660, 40), text(size: 10pt)[最小化 努力], anchor: "center")
  draw.content(P(660, 74), text(size: 10pt)[最大化 可用性与可接受性], anchor: "center")
  draw.content(P(660, 110), text(size: 11pt)[$op("min")[F = {F_1, -F_2, -F_3}]$], anchor: "center")
  draw.content(P(660, 146), text(size: 10pt)[约束条件：系统的功能], anchor: "center")
  draw.content(P(660, 176), text(size: 10pt)[得以满足，即 $g(x) <= 0$。], anchor: "center")

  // 坐标轴
  let ax0 = 520
  let ay0 = 400
  arrow(ax0, ay0, 885, ay0)
  arrow(ax0, ay0, ax0, 215)
  draw.content(P(870, 425), text(size: 11pt)[$x_2$], anchor: "center")
  draw.content(P(500, 230), text(size: 11pt)[$x_1$], anchor: "center")

  // 可行设计空间（灰色曲边区域）
  let feas = ((555, 395), (565, 350), (595, 310), (640, 285), (700, 272),
              (760, 280), (810, 305), (838, 345), (846, 395), (836, 420), (555, 395))
  draw.line(..feas.map(p => P(p.at(0), p.at(1))), close: true,
            fill: rgb("#d8d8d8"), stroke: 1.2pt + ink)
  // 目标函数等值线（闭合椭圆）
  for i in range(4) {
    let rx = 40 + i * 22
    let ry = 28 + i * 16
    let pts = ()
    for k in range(0, 37) {
      let t = 2 * calc.pi * k / 36
      pts.push(P(680 - 15 + rx * calc.cos(t), 345 + ry * calc.sin(t)))
    }
    draw.line(..pts, close: true, stroke: 1.0pt + ink)
  }
  // 最优设计点
  draw.circle(P(610, 300), radius: 4.5 * u, fill: ink, stroke: none)
  draw.line(P(610, 300), P(650, 218), stroke: 0.9pt + ink)

  // 标注
  draw.content(P(740, 242), text(size: 10pt)[目标函数], anchor: "center")
  draw.content(P(768, 272), text(size: 10pt)[$F(x) = op("常数")$], anchor: "center")
  draw.content(P(770, 360), text(size: 10pt)[可行设计空间], anchor: "center")
  draw.content(P(768, 392), text(size: 10pt)[$g(x) <= 0$。], anchor: "center")
  draw.content(P(650, 196), text(size: 10pt)[最优设计点], anchor: "center")
  draw.content(P(660, 450), text(size: 12pt)[(b)], anchor: "center")
})
