// 图 10.6  三种权重选择（扩散/弹道/无长度）下六个脑区的毒性蛋白平均浓度
#set page(width: 12cm, height: 7.28cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PXW = 697
#let PXH = 423
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 六个脑区曲线参数：颜色、中心时间、斜率、平台高度
#let cols = (rgb(200, 40, 40), rgb(235, 120, 30), rgb(50, 160, 60), rgb(20, 170, 180), rgb(70, 90, 200), rgb(170, 50, 170))
#let params = ((9, 0.55, 0.82), (13, 0.5, 0.88), (17, 0.48, 0.93), (21, 0.45, 0.96), (27, 0.42, 0.98), (34, 0.4, 1.0))

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  let x0 = 62
  let x1 = 680
  let y0 = 378
  let y1 = 24
  let sx(t) = x0 + t / 50 * (x1 - x0)
  let sy(p) = y0 - p * (y0 - y1)

  // 坐标轴
  line(P(x0, y0), P(x1, y0), stroke: (paint: black, thickness: 0.8pt))
  line(P(x0, y0), P(x0, y1), stroke: (paint: black, thickness: 0.8pt))
  for k in range(1, 11) {
    let x = sx(k * 5)
    line(P(x, y0), P(x, y0 + 6), stroke: (paint: black, thickness: 0.6pt))
    content(P(x, y0 + 18), text(size: fs(22))[#(k * 5)])
  }
  for (v, lab) in ((0, "0"), (0.25, "0.25"), (0.5, "0.5"), (0.75, "0.75"), (1, "1")) {
    let y = sy(v)
    line(P(x0 - 5, y), P(x0, y), stroke: (paint: black, thickness: 0.6pt))
    content(P(x0 - 10, y), anchor: "east", text(size: fs(22))[#lab])
  }

  // 六条曲线：实线（扩散）、虚线（弹道）、点划线（无长度）
  for (ci, prm) in params.enumerate() {
    let (t0, k, h) = prm
    for (style, shift, thick) in ((none, 0.0, 1.3pt), ("dashed", 0.25, 1.0pt), ("dash-dotted", -0.2, 1.0pt)) {
      let pts = ()
      for j in range(0, 51) {
        let t = j / 50 * 50
        let p = h / (1 + calc.exp(-k * (t - t0 - shift)))
        pts.push(P(sx(t), sy(p)))
      }
      if style == none {
        draw.line(..pts, stroke: (paint: cols.at(ci), thickness: thick))
      } else {
        draw.line(..pts, stroke: (paint: cols.at(ci), thickness: thick, dash: style))
      }
    }
  }

  // 左侧 I–VI 标签
  for (i, c) in cols.enumerate() {
    let rom = ("I", "II", "III", "IV", "V", "VI").at(i)
    content(P(32, 90 + i * 46), text(size: fs(26), fill: c)[#rom])
  }
})
