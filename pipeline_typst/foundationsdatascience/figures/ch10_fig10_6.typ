// 图 10.6：非凸目标函数曲线及三个箭头方向（梯度/迭代方向示意）
#set page(width: 13cm, height: 8.43cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 684.0
#let PH = 444.0
#let u = 13cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 波浪曲线：从左下上升、多次起伏、右端陡升
  let pts = (
    (10, 235), (55, 185), (100, 170), (140, 235), (175, 310),
    (205, 330), (235, 285), (270, 210), (300, 120), (335, 125),
    (370, 200), (405, 310), (435, 400), (470, 420), (505, 405),
    (540, 360), (575, 335), (610, 345), (645, 370), (665, 340),
    (680, 280), (688, 150), (692, 20),
  )
  draw.line(..pts.map(p => P(..p)), stroke: 1.8pt)

  // 三个箭头（形成回路）
  let a = (115, 238)
  let b = (265, 130)
  let c = (235, 190)
  draw.line(P(..a), P(b.at(0) - 5, b.at(1) + 5), stroke: 1.6pt, mark: (end: "stealth", fill: black, scale: 0.9))
  draw.line(P(..c), P(a.at(0) + 5, a.at(1) - 2), stroke: 1.6pt, mark: (end: "stealth", fill: black, scale: 0.9))
  draw.line(P(..c), P(b.at(0) - 8, b.at(1) + 18), stroke: 1.6pt, mark: (end: "stealth", fill: black, scale: 0.9))
})
