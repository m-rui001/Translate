// 图 8.6 Teremkyn 金矿电气石硼同位素瑞利分馏模型
#import "iso_lib.typ": *
#set page(width: 12cm, height: 12cm * 820 / 827, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 827
#let H = 820
#let u = 12cm / W

#let x0 = 95
#let y0 = 45
#let w = 650
#let h = 690
// 横轴反向：流体中硼剩余分数 1.0（左）→ 0.0（右）
#let X(f) = x0 + (1 - f) * w
#let Y(d) = y0 + (8 - d) / 24 * h
#let diamond(x, y, r, fill: white) = { pg(u, ((x, y - r), (x + r, y), (x, y + r), (x - r, y)), fill: fill, stroke: black, sw: 1.6pt) }
#let pline(pts, w: 1.7pt) = {
  for i in range(pts.len() - 1) { ln(u, X(pts.at(i).at(0)), Y(pts.at(i).at(1)), X(pts.at(i + 1).at(0)), Y(pts.at(i + 1).at(1)), c: black, w: w) }
}
#let cross(f, d, s: 9) = {
  let (px, py) = (X(f), Y(d))
  ln(u, px - s, py, px + s, py, c: black, w: 2.6pt)
  ln(u, px, py - s, px, py + s, c: black, w: 2.6pt)
}

#context canvas({
  bg(u, W, H)
  frame(u, x0, y0, w, h, sw: 1.3pt)
  txt(u, 38, y0 + h / 2, [$δ^(11)"B"$ (‰)], size: 12pt, rot: -90deg)
  txt(u, x0 + w / 2, 792, [流体中硼剩余分数], size: 12pt)
  // y 轴
  for v in (-16, -12, -8, -4, 0, 4, 8) {
    ln(u, x0 - 9, Y(v), x0, Y(v), w: 0.9pt)
    txt(u, x0 - 14, Y(v), str(v), size: 10pt, anchor: "east")
  }
  // x 轴
  for (f, t) in ((1.0, "1.0"), (0.8, "0.8"), (0.6, "0.6"), (0.4, "0.4"), (0.2, "0.2"), (0.0, "0.0")) {
    ln(u, X(f), y0 + h, X(f), y0 + h - 9, w: 0.9pt)
    txt(u, X(f), y0 + h + 20, t, size: 10pt)
  }
  // 曲线
  let fluid = ((1.0, -11.7), (0.9, -11.2), (0.8, -10.5), (0.7, -9.9), (0.6, -9.3), (0.5, -8.6),
    (0.4, -7.8), (0.3, -6.7), (0.2, -4.9), (0.12, -2.6), (0.06, -0.3), (0.03, 1.8), (0.0, 5.2))
  let tour = ((1.0, -15.0), (0.9, -14.4), (0.8, -13.8), (0.7, -13.2), (0.6, -12.6), (0.5, -12.0),
    (0.4, -11.3), (0.3, -10.3), (0.2, -9.5), (0.1, -7.7), (0.05, -5.6), (0.0, 2.3))
  pline(fluid)
  pline(tour)
  // 流体十字点
  for f in (0.9, 0.8, 0.7, 0.6, 0.5, 0.4, 0.3, 0.2, 0.1, 0.05, 0.0) {
    // 在曲线上线性插值取 y
    let d = 0.0
    for i in range(fluid.len() - 1) {
      let (f1, d1) = fluid.at(i)
      let (f2, d2) = fluid.at(i + 1)
      if f <= f1 and f >= f2 { d = d1 + (d2 - d1) * (f1 - f) / (f1 - f2) }
    }
    cross(f, d)
  }
  // 电气石菱形点
  for f in (1.0, 0.9, 0.8, 0.7, 0.6, 0.5, 0.4, 0.3, 0.2, 0.1, 0.05, 0.0) {
    let d = 0.0
    for i in range(tour.len() - 1) {
      let (f1, d1) = tour.at(i)
      let (f2, d2) = tour.at(i + 1)
      if f <= f1 and f >= f2 { d = d1 + (d2 - d1) * (f1 - f) / (f1 - f2) }
    }
    diamond(X(f), Y(d), 9, fill: white)
  }
  // 左侧分带（与曲线不重叠）
  rc(u, X(1.0), Y(-2.7), X(0.93) - X(1.0), Y(-5.8) - Y(-2.7), fill: rgb("#222222"), stroke: black, sw: 1.3pt)
  txt(u, (X(1.0) + X(0.93)) / 2, Y(-3.6), [I], size: 10pt, c: white)
  txt(u, (X(1.0) + X(0.93)) / 2, Y(-4.7), [边部], size: 7.5pt, c: white)
  rc(u, X(1.0), Y(-12.5), X(0.93) - X(1.0), Y(-15.9) - Y(-12.5), fill: rgb("#222222"), stroke: black, sw: 1.3pt)
  txt(u, (X(1.0) + X(0.93)) / 2, Y(-13.4), [I], size: 10pt, c: white)
  txt(u, (X(1.0) + X(0.93)) / 2, Y(-14.5), [核部], size: 7.5pt, c: white)
  rc(u, X(0.93), Y(-7.3), X(0.87) - X(0.93), Y(-9.6) - Y(-7.3), fill: rgb("#555555"), stroke: black, sw: 1.3pt)
  txt(u, (X(0.93) + X(0.87)) / 2, Y(-8.45), [II], size: 10pt)
  rc(u, X(0.91), Y(-6.0), X(0.845) - X(0.91), Y(-6.9) - Y(-6.0), fill: rgb("#9a9a9a"), stroke: black, sw: 1.3pt)
  txt(u, X(0.80), Y(-6.45), [III], size: 10pt, anchor: "west")
  rc(u, X(0.96), Y(-2.2), X(0.86) - X(0.96), Y(-3.2) - Y(-2.2), fill: rgb("#c8c8c8"), stroke: black, sw: 1.3pt)
  txt(u, X(0.84), Y(-2.7), [IV 端部], size: 10pt, anchor: "west")
  rc(u, X(0.93), Y(1.6), X(0.83) - X(0.93), Y(-1.6) - Y(1.6), fill: rgb("#c8c8c8"), stroke: black, sw: 1.3pt)
  txt(u, X(0.80), Y(0.0), [IV 中部], size: 10pt, anchor: "west")
  // 图例
  cross(0.56, -3.4); txt(u, X(0.50), Y(-3.4), [流体], size: 11pt, anchor: "west")
  diamond(X(0.56), Y(-4.8), 9, fill: white); txt(u, X(0.50), Y(-4.8), [电气石], size: 11pt, anchor: "west")
})
