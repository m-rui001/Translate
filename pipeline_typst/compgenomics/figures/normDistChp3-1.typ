// 不同参数（均值与标准差）对正态分布形状的影响。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 160
  let x1 = 878
  let y0 = 156
  let y1 = 762
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt + black)
  // 数据坐标：x ∈ [-4.5, 4.5]，y ∈ [-0.02, 0.45]
  let px(v) = x0 + (x1 - x0) * (v + 4.5) / 9.0
  let py(v) = y1 - (y1 - y0) * (v + 0.02) / 0.47
  let norm(mu, sd) = (x) => 1 / (sd * calc.sqrt(2 * calc.pi)) * calc.exp(-calc.pow(x - mu, 2) / (2 * sd * sd))
  // 四条曲线：(均值, 标准差, 颜色)
  let curves = (
    (0.0, 1.0, rgb("#1010f0")),
    (0.0, 2.0, rgb("#f01010")),
    (1.0, 1.0, rgb("#10a010")),
    (1.0, 2.0, rgb("#a020a0")),
  )
  for (mu, sd, col) in curves {
    let f = norm(mu, sd)
    let pts = range(181).map(j => {
      let x = -4.5 + j * 0.05
      P(px(x), py(calc.min(0.44, f(x))))
    })
    draw.line(..pts, stroke: 2.4pt + col)
  }
  for v in (-4, -2, 0, 2, 4) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 1.2pt + black)
    draw.content(P(px(v), y1 + 44), text(size: 6.3pt)[#v], anchor: "center")
  }
  for v in (0.0, 0.1, 0.2, 0.3, 0.4) {
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 1.2pt + black)
    draw.content(P(x0 - 42, py(v)), text(size: 6.3pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(520, 910), text(size: 6.6pt)[x], anchor: "center")
  draw.content(P(50, 458), text(size: 6.6pt, rot(-90deg, reflow: true)[密度]), anchor: "center")
})
