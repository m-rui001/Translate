// 按视图位置统计的读段计数（阶梯折线图，base R graphics 风格）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 166
  let x1 = 890
  let y0 = 152
  let y1 = 766
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt + black)
  let px(v) = x0 + (x1 - x0) * (v + 55) / 2110
  let py(v) = y1 - (y1 - y0) * (v + 1) / 23
  // 构造阶梯折线：基线噪声 0–3，中心峰（x≈900–1120）最高 20.5
  let pts = ()
  for i in range(220) {
    let v = i * 9.5
    let h = 0.2 + 2.0 * rnd(i, 1)
    if rnd(i, 2) > 0.8 { h = 2.4 + 1.4 * rnd(i, 3) }
    if v > 780 and v < 1130 {
      let t = (v - 780) / 350
      h = 3.0 + 17.2 * calc.exp(-calc.pow((t - 0.62) / 0.075, 2))
      if v > 1070 { h = 2.5 + 1.2 * rnd(i, 4) }
    }
    if v > 1450 { h = 0.3 + 1.0 * rnd(i, 5) }
    pts.push((v, h))
  }
  // 阶梯线：横向→纵向
  for i in range(pts.len() - 1) {
    let (xa, ya) = pts.at(i)
    let (xb, yb) = pts.at(i + 1)
    draw.line(P(px(xa), py(ya)), P(px(xb), py(ya)), stroke: 1.0pt + black)
    draw.line(P(px(xb), py(ya)), P(px(xb), py(yb)), stroke: 1.0pt + black)
  }
  // 刻度
  for v in (0, 500, 1000, 1500, 2000) {
    draw.line(P(px(v), y1), P(px(v), y1 + 16), stroke: 1.4pt + black)
    draw.content(P(px(v), y1 + 48), text(size: 6.0pt)[#v], anchor: "center")
  }
  for v in (0, 5, 10, 15, 20) {
    draw.line(P(x0 - 16, py(v)), P(x0, py(v)), stroke: 1.4pt + black)
    draw.content(P(x0 - 42, py(v)), text(size: 6.0pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(58, 460), text(size: 6.7pt, rot(-90deg, reflow: true)[myViews#raw("[[1]][[5]]")]), anchor: "center")
  draw.content(P(520, 912), text(size: 6.7pt)[Index], anchor: "center")
})
