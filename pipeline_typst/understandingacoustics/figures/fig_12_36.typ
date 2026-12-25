// 图 12.36 圆形活塞近场几何：活塞半径 a、观察点 b、到远场点距离 R 与球面波前 λ、λ/2 关系
#set page(width: 12.2cm, height: 9.70cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 717
#let H = 570
#let u = 12.2 / W * 1cm
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#3a7ac0")
#let red = rgb("#c02a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 活塞（竖直矩形）
  draw.rect(P(57, 80), P(110, 548), fill: white, stroke: 1.8pt + ink)
  // 尺寸 a（左侧）
  draw.line(P(22, 80), P(22, 500), stroke: 1.1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.7))
  draw.line(P(22, 80), P(50, 80), stroke: 1pt + ink)
  draw.line(P(22, 500), P(50, 500), stroke: 1pt + ink)
  draw.content(P(30, 290), anchor: "center", text(size: 12pt)[a])
  // 尺寸 b（观察点距边）
  draw.line(P(80, 228), P(80, 300), stroke: 1.1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.65))
  draw.content(P(92, 270), anchor: "center", text(size: 12pt)[b])
  // 远场点 F
  let F = (690, 300)
  // 三条黑色射线
  draw.line(P(112, 85), P(F.at(0), F.at(1)), stroke: 1.3pt + ink)
  draw.line(P(112, 225), P(F.at(0), F.at(1)), stroke: 1.3pt + ink)
  draw.line(P(112, 545), P(F.at(0), F.at(1)), stroke: 1.3pt + ink)
  // 水平距离 R
  draw.line(P(112, 300), P(680, 300), stroke: 1.3pt + ink)
  draw.content(P(370, 285), anchor: "center", text(size: 12pt)[R])
  // 蓝色球面波前弧（以 F 为圆心）
  let R0 = 578
  let arc = ()
  for k in range(61) {
    let a = 180deg + (k - 30) * 0.9deg
    arc.push(P(F.at(0) + R0 * calc.cos(a), F.at(1) + R0 * calc.sin(a)))
  }
  draw.line(..arc, stroke: 1.5pt + blue)
  // 虚线斜线（从中心点到波前上方）
  draw.line(P(112, 300), P(315, 18), stroke: 1.1pt + ink, dash: "dashed")
  // 红色 λ 与 λ/2 标注
  draw.line(P(107, 28), P(145, 52), stroke: 1.1pt + red, mark: (end: "stealth", fill: red, scale: 0.65))
  draw.line(P(285, 60), P(250, 100), stroke: 1.1pt + red, mark: (end: "stealth", fill: red, scale: 0.65))
  draw.content(P(178, 60), anchor: "center", rotate(55deg, reflow: true, text(size: 11pt, fill: red)[$lambda$]))
  draw.line(P(115, 172), P(150, 205), stroke: 1.1pt + red, mark: (end: "stealth", fill: red, scale: 0.65))
  draw.line(P(250, 178), P(215, 218), stroke: 1.1pt + red, mark: (end: "stealth", fill: red, scale: 0.65))
  draw.content(P(165, 182), anchor: "center", rotate(55deg, reflow: true, text(size: 11pt, fill: red)[$lambda \/ 2$]))
})
