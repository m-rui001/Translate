// 图 5.14 误差函数曲线 erf(ζ/2)
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 9.0cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 988
#let ph = 686
#let u = 13.0 / pw
#let P(x, y) = (x * u, -y * u)
// 文字辅助：支持旋转与锚点
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
// 箭头辅助
#let arrow(a, b, stroke: 1.2pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图框
  draw.rect(P(88, 28), P(758, 512), stroke: 1.1pt)
  // 误差函数曲线 erf(x)，x 轴为 ζ/2（0→3），y 轴 0→1
  let errf(t) = {
    // 使用 Abramowitz-Stegun 近似
    let x = 2 * t
    let sgn = if x >= 0 { 1.0 } else { -1.0 }
    let ax = calc.abs(x)
    let tt = 1.0 / (1.0 + 0.3275911 * ax)
    let y = 1.0 - (((((1.061405429 * tt - 1.453152027) * tt) + 1.421413741) * tt - 0.284496736) * tt + 0.254829592) * tt * calc.exp(-ax * ax)
    sgn * y
  }
  let pts = ()
  for i in range(0, 121) {
    let t = i / 40.0
    let x = 88 + (758 - 88) * t / 3.0
    let y = 512 - (512 - 28) * errf(t)
    pts = pts + (P(x, y),)
  }
  draw.line(..pts, stroke: rgb("#5a1878") + 2.0pt)
  // 外框刻度（上下左右）
  let tick(x, y, dx, dy) = draw.line(P(x, y), P(x + dx, y + dy), stroke: 0.7pt)
  for t in range(0, 31) {
    let x = 88 + (758 - 88) * t / 30.0
    if calc.rem(t, 5) == 0 {
      tick(x, 28, 0, -14); tick(x, 512, 0, 14)
    } else {
      tick(x, 28, 0, -8); tick(x, 512, 0, 8)
    }
  }
  for j in range(0, 11) {
    let y = 512 - (512 - 28) * j / 10.0
    if calc.rem(j, 5) == 0 {
      tick(88, y, -14, 0); tick(758, y, 14, 0)
    } else {
      tick(88, y, -8, 0); tick(758, y, 8, 0)
    }
  }
  // 轴标签与刻度值
  L(48, 28, [1], size: 12pt)
  L(30, 272, [0.5], size: 12pt)
  L(52, 512, [0], size: 12pt)
  L(96, 545, [0], size: 12pt)
  L(308, 545, [1], size: 12pt)
  L(530, 545, [2], size: 12pt)
  L(752, 545, [3], size: 12pt)
  L(420, 620, $zeta \/ 2 = x \/ 2 sqrt(alpha t)$, size: 13pt)
  // 引线与标签 erf(ζ/2)
  arrow((410, 160), (340, 152))
  draw.line(P(410, 160), P(480, 228), stroke: 1.2pt)
  L(560, 228, $ "erf"(zeta \/ 2) $, size: 13pt)
})
