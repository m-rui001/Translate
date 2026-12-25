// 图 6.8 均匀水平流场中的流线 ψ = u∞ y
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 9.07cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 928
#let ph = 701
#let u = 12.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 坐标轴
  arrow((150, 550), (150, 55), stroke: 3.2pt)
  L(128, 45, [y], size: 14pt)
  arrow((150, 550), (830, 550), stroke: 3.2pt)
  L(845, 555, [x], size: 14pt)
  // 原点 0
  L(92, 548, [0], size: 14pt)
  // 5 条水平流线，y 刻度 1..5
  for k in range(1, 6) {
    let y = 550 - k * 88
    draw.line(P(138, y), P(660, y), stroke: 1.2pt)
    draw.line(P(138, y), P(162, y), stroke: 3.0pt)
    L(88, y, str(k), size: 15pt)
    arrow((640, y), (700, y), stroke: 3.2pt)
    // 流函数标签
    if k == 1 {
      L(775, y, $psi = u_infinity$, size: 16pt)
    } else {
      L(785, y, $psi = #k u_infinity$, size: 16pt)
    }
  }
})
