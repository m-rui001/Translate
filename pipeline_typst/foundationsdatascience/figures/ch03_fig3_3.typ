// 图 3.3：两个主成分方向示意（左：数据方差方向不与坐标轴重合；右：已旋转到坐标轴）
#set page(width: 16cm, height: 6.4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1522.0
#let PH = 609.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#let rot-ellipse(cx, cy, rx, ry, angle, stroke: 1.1pt) = {
  let a = angle * calc.pi / 180
  let pts = range(0, 73).map(i => {
    let t = i / 72 * 2 * calc.pi
    let x = rx * calc.cos(t) * calc.cos(a) - ry * calc.sin(t) * calc.sin(a)
    let y = rx * calc.cos(t) * calc.sin(a) + ry * calc.sin(t) * calc.cos(a)
    P(cx + x, cy - y)
  })
  draw.line(..pts, stroke: stroke, fill: none, close: true)
}

#let dashed-arrow(a, b) = draw.line(a, b, stroke: (paint: black, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: black, scale: 0.6))

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左图 ----------
  draw.line(P(180, 20), P(180, 585), stroke: 1.0pt)
  draw.line(P(15, 490), P(760, 490), stroke: 1.0pt)
  rot-ellipse(435, 255, 172, 60, 28)
  dashed-arrow(P(180, 490), P(565, 115))

  // ---------- 右图 ----------
  draw.line(P(1248, 300), P(1248, 590), stroke: 1.0pt)
  draw.line(P(950, 490), P(1495, 490), stroke: 1.0pt)
  rot-ellipse(1248, 490, 165, 75, 0)
  dashed-arrow(P(1248, 490), P(1490, 478))
})
