// 图 6.4　SuperKamiokande I 与 II 的 hep 太阳中微子数据：扩散熵分析（DEA）
// 半对数坐标（x 为 log10(t)）；蓝色 DEA 曲线早期呈锯齿状，随后为逐渐加密的拱形。
#set page(width: 16cm, height: 13.4cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let blue = rgb("#1f3fa8")
#let red = rgb("#c0392b")
#let green = rgb("#2e8b2e")
#let ink = rgb("#222222")

#let X(x) = 0.95 + x * 3.45
#let Y(y) = 0.85 + y * 1.42

// 后段拱形的尖点位置（log10(t)）
#let cusp-x = {
  let xs = ()
  let x = 2.38
  let d = 0.22
  for k in range(24) {
    xs.push(x)
    x += d
    d *= 0.90
  }
  xs
}

#context canvas({
  draw.rect((0cm, 0cm), (16cm, 13.4cm), fill: white, stroke: none)
  for k in range(5) {
    let xp = X(k)
    draw.line((xp, Y(0)), (xp, Y(0) - 0.09), stroke: 0.6pt + ink)
    draw.line((xp, Y(7.5)), (xp, Y(7.5) + 0.09), stroke: 0.6pt + ink)
    draw.content((xp, Y(0) - 0.34), text(size: 8pt)[$10^#k$])
    if k < 4 {
      for m in range(2, 10) {
        let xp2 = X(k + calc.log(m))
        draw.line((xp2, Y(0)), (xp2, Y(0) - 0.05), stroke: 0.45pt + ink)
        draw.line((xp2, Y(7.5)), (xp2, Y(7.5) + 0.05), stroke: 0.45pt + ink)
      }
    }
  }
  for k in range(8) {
    draw.line((X(0), Y(k)), (X(0) - 0.09, Y(k)), stroke: 0.6pt + ink)
    draw.line((X(4), Y(k)), (X(4) + 0.09, Y(k)), stroke: 0.6pt + ink)
    draw.content((X(0) - 0.45, Y(k)), text(size: 8pt)[#k])
  }
  draw.rect((X(0), Y(0)), (X(4), Y(7.5)), stroke: 0.7pt + ink)
  draw.content(((X(0) + X(4)) / 2, 0.28), text(size: 9.5pt)[时间（对数）])
  draw.content((0.18, (Y(0) + Y(7.5)) / 2), rotate(-90deg, reflow: true, text(size: 9.5pt)[熵]))
  draw.content(((X(0) + X(4)) / 2, Y(7.5) + 0.78), text(size: 9.5pt)[hep - DEA])

  let ln10 = calc.ln(10)
  draw.line((X(0), Y(0)), (X(4), Y(0.8 * ln10 * 4)), stroke: 0.8pt + red)
  draw.line((X(0), Y(0)), (X(4), Y(0.5 * ln10 * 4)), stroke: 0.8pt + green)

  // 蓝色 DEA 曲线
  let pts = ()
  // 早期锯齿段（t = 1 → 约 240）：手工量取的关键折点
  let early-data = (
    (1, 0), (1.5, 0.38), (2, 0.72), (2.8, 0.52), (3.6, 0.68), (4.2, 0.92),
    (5, 0.70), (6.2, 0.96), (7, 0.82), (8.5, 1.15), (9.3, 1.32), (10.5, 1.10),
    (12, 1.35), (13.5, 1.65), (14.5, 1.40), (16, 1.68), (17.5, 1.60), (19, 1.90),
    (20, 1.78), (21.5, 2.15), (25, 2.10), (27, 2.25), (30, 2.20), (35, 2.32),
    (40, 2.28), (45, 2.60), (50, 2.75), (60, 3.05), (70, 3.25), (80, 3.40),
    (90, 3.55), (100, 3.72), (110, 3.85), (120, 3.95), (130, 4.05), (140, 4.15),
    (150, 4.22), (160, 4.28), (170, 4.33), (180, 4.36), (190, 4.38), (200, 4.40),
    (210, 4.42), (220, 4.43), (230, 4.44), (240, 4.40),
  )
  for p in early-data {
    pts.push((X(calc.log(p.at(0))), Y(p.at(1))))
  }
  // 后段拱形
  for k in range(23) {
    let xa = cusp-x.at(k)
    let xb = if k + 1 < cusp-x.len() { cusp-x.at(k + 1) } else { 4.0 }
    if xa >= 4.0 { break }
    let xb = calc.min(xb, 4.0)
    for i in range(1, 18) {
      let u = i / 17
      let x = xa + (xb - xa) * u
      let red-y = 0.8 * ln10 * x
      let yy = red-y + 0.10 * calc.sin(u * calc.pi)
      pts.push((X(x), Y(yy)))
    }
  }
  for i in range(pts.len() - 1) {
    draw.line(pts.at(i), pts.at(i + 1), stroke: 0.9pt + blue)
  }

  // 图例
  draw.rect((X(0) + 0.55, Y(7.5) - 1.95), (X(0) + 3.95, Y(7.5) - 0.85), stroke: 0.6pt + ink, fill: white)
  draw.line((X(0) + 0.65, Y(7.5) - 1.00), (X(0) + 1.30, Y(7.5) - 1.00), stroke: 0.8pt + blue)
  draw.content((X(0) + 1.42, Y(7.5) - 1.03), text(size: 8pt)[DEA], anchor: "west")
  draw.line((X(0) + 0.65, Y(7.5) - 1.38), (X(0) + 1.30, Y(7.5) - 1.38), stroke: 0.8pt + red)
  draw.content((X(0) + 1.42, Y(7.5) - 1.40), text(size: 8pt, "0.8 * ln(t)"), anchor: "west")
  draw.line((X(0) + 0.65, Y(7.5) - 1.76), (X(0) + 1.30, Y(7.5) - 1.76), stroke: 0.8pt + green)
  draw.content((X(0) + 1.42, Y(7.5) - 1.78), text(size: 8pt, "0.5 * ln(t)"), anchor: "west")
})
