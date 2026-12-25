// 图 4.3：留出集方法示意图
#import "../fig_common.typ": *
#let W = 1384
#let H = 321
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左侧所有观测（12 个小格 3 列 × 4 行）
  let ids = ("I40", "I5", "I82", "I12", "I33", "I19", "I7", "I60", "I100", "I23", "I48", "I95")
  for i in range(12) {
    let c = calc.rem(i, 3)
    let r = calc.floor(i / 3)
    let x = 8 + c * 45
    let y = 10 + r * 75
    rect(P, x, y, x + 42, y + 70, fill: white, stroke: black, w: 0.7pt)
    draw.content(P(x + 21, y + 35), text(font: sans-font, size: 7pt, rotate(-90deg, reflow: true, ids.at(i))), anchor: "center", padding: 0pt)
  }
  // 箭头到训练集
  arrow(P, 150, 150, 220, 95, w: 1.6pt, size: 5pt)
  arrow(P, 150, 165, 820, 235, w: 1.6pt, size: 5pt)
  // 训练集框
  rect(P, 225, 12, 760, 155, fill: rgb("#e8e8e8"), stroke: black, w: 1pt)
  draw.content(P(492, 40), text(font: sans-font, size: 14pt, "训练集"), anchor: "center", padding: 0pt)
  let tr = ("I40", "I5", "I82", "I12", "I33", "I19", "I7", "I60", "I100", "I23", "I48")
  for i in range(11) {
    let x = 245 + i * 45
    rect(P, x, 60, x + 40, 140, fill: white, stroke: black, w: 0.6pt)
    draw.content(P(x + 20, 100), text(font: sans-font, size: 8pt, rotate(-90deg, reflow: true, tr.at(i))), anchor: "center", padding: 0pt)
  }
  // 测试集框
  rect(P, 830, 175, 1378, 315, fill: rgb("#e8e8e8"), stroke: black, w: 1pt)
  draw.content(P(1104, 200), text(font: sans-font, size: 14pt, "测试集"), anchor: "center", padding: 0pt)
  let te = ("I45", "I88", "I15", "I70", "I31", "I99", "I52", "I11", "I64", "I27", "I83")
  for i in range(11) {
    let x = 850 + i * 45
    let l = if i == 0 { "I45" } else if i == 1 { "I88" } else { te.at(i) }
    rect(P, x, 225, x + 40, 300, fill: white, stroke: black, w: 0.6pt)
    draw.content(P(x + 20, 262), text(font: sans-font, size: 8pt, rotate(-90deg, reflow: true, l)), anchor: "center", padding: 0pt)
  }
  draw.content(P(120, 300), text(font: sans-font, size: 9pt, "全部观测"), anchor: "center", padding: 0pt)
})
