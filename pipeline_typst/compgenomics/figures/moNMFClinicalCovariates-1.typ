// NMF 第 1 因子与微卫星不稳定性（msi/mss/NA）的箱线图（ggplot2 风格）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(520, 42), text(size: 7.4pt)[NMF 因子 1 与微卫星不稳定性], anchor: "center")
  let x0 = 110
  let x1 = 938
  let y0 = 62
  let y1 = 874
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  // 数据坐标：y ∈ [-0.0003, 0.0265]
  let py(v) = y1 - (y1 - y0) * (v + 0.0003) / 0.0268
  for v in (0.00, 0.01, 0.02) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 1.4pt + white)
    draw.line(P(x0 - 8, py(v)), P(x0, py(v)), stroke: 1.0pt + black)
    draw.content(P(x0 - 22, py(v)), text(size: 5.3pt)[#v], anchor: "east")
  }
  for cx in (290, 524, 760) {
    draw.line(P(cx, y0), P(cx, y1), stroke: 1.4pt + white)
  }
  // 三个箱线：(名称, 中位数, Q1, Q3, 下须, 上须, 异常值列表)
  let groups = (
    ("msi", 0.0040, 0.0013, 0.0078, 0.0005, 0.0157, (0.0185,)),
    ("mss", 0.0115, 0.0058, 0.0178, 0.0003, 0.0252, ()),
    ("NA", 0.0155, 0.0090, 0.0180, 0.0020, 0.0195, ()),
  )
  for (i, (nm, med, q1, q3, lo, hi, outs)) in groups.enumerate() {
    let cx = 290 + i * 234
    draw.line(P(cx, py(lo)), P(cx, py(q1)), stroke: 1.6pt + black)
    draw.line(P(cx, py(q3)), P(cx, py(hi)), stroke: 1.6pt + black)
    draw.rect(P(cx - 120, py(q3)), P(cx + 120, py(q1)), fill: white, stroke: 2.4pt + black)
    draw.line(P(cx - 120, py(med)), P(cx + 120, py(med)), stroke: 4.6pt + black)
    for o in outs {
      draw.circle(P(cx, py(o)), radius: 5.5 * u, fill: black, stroke: none)
    }
    draw.line(P(cx, y1), P(cx, y1 + 10), stroke: 1.0pt + black)
    draw.content(P(cx, y1 + 30), text(size: 5.3pt)[#nm], anchor: "center")
  }
  draw.content(P(40, 470), text(size: 6.0pt, rot(-90deg, reflow: true)[因子 1]), anchor: "center")
  draw.content(P(520, 936), text(size: 6.0pt)[msi], anchor: "center")
})
