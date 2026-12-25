// 图 7.9 多位研究者给出的均匀壁面热流液态金属数据
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.02cm, height: 10.01cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1761
#let ph = 1171
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let mark(shape, X, Y, fill: white, sz: 10) = {
  let pts = ()
  if shape == "o" {
    draw.circle(P(X, Y), radius: sz * u, fill: fill, stroke: 1.6pt + rgb("#222"))
  } else if shape == "d" {
    pts = ((X, Y - sz), (X + sz, Y), (X, Y + sz), (X - sz, Y))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.6pt + rgb("#222"))
  } else if shape == "t" {
    pts = ((X, Y - sz), (X + sz, Y + sz * 0.85), (X - sz, Y + sz * 0.85))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.6pt + rgb("#222"))
  } else if shape == "v" {
    pts = ((X - sz, Y - sz * 0.85), (X + sz, Y - sz * 0.85), (X, Y + sz))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.6pt + rgb("#222"))
  } else if shape == "s" {
    pts = ((X - sz, Y - sz), (X + sz, Y - sz), (X + sz, Y + sz), (X - sz, Y + sz))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.6pt + rgb("#222"))
  } else if shape == "p" {
    pts = ()
    for k in range(0, 5) {
      let a = -calc.pi / 2 + 2 * calc.pi * k / 5
      pts.push((X + sz * calc.cos(a), Y + sz * calc.sin(a)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.6pt + rgb("#222"))
  }
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图区：Pe 80..2e4，Nu 2..100
  let x0 = 235.0
  let x1 = 1665.0
  let yt = 40.0
  let yb = 1030.0
  let X(r) = x0 + (x1 - x0) * (calc.log(r, base: 10) - calc.log(80, base: 10)) / (calc.log(2e4, base: 10) - calc.log(80, base: 10))
  let Y(n) = yb - (yb - yt) * (calc.log(n, base: 10) - calc.log(2, base: 10)) / (2.0 - calc.log(2, base: 10))
  draw.rect(P(x0, yt), P(x1, yb), stroke: 2.6pt)
  // 刻度 x: 1e2, 1e3, 1e4
  for pp in (2, 3, 4) {
    let xx = X(calc.pow(10, pp))
    draw.line(P(xx, yb), P(xx, yb - 26), stroke: 1.8pt)
    draw.line(P(xx, yt), P(xx, yt + 26), stroke: 1.8pt)
    L(xx, yb + 42, $10^#pp$, size: 17pt)
    for m in range(2, 10) {
      let xm = X(m * calc.pow(10, pp - 1))
      if xm > x0 + 5 and xm < x1 - 5 {
        draw.line(P(xm, yb), P(xm, yb - 20), stroke: 1.4pt)
        draw.line(P(xm, yt), P(xm, yt + 20), stroke: 1.4pt)
      }
    }
  }
  // 刻度 y: 10, 100
  for pp in (1, 2) {
    let yy = Y(calc.pow(10, pp))
    draw.line(P(x0, yy), P(x0 + 28, yy), stroke: 1.8pt)
    draw.line(P(x1, yy), P(x1 - 28, yy), stroke: 1.8pt)
    L(x0 - 52, yy + 4, $10^#pp$, size: 17pt)
    for m in range(2, 10) {
      let ym = Y(m * calc.pow(10, pp - 1))
      if ym > yt + 5 and ym < yb - 5 {
        draw.line(P(x0, ym), P(x0 + 18, ym), stroke: 1.4pt)
        draw.line(P(x1, ym), P(x1 - 18, ym), stroke: 1.4pt)
      }
    }
  }
  L(58, (yt + yb) / 2, [$"努塞尔数, Nu"_D$], size: 17pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 100, [$"Péclet number, Pe"_D$], size: 17pt)
  // 三条紫色曲线
  let purple = rgb("#4a1a8a")
  let c1 = ()
  let c2 = ()
  let c3 = ()
  for i in range(0, 81) {
    let lv = calc.log(80, base: 10) + (calc.log(2e4, base: 10) - calc.log(80, base: 10)) * i / 80.0
    let v = calc.pow(10, lv)
    c1.push((X(v), Y(4.82 + 0.0185 * calc.pow(v, 0.827))))
    c2.push((X(v), Y(5.0 + 0.025 * calc.pow(v, 0.8))))
    c3.push((X(v), Y(0.625 * calc.pow(v, 0.4))))
  }
  let toP(pts) = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..toP(c1), stroke: 2.8pt + purple)
  draw.line(..toP(c2), stroke: 2.4pt + purple, dash: (16pt, 9pt))
  draw.line(..toP(c3), stroke: 2.6pt + purple, dash: (4pt, 6pt))
  // 图例（左上）
  let lx = 250.0
  let ly = 75.0
  let lh = 52.0
  let items = (
    ("t", white, [Skupinski, NaK, $> 150$ kW/m²]),
    ("s", white, [Skupinski, NaK, 100–150 kW/m²]),
    ("d", white, [Skupinski, NaK, 50–100 kW/m²]),
    ("o", white, [Skupinski, NaK, $< 50$ kW/m²]),
    ("d", rgb("#222"), [Subbotin，钠，镍管]),
    ("d", white, [Subbotin，钠，碳钢管]),
    ("o", rgb("#222"), [Subbotin，钠，不锈钢管]),
    ("o", rgb("#222"), [Subbotin，钠，铜管]),
    ("p", white, [Johnson，PbBi]),
    ("v", white, [Subbotin，Hg]),
  )
  for i in range(0, items.len()) {
    let it = items.at(i)
    let yy = ly + i * lh
    mark(it.at(0), lx + 45, yy, fill: it.at(1), sz: 12)
    L(lx + 90, yy, it.at(2), size: 16pt, anchor: "start")
  }
  // 右下方曲线公式图例
  let rx = 1010.0
  let ry = 790.0
  draw.line(P(rx, ry), P(rx + 95, ry), stroke: 2.8pt + purple)
  L(rx + 115, ry, $4.82 + 0.0185 "Pe"_D^0.827$, size: 16pt, anchor: "start")
  draw.line(P(rx, ry + 58), P(rx + 95, ry + 58), stroke: 2.4pt + purple, dash: (14pt, 8pt))
  L(rx + 115, ry + 58, $5.0 + 0.025 "Pe"_D^0.8$, size: 16pt, anchor: "start")
  draw.line(P(rx, ry + 116), P(rx + 95, ry + 116), stroke: 2.4pt + purple, dash: (4pt, 6pt))
  L(rx + 115, ry + 116, $0.625 "Pe"_D^0.4$, size: 16pt, anchor: "start")
  // 数据点（沿三条相关线分布）
  let series = (
    ("t", 4.82, 0.0185, 0.827, 0.98, 1.02, 380.0, 1.1e4, 26),
    ("s", 4.82, 0.0185, 0.827, 0.97, 1.03, 800.0, 1.3e4, 24),
    ("d", 4.82, 0.0185, 0.827, 0.96, 1.04, 180.0, 1.3e4, 30),
    ("o", 4.82, 0.0185, 0.827, 0.99, 1.03, 90.0, 4.5e3, 22),
    ("v", 4.82, 0.0185, 0.827, 0.98, 1.0, 120.0, 1.4e4, 30),
    ("p", 4.82, 0.0185, 0.827, 0.9, 1.06, 1.5e3, 4e3, 12),
  )
  for si in range(0, series.len()) {
    let s = series.at(si)
    for k in range(0, int(s.at(8))) {
      let r1 = calc.sin(k * (13.3 + si) + si * 7.1) * 43758.5453
      let r1n = r1 - calc.floor(r1)
      let r2 = calc.sin(k * (37.7 + si) + 1.9) * 12345.678
      let r2n = r2 - calc.floor(r2)
      let lv = calc.log(s.at(6), base: 10) + (calc.log(s.at(7), base: 10) - calc.log(s.at(6), base: 10)) * r1n
      let v = calc.pow(10, lv)
      let base = s.at(1) + s.at(2) * calc.pow(v, s.at(3))
      let fac = s.at(4) + (s.at(5) - s.at(4)) * r2n
      if v > 80 and v < 2e4 {
        let shape = s.at(0)
        if si == 0 { shape = "t" }
        mark(shape, X(v), Y(base * fac), fill: if shape in ("o", "d") and si == 6 { rgb("#222") } else { white }, sz: 10)
      }
    }
  }
})
