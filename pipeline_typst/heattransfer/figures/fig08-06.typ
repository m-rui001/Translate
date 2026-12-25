// 图 8.6 水平等温圆柱自然对流的 Churchill–Chu 关联与数据比较
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.28cm, height: 5.14cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1909
#let ph = 652
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.5pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 双对数图：x 变量 ∈ [1e-11, 1e12]（画范围约 1e-11..1e12），y ∈ [0.01, 1e4]
  let x0 = 205.0
  let x1 = 1860.0
  let yt = 30.0
  let yb = 500.0
  let X(r) = x0 + (x1 - x0) * (calc.log(r, base: 10) + 11.0) / 23.0
  let Y(n) = yb - (yb - yt) * (calc.log(n, base: 10) + 2.0) / 6.0
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.0pt)
  // x 刻度每 2 个数量级标 10^-10..10^12（依原图）
  for pp in (-10, -8, -6, -4, -2, 0, 2, 4, 6, 8, 10, 12) {
    let xx = X(calc.pow(10, pp))
    draw.line(P(xx, yb), P(xx, yb - 22), stroke: 1.8pt)
    draw.line(P(xx, yt), P(xx, yt + 22), stroke: 1.8pt)
    L(xx, yb + 35, $10^#pp$, size: 14pt)
  }
  for pp in range(-11, 13) {
    for m in range(2, 10) {
      let xm = X(m * calc.pow(10, pp))
      if xm > x0 + 5 and xm < x1 - 5 {
        draw.line(P(xm, yb), P(xm, yb - 14), stroke: 1.1pt)
        draw.line(P(xm, yt), P(xm, yt + 14), stroke: 1.1pt)
      }
    }
  }
  // y 刻度 0.01,0.1,0.36,1,10,100,1000,10000
  for pp in range(-2, 5) {
    let yy = Y(calc.pow(10, pp))
    draw.line(P(x0, yy), P(x0 + 20, yy), stroke: 1.8pt)
    draw.line(P(x1, yy), P(x1 - 20, yy), stroke: 1.8pt)
    L(x0 - 46, yy + 4, if pp == -2 { [0.01] } else if pp == -1 { [0.1] } else if pp == 0 { [1] } else if pp == 1 { [10] } else if pp == 2 { [100] } else if pp == 3 { [1000] } else { [10,000] }, size: 14pt)
  }
  L(x0 - 28, Y(0.36) + 4, [0.36], size: 13pt, anchor: "end")
  L(105, (yt + yb) / 2, [$overline("Nu")_D$], size: 16pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 80, [$"Ra"_D \/ [1 + (0.559 \/ "Pr")^(9 \/ 16)]^(16 \/ 9)$], size: 14pt)
  // 关联式曲线：Nu = 0.36 + 0.518 Ra^(1/4)
  let pts = ()
  for i in range(0, 181) {
    let lx = -11.0 + 23.0 * i / 180.0
    let r = calc.pow(10, lx)
    let nn = 0.36 + 0.518 * calc.pow(r, 0.25)
    pts.push((X(r), Y(nn)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 2.6pt)
  // 数据点：空心圆（空气，低段与中段）；实心圆（各种液体，高段）；×（传质类比）
  for k in range(0, 120) {
    let r1 = calc.sin(k * 12.9898 + 0.3) * 43758.5453
    let r1n = r1 - calc.floor(r1)
    let lx = -10.5 + 9.2 * calc.pow(r1n, 0.75)
    let r = calc.pow(10, lx)
    let nn = 0.36 + 0.518 * calc.pow(r, 0.25) * (0.96 + 0.08 * (calc.sin(k * 3.3) + 1) / 2)
    draw.circle(P(X(r), Y(nn)), radius: 7 * u, fill: white, stroke: 1.8pt)
  }
  for k in range(0, 12) {
    let lx = 3.5 + k * 0.32
    let r = calc.pow(10, lx)
    let nn = (0.36 + 0.518 * calc.pow(r, 0.25)) * (1.0 + 0.35 * calc.pow((lx - 3.5) / 3.5, 2))
    draw.circle(P(X(r), Y(nn)), radius: 8 * u, fill: black, stroke: none)
  }
  for k in range(0, 8) {
    let lx = 4.2 + k * 0.35
    let r = calc.pow(10, lx)
    let nn = (0.36 + 0.518 * calc.pow(r, 0.25)) * 1.05
    let xx = X(r)
    let yy = Y(nn)
    let s = 9
    draw.line(P(xx - s, yy - s), P(xx + s, yy + s), stroke: 2.0pt)
    draw.line(P(xx - s, yy + s), P(xx + s, yy - s), stroke: 2.0pt)
  }
  // 公式与引线
  L(345, 100, [$overline("Nu")_D = 0.36 + 0.518 "Ra"_D^(1 \/ 4) \/ [1 + (0.559 \/ "Pr")^(9 \/ 16)]^(4 \/ 9)$], size: 16pt, anchor: "start")
  draw.line(P(305, 120), P(265, 120), P(285, 200), stroke: 2.2pt)
  arrow((285, 200), (310, 250), stroke: 2.2pt)
  // 图例
  L(1470, 300, [数据], size: 16pt, anchor: "start")
  draw.circle(P(1485, 355), radius: 7 * u, fill: white, stroke: 1.8pt)
  L(1500, 355, [空气，], size: 15pt, anchor: "start")
  draw.circle(P(1590, 355), radius: 8 * u, fill: black, stroke: none)
  L(1605, 355, [各类液体，], size: 15pt, anchor: "start")
  // × 传质类比图例
  let xx = 1490
  let yy = 415
  draw.line(P(xx - 9, yy - 9), P(xx + 9, yy + 9), stroke: 2.0pt)
  draw.line(P(xx - 9, yy + 9), P(xx + 9, yy - 9), stroke: 2.0pt)
  L(1505, 415, [传质比拟], size: 15pt, anchor: "start")
})
