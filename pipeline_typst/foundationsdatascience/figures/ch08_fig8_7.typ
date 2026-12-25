// 图 8.7：由根、内部节点与叶枝构成的树（顶部四叉、左右下各三叉）
#set page(width: 10cm, height: 8.78cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 490.0
#let PH = 430.0
#let u = 10cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 顶部四叉汇合点
  let top = (245, 128)
  for (x2, y2) in ((162, 52), (220, 42), (270, 42), (330, 52)) {
    draw.line(P(..top), P(x2, y2), stroke: 1.2pt)
  }

  // 四个黑色节点
  let n1 = (245, 190)
  let n2 = (245, 252)
  let n3 = (195, 282)
  let n4 = (295, 282)
  draw.line(P(..top), P(..n1), stroke: 1.2pt)
  draw.line(P(..n1), P(..n2), stroke: 1.2pt)
  draw.line(P(..n2), P(..n3), stroke: 1.2pt)
  draw.line(P(..n2), P(..n4), stroke: 1.2pt)
  for p in (n1, n2, n3, n4) {
    draw.circle(P(..p), radius: 14 * u, fill: black)
  }

  // 左下三叉
  for (x2, y2) in ((15, 300), (45, 380), (85, 420)) {
    draw.line(P(..n3), P(x2, y2), stroke: 1.2pt)
  }
  // 右下三叉
  for (x2, y2) in ((470, 300), (445, 380), (405, 420)) {
    draw.line(P(..n4), P(x2, y2), stroke: 1.2pt)
  }
})
