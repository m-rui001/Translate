// 图 8.9 自然对流中 ΔT 平均值随 x/L 的变化（均匀热流壁）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 9.72cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1297
#let ph = 939
#let u = 13.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.5pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图框：x/L ∈ [0,1]，ΔT/C ∈ [0,1]
  let x0 = 250.0
  let x1 = 1130.0
  let yt = 75.0
  let yb = 790.0
  let X(r) = x0 + (x1 - x0) * r
  let Y(v) = yb - (yb - yt) * v
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.4pt)
  // x 轴刻度：0,0.5,1.0 主；每 0.1 中，每 0.05 小
  for k in range(0, 21) {
    let v = k * 0.05
    let xx = X(v)
    let h = if k == 0 or k == 10 or k == 20 { 36.0 } else if calc.even(k) { 26.0 } else { 14.0 }
    draw.line(P(xx, yb), P(xx, yb + h), stroke: 2.0pt)
    draw.line(P(xx, yt), P(xx, yt - (if k == 0 or k == 10 or k == 20 { 30.0 } else if calc.even(k) { 22.0 } else { 12.0 })), stroke: 2.0pt)
  }
  L(X(0) - 8, yb + 65, [0], size: 16pt)
  L(X(0.5), yb + 65, [0.5], size: 16pt)
  L(X(1.0), yb + 65, [1.0], size: 16pt)
  L((x0 + x1) / 2, yb + 125, [无量纲位置 x/L], size: 16pt)
  // y 轴刻度 0.1..1.0
  for k in range(0, 21) {
    let v = k * 0.05
    let yy = Y(v)
    let h = if k == 0 or k == 10 or k == 20 { 36.0 } else if calc.even(k) { 26.0 } else { 14.0 }
    draw.line(P(x0, yy), P(x0 + h, yy), stroke: 2.0pt)
    draw.line(P(x1, yy), P(x1 - h, yy), stroke: 2.0pt)
  }
  L(x0 - 40, Y(1.0), [1.0], size: 16pt)
  L(x0 - 40, Y(0.5), [0.5], size: 16pt)
  L(x0 - 25, Y(0.0) + 6, [0], size: 16pt)
  L(120, Y(0.4), [$Delta T \/ C$], size: 17pt)
  // 曲线 ΔT/C = (x/L)^(1/5)
  let pts = ()
  for i in range(0, 101) {
    let r = i / 100.0
    let v = calc.pow(r, 0.2)
    pts.push((X(r), Y(v)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 3.2pt)
  // 水平虚线：平均 0.8333 与 x/L=0.5 处 0.8706
  draw.line(P(x0, Y(0.8333)), P(x1, Y(0.8333)), stroke: 2.2pt, dash: (26pt, 12pt))
  draw.line(P(x0, Y(0.8706)), P(x1, Y(0.8706)), stroke: 2.2pt, dash: (26pt, 12pt))
  // x/L=0.5 竖虚线
  draw.line(P(X(0.5), Y(0.8706)), P(X(0.5), Y(0.0)), stroke: 2.0pt, dash: (16pt, 10pt))
  // 右上标注数值
  L(x1 + 125, Y(0.8706), [0.8706], size: 17pt)
  L(x1 + 125, Y(0.8333), [0.8333], size: 17pt)
  // 左上标注（带引线）
  L(60, 105, [$Delta T (x \/ L = 1 \/ 2) \/ C$], size: 16pt)
  draw.line(P(45, 160), P(240, 160), P(300, 210), stroke: 2.2pt)
  L(200, 290, [$overline(Delta T) \/ C$], size: 16pt)
  draw.line(P(140, 330), P(240, 330), P(300, 350), stroke: 2.2pt)
  // 公式标注
  L(800, 490, [$Delta T = C (x\/L)^(1\/5)$], size: 16pt)
  draw.line(P(760, 470), P(650, 470), P(520, 340), stroke: 2.2pt)
  arrow((650, 470), (505, 320), stroke: 2.2pt)
})
