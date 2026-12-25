// =====================================================================
// 图 26.7 —— 从具体现实到意义与精神性的手绘概念流（CeTZ 手工重绘）
// 原图 1002×742 px；黑色手绘线条与手写体文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 12.0
#let PW = 1002
#let PH = 742
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Segoe Print", "Noto Sans SC"), size: 7pt, lang: "zh", style: "italic")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let ink = rgb("#222")
  let htxt(x, y, body, sz: 8pt) = draw.content(P(x, y), text(size: sz, fill: ink, body), anchor: "center")
  htxt(150, 80, [具体的现实], sz: 9pt)
  draw.content(P(35, 420), rotate(90deg, reflow: false, text(size: 10pt, fill: ink)[死亡]), anchor: "center")
  htxt(270, 430, [管理能力], sz: 8pt)
  htxt(470, 390, [可理解性], sz: 8pt)
  htxt(600, 450, [有意义], sz: 8pt)
  htxt(420, 560, [认知成长], sz: 8pt)
  // 左侧汇聚曲线
  for i in range(0, 5) {
    let y = 300 + i * 22
    draw.line(P(60, y), P(150, y - 40 + i * 28), P(280, 400), stroke: stroke(paint: ink, thickness: 1.1pt))
  }
  // 各股箭头
  draw.line(P(120, 380), P(330, 430), stroke: stroke(paint: ink, thickness: 1.2pt), mark: (end: "stealth", fill: ink, size: 4pt))
  draw.line(P(340, 430), P(420, 395), stroke: stroke(paint: ink, thickness: 1.2pt), mark: (end: "stealth", fill: ink, size: 4pt))
  draw.line(P(470, 430), P(540, 445), stroke: stroke(paint: ink, thickness: 1.2pt), mark: (end: "stealth", fill: ink, size: 4pt))
  draw.line(P(620, 450), P(730, 380), stroke: stroke(paint: ink, thickness: 1.2pt), mark: (end: "stealth", fill: ink, size: 4pt))
  draw.line(P(560, 520), P(700, 480), stroke: stroke(paint: ink, thickness: 1pt), mark: (end: "stealth", fill: ink, size: 4pt))
  // 右侧垂直概念列
  for (i, t) in ([基本事实], [来源], [灵性], [社会价值], [精神], [幻想]).enumerate() {
    draw.content(P(800 + calc.rem(i, 2) * 45, 330 + i * 48), rotate(90deg, reflow: false, text(size: 7.5pt, fill: ink, t)), anchor: "center")
  }
  draw.line(P(740, 350), P(770, 620), stroke: stroke(paint: ink, thickness: 1.2pt))
  draw.line(P(840, 340), P(820, 620), stroke: stroke(paint: ink, thickness: 1.2pt))
})
