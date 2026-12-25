// 图 12.10 偶极子几何：平面上相距 d/2 的正负点源与 +90°/−90° 轴、观测点 r、θ
#set page(width: 12.2cm, height: 9.41cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 542
#let H = 418
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let green = rgb("#2c7a3c")
#let blue = rgb("#2c3fa8")
#let red = rgb("#b02a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 绿色平行四边形平面
  draw.line(..(P(15, 315), P(180, 110), P(530, 110), P(350, 315)), close: true, stroke: 1.5pt + green)
  // 两个黑色角点
  draw.circle(P(180, 110), radius: 5 * u, fill: ink, stroke: none)
  draw.circle(P(350, 315), radius: 5 * u, fill: ink, stroke: none)
  // 红色竖直 +90/-90 轴（双箭头）
  draw.line(P(255, 230), P(255, 15), stroke: 1.4pt + red, mark: (end: "stealth", fill: red, scale: 0.75))
  draw.line(P(255, 230), P(255, 390), stroke: 1.4pt + red, mark: (end: "stealth", fill: red, scale: 0.75))
  draw.content(P(255, 8), anchor: "center", text(size: 10pt, fill: red)[$theta = +90°$])
  draw.content(P(255, 408), anchor: "center", text(size: 10pt, fill: red)[$theta = -90°$])
  // 水平线
  draw.line(P(170, 230), P(355, 230), stroke: 1.2pt + ink)
  draw.line(..(P(170, 230), P(170, 236)), stroke: 1.2pt + ink)
  // 上方正源（实线蓝圈 +）
  draw.circle(P(255, 180), radius: 15 * u, fill: white, stroke: 1.4pt + blue)
  draw.content(P(255, 180), anchor: "center", text(size: 12pt, fill: blue)[+])
  // 下方负源（虚线蓝圈 +）
  draw.circle(P(255, 285), radius: 15 * u, fill: white, stroke: 1.2pt + blue, dash: "dashed")
  draw.content(P(255, 285), anchor: "center", text(size: 12pt, fill: blue)[+])
  // 蓝色观测方向 r 与角度 θ
  draw.line(P(255, 230), P(525, 45), stroke: 1.4pt + blue, mark: (end: "stealth", fill: blue, scale: 0.75))
  draw.content(P(490, 62), anchor: "center", rotate(-34deg, reflow: true, text(size: 10.5pt, fill: blue)[r]))
  let arc = ()
  for k in range(15) {
    let a = -34deg + k * (34deg / 14)
    arc.push(P(255 + 92 * calc.cos(a), 230 - 92 * calc.sin(a)))
  }
  draw.line(..arc, stroke: 1.2pt + blue)
  draw.content(P(320, 212), anchor: "center", text(size: 10.5pt, fill: blue)[$theta$])
  // 左侧 d/2 尺寸箭头
  draw.line(P(198, 140), P(198, 175), stroke: 1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.65))
  draw.line(P(198, 190), P(198, 222), stroke: 1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.65))
  draw.content(P(185, 195), anchor: "east", text(size: 10pt)[$d \/ 2$])
  // 右侧 d/2 尺寸箭头
  draw.line(P(345, 238), P(345, 278), stroke: 1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.65))
  draw.line(P(345, 300), P(345, 270), stroke: 1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.65))
  draw.content(P(330, 282), anchor: "east", text(size: 10pt)[$d \/ 2$])
  // 下方负源到水平线的虚线
  draw.line(P(270, 285), P(365, 285), stroke: 0.9pt + ink, dash: "dashed")
})
