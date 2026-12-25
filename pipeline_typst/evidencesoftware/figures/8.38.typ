// =====================================================================
// 图 8.38 —— 500,000 个输入中发生失效的输入用例（上：线性 x；下：对数 x）
// 原图：figures/8.38.png（761×620 px）
// 六条彩色曲线分别代表不同失效类别/累计失效数（示意近似）。
// 横轴：输入用例序号；纵轴：失效输入数。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.5
#let u = W / 761
#set page(width: W*1cm, height: 620 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let cols = (rgb("#D04040"), rgb("#E08020"), rgb("#28A040"), rgb("#20A0C0"), rgb("#3060D0"), rgb("#8040A0"))

#context canvas({
  draw.rect(P(0, 0), P(761, 620), fill: white, stroke: none)
  // 上面板（线性）
  draw.line(P(80, 30), P(80, 260), stroke: 1.1pt + K)
  draw.line(P(80, 260), P(420, 260), stroke: 1.1pt + K)
  for i in range(6) {
    let v = 10 + i * 1.2
    let pts = ()
    for j in range(40) {
      let t = j / 39
      let y = 250 - (v + 4 * calc.sin(j * 0.4 + i)) * 2.0 * (1 - calc.exp(-4 * t))
      pts.push(P(90 + t * 320, y))
    }
    for j in range(39) { draw.line(pts.at(j), pts.at(j + 1), stroke: 1.1pt + cols.at(i)) }
  }
  draw.content(P(250, 290), [输入用例序号（线性）], anchor: "center")
  // 下面板（对数）
  draw.line(P(80, 340), P(80, 570), stroke: 1.1pt + K)
  draw.line(P(80, 570), P(420, 570), stroke: 1.1pt + K)
  for i in range(6) {
    let pts = ()
    for j in range(40) {
      let t = calc.exp(calc.ln(10) * j / 39 * 4.0) / 10000
      let y = 560 - (10 + i * 1.2 + 3 * calc.sin(j * 0.5 + i)) * 2.4 * calc.min(1, 0.15 + t)
      pts.push(P(90 + j * 8, y))
    }
    for j in range(39) { draw.line(pts.at(j), pts.at(j + 1), stroke: 1.1pt + cols.at(i)) }
  }
  draw.content(P(250, 600), [输入用例序号（对数）], anchor: "center")
  // 右侧图例（仅示意，原图为英文标签）
  let labs = ("失效 A", "失效 B", "失效 C", "失效 D", "失效 E", "失效 F")
  for i in range(6) {
    draw.line(P(470, 70 + i * 40), P(500, 70 + i * 40), stroke: 1.5pt + cols.at(i))
    draw.content(P(506, 70 + i * 40), text(size: 8pt)[#labs.at(i)], anchor: "west")
  }
})
