// 图 10.30  FFAG 环中 5 种能量的闭合轨道：X-lab vs. Y-lab（m）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.67cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt)
#let W = 892
#let H = 616
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 62
  let x1 = 872
  let y0 = 40
  let y1 = 572
  let X(v) = x0 + (v + 0.5) / 4.0 * (x1 - x0)
  let Y(v) = y1 - (v - 1.2) / 2.3 * (y1 - y0)
  // 标题与坐标框
  draw.content(P(96, 4), anchor: "north-west", text(11pt)[Zgoubi | Zpop])
  draw.content(P((x0 + x1) / 2, 4), anchor: "north", text(11pt)[X-lab 随 Y-lab   (m) 变化])
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  draw.line(P(X(0), y0), P(X(0), y1), stroke: (paint: black, thickness: 0.8pt))
  for (v, lab) in ((0.0, [0.0]), (1.0, [1.]), (2.0, [2.]), (3.0, [3.])) {
    draw.line(P(X(v), y1), P(X(v), y1 - 7), stroke: 0.6pt)
    draw.line(P(X(v), y0), P(X(v), y0 + 7), stroke: 0.6pt)
    draw.content(P(X(v), y1 + 16), anchor: "north", text(11pt)[#lab])
  }
  for (v, lab) in ((1.5, [1.5]), (2.0, [2.]), (2.5, [2.5]), (3.0, [3.])) {
    draw.line(P(x0, Y(v)), P(x0 + 7, Y(v)), stroke: 0.6pt)
    draw.line(P(x1, Y(v)), P(x1 - 7, Y(v)), stroke: 0.6pt)
    draw.content(P(x0 - 8, Y(v)), anchor: "east", text(11pt)[#lab])
  }
  // 5 种能量：外弧 + 内侧弦段组成的闭合轨道（圆心在左下方）
  let radii = (2.42, 2.61, 2.80, 2.99, 3.18)
  let labels = ("15 MeV", "30", "57", "103", "180 MeV")
  let lpos = ((0.16, 2.96), (0.52, 2.60), (0.96, 2.78), (1.55, 3.02), (2.22, 3.18))
  for k in range(5) {
    let rad = radii.at(k)
    let cx = -0.50 + 0.02 * k
    let cy = 0.46 + 0.02 * k
    let a0 = 20deg
    let a1 = 72deg - 0.6deg * k
    let pts = ()
    for i in range(0, 61) {
      let a = a0 + i / 60 * (a1 - a0)
      let px = cx + rad * calc.cos(a)
      let py = cy + rad * calc.sin(a)
      pts.push(P(X(px), Y(py)))
    }
    // 内侧回流弦：从弧终点连回起点，向圆心方向略微内凹
    let p1 = (cx + rad * calc.cos(a1), cy + rad * calc.sin(a1))
    let p2 = (cx + rad * calc.cos(a0), cy + rad * calc.sin(a0))
    // 内侧折线弦：先折向内侧一点，再回到弧起点
    let kn = (p1.at(0) - 0.55 - 0.06 * k, p1.at(1) - 0.62 - 0.04 * k)
    let kn2 = (p2.at(0) - 0.50, p2.at(1) - 0.42 - 0.05 * k)
    pts.push(P(X(kn.at(0)), Y(kn.at(1))))
    pts.push(P(X(kn2.at(0)), Y(kn2.at(1))))
    draw.line(..pts, close: true, stroke: (paint: black, thickness: 0.8pt))
    // 沿轨道的蓝色采样点
    for i in range(0, 61).filter(q => calc.rem(q, 3) == 0) {
      let a = a0 + i / 60 * (a1 - a0)
      let px = cx + rad * calc.cos(a)
      let py = cy + rad * calc.sin(a)
      draw.circle(P(X(px), Y(py)), radius: 0.9 * u, fill: rgb("#2255aa"), stroke: none)
    }
    let lp = lpos.at(k)
    draw.content(P(X(lp.at(0)), Y(lp.at(1))), anchor: "center", text(14pt)[#labels.at(k)])
  }
})
