// 图 13.8　类氢离子平均电场强度 ⟨|E|⟩ 随核电荷数 Z 的变化（Schwinger 极限）
// 实线 1s₁/₂、虚线 2s₁/₂；红点与连线标出 ²⁸Si¹³⁺ 与 ²⁰⁸Pb⁸¹⁺ 的位置。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 904
#let H = 719
#let w-cm = 9.5
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 3.6pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let red = rgb("#cc1f1f")
  // 绘图区：左 96 右 880；上 28 下 602
  let X(z) = 96 + z / 90 * 784
  let Y(e) = 602 - (e - 10) / 7 * 574
  // Schwinger 极限灰色带（>16.2）
  draw.rect(P(96, 28), P(880, Y(16.15)), fill: rgb("#9a9a9a"), stroke: none)
  draw.rect(P(96, 28), P(880, 602), stroke: 1.6pt + ink, fill: none)
  draw.line(P(96, Y(16.15)), P(880, Y(16.15)), stroke: (paint: ink, thickness: 1.2pt, dash: "dashed"))
  draw.content(P(560, 62), text(size: 6.8pt, fill: white)[Schwinger 极限])
  // x 轴：nuclear charge Z 0..90，主刻度每 20
  for k in range(0, 10) {
    let z = k * 10
    let len = if calc.rem(k, 2) == 0 { 16 } else { 8 }
    draw.line(P(X(z), 602), P(X(z), 602 - len), stroke: 1.1pt + ink)
    draw.line(P(X(z), 28), P(X(z), 28 + len), stroke: 1.1pt + ink)
  }
  for z in (0, 20, 40, 60, 80) {
    draw.content(P(X(z), 634), text(size: 6pt)[#z])
  }
  draw.content(P(488, 676), text(size: 6.4pt)[核电荷数 $Z$])
  // y 轴：10..17
  for k in range(10, 18) {
    draw.line(P(96, Y(k)), P(112, Y(k)), stroke: 1.1pt + ink)
    draw.content(P(68, Y(k)), text(size: 6pt)[#k])
  }
  draw.content(P(36, 330), text(size: 6pt, rotate(-90deg, reflow: true)[平均电场 ⟨|E|⟩ / V/cm]))

  // 1s 曲线：从 (1,10) 快速上升，渐近 sqrt 型
  let c1 = ()
  for k in range(0, 91) {
    let z = k
    let e = calc.min(16.3, 10.0 + 2.6 * calc.sqrt(z) * 0.95 - 0.0006 * z * z + 0.0035 * z)
    c1.push(P(X(z), Y(10 + (e - 10))))
  }
  draw.line(..c1, stroke: 1.5pt + ink)
  // 2s 曲线：更低更平缓
  let c2 = ()
  for k in range(0, 91) {
    let z = k
    let e = 10.0 + 2.15 * calc.sqrt(z) * 0.93 - 0.0004 * z * z + 0.0012 * z
    c2.push(P(X(z), Y(calc.min(15.8, e))))
  }
  draw.line(..c2, stroke: (paint: ink, thickness: 1.4pt, dash: "dashed"))
  // 轨道标签
  draw.content(P(X(29), Y(14.55)), text(size: 6.4pt)[1s₁/₂])
  draw.content(P(X(48), Y(13.15)), text(size: 6.4pt)[2s₁/₂])

  // 红点与竖向连线：²⁸Si¹³⁺ 在 Z=14
  draw.line(P(X(14), Y(10.05)), P(X(14), Y(13.35)), stroke: 4.5pt + red)
  draw.circle(P(X(14), Y(13.35)), radius: 14 * u, fill: red, stroke: none)
  draw.circle(P(X(14), Y(12.55)), radius: 14 * u, fill: red, stroke: none)
  draw.line(P(X(14), Y(10.05)), P(X(8.5), Y(9.2)), stroke: 1.6pt + red)
  draw.content(P(X(11), 682), box(fill: white, inset: 1pt, text(size: 6.4pt, fill: red)[²⁸Si¹³⁺]))
  // 红点与竖向连线：²⁰⁸Pb⁸¹⁺ 在 Z=82
  draw.line(P(X(82), Y(10.05)), P(X(82), Y(16.05)), stroke: 4.5pt + red)
  draw.circle(P(X(82), Y(16.05)), radius: 14 * u, fill: red, stroke: none)
  draw.circle(P(X(82), Y(15.28)), radius: 14 * u, fill: red, stroke: none)
  draw.content(P(X(66), Y(13.85)), box(fill: white, inset: 1pt, text(size: 6.4pt, fill: red)[²⁰⁸Pb⁸¹⁺]))
})
