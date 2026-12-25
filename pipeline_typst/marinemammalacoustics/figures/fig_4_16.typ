// 图 4.16：目标探测距离实验装置示意
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 709
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 水池、海豚、目标、水听器与距离标注
  box(P, 70, 70, 1070, 620, fill: rgb("#e8f4f8"), stroke: luma(50), sw: 1pt)
  ln(P, ((70, 90), (1070, 90)), paint: rgb("#2a6a9a"), thick: 1.2pt)
  // 海豚（左侧）
  curve(P, ((210, 310), (280, 250), (370, 260), (440, 310), (420, 370), (350, 400), (270, 390), (220, 360)), n: 10, paint: ink, thick: 1.2pt)
  poly(P, ((210, 310), (280, 250), (370, 260), (440, 310), (420, 370), (350, 400), (270, 390), (220, 360)), fill: rgb("#8fb4c9"), stroke: ink, sw: 0.8pt)
  poly(P, ((440, 310), (500, 280), (490, 330), (510, 350), (445, 340)), fill: rgb("#8fb4c9"), stroke: ink, sw: 0.8pt)
  circ(P, 270, 320, 4, fill: ink, stroke: none)
  tx(P, 330, 430, "海豚", size: 9pt)
  // 目标（右侧）
  circ(P, 880, 330, 40, fill: luma(180), stroke: ink, sw: 1pt)
  circ(P, 880, 330, 14, fill: luma(230), stroke: ink, sw: 0.7pt)
  tx(P, 880, 400, "目标", size: 9pt)
  // 水听器
  for item in ((0, 560), (1, 610)) {
    let (k, x) = item
    ln(P, ((x, 90), (x, 420)), paint: ink, thick: 0.8pt)
    circ(P, x, 430, 9, fill: white, stroke: red, sw: 1pt)
  }
  tx(P, 585, 480, "水听器", size: 8pt)
  // 声线（点击）
  arr(P, 450, 310, 840, 325, paint: red, thick: 1pt)
  arr(P, 840, 335, 450, 325, paint: red, thick: 1pt, dash: "dashed")
  // 距离标注
  arr(P, 480, 555, 860, 555, paint: ink, thick: 0.8pt, both: true)
  tx(P, 670, 540, "探测距离", size: 9pt)
  arr(P, 300, 555, 450, 555, paint: ink, thick: 0.8pt, both: true)
  tx(P, 375, 540, "声源至目标", size: 8pt)
  // 刻度/文字
  for k in range(0, 11) {
    let x = 70 + k * 100
    ln(P, ((x, 620), (x, 630)), paint: ink, thick: 0.6pt)
    tx(P, x, 650, str(k), size: 7pt)
  }
  tx(P, 570, 685, "距离 (m)", size: 9pt)
})
