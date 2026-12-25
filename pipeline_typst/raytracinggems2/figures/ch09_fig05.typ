// ============================================================
// 图 9-5：Schlick、复 Fresnel 平均与 Schlick–Lazányi 近似对比
// 橄榄绿：Schlick；紫色：Complex Fresnel (Average)；青色：Schlick–Lazányi。
// 纵轴 0.88–1.00，横轴入射角 0–80+ 度。坐标 849×595 像素。
// ============================================================
#set page(width: 849pt, height: 595pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let olive = rgb(130, 160, 30)
#let purple = rgb(140, 100, 200)
#let cyan = rgb(40, 170, 205)
#let gridcol = rgb(225, 225, 225)

// 三条曲线
#let schlick(deg) = {
  let c = calc.cos(deg * calc.pi / 180)
  0.92 + 0.08 * calc.pow(1 - c, 5)
}
#let complex-avg(deg) = {
  if deg <= 50 { 0.92 }
  else if deg <= 79 { 0.92 - 0.032 * calc.pow((deg - 50) / 29, 2.2) }
  else { 0.888 + 0.112 * calc.pow((deg - 79) / 11, 1.35) }
}
#let schlick-laz(deg) = {
  if deg <= 50 { 0.92 }
  else if deg <= 78 { 0.92 - 0.0315 * calc.pow((deg - 50) / 28, 2.4) }
  else { 0.8885 + 0.1115 * calc.pow((deg - 78) / 12, 1.8) }
}

#let xmap(deg) = 94 + deg * 7.8
#let ymap(v) = 80 + (1.0 - v) / 0.12 * 410

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 595), fill: white, stroke: none)
  draw.content(P(445, 32), anchor: "center", text(size: 26pt)[菲涅耳方程与 Schlick 近似])

  draw.rect(P(78, 78), P(812, 502), stroke: 1.2pt + black, fill: none)
  for k in range(7) {
    let v = 0.88 + k * 0.02
    draw.line(P(78, ymap(v)), P(812, ymap(v)), stroke: 0.8pt + gridcol)
    draw.content(P(70, ymap(v)), anchor: "east", text(size: 16pt)[#calc.round(v, digits: 2)])
  }
  for deg in (0, 20, 40, 60, 80) {
    draw.line(P(xmap(deg), 78), P(xmap(deg), 502), stroke: 0.8pt + gridcol)
    draw.content(P(xmap(deg), 516), anchor: "center", text(size: 16pt)[#deg])
  }

  let p-sch = ()
  let p-avg = ()
  let p-laz = ()
  for i in range(46) {
    let deg = i * 2
    let d = calc.min(deg, 90)
    p-sch += (P(xmap(d), ymap(calc.max(0.88, calc.min(1.0, schlick(d))))),)
    p-avg += (P(xmap(d), ymap(complex-avg(d))),)
    p-laz += (P(xmap(d), ymap(schlick-laz(d))),)
  }
  draw.line(..p-sch, stroke: 2.2pt + olive)
  draw.line(..p-avg, stroke: 2.2pt + purple)
  draw.line(..p-laz, stroke: 2.2pt + cyan)

  // 图例
  draw.rect(P(92, 100), P(452, 200), fill: white, stroke: 1pt + black)
  let items = (
    (olive, "Schlick"),
    (purple, "复菲涅耳（平均）"),
    (cyan, "Schlick–Lazányi 近似"),
  )
  for k in range(3) {
    let y = 118 + k * 26
    let (col, label) = items.at(k)
    draw.line(P(100, y), P(146, y), stroke: 2pt + col)
    draw.content(P(154, y), anchor: "west", text(size: 16pt)[#label])
  }

  draw.line(P(14, 575), P(836, 575), stroke: 4pt + rgb(0, 71, 49))
})
