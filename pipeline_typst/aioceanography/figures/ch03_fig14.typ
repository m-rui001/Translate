// =====================================================================
// 图 ch03_fig14 —— 不同 MLFrnn 结构预测的 Pearson 相关系数随提前期变化
// 原图 924×769：4 条折线，横轴 预测提前期（天） 1~21，纵轴 Pearson's r（0.55~1）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 769
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let x0 = 62
#let x1 = 900
#let y0 = 24
#let y1 = 532
#let Y(v) = y1 - (v - 0.55) / 0.45 * (y1 - y0)
#let X(d) = x0 + 24 + (d - 1) / 20 * (x1 - x0 - 24)

#let blue = (0.997, 0.996, 0.993, 0.990, 0.986, 0.982, 0.975, 0.966, 0.956, 0.944, 0.930, 0.912, 0.892, 0.872, 0.852, 0.832, 0.812, 0.790, 0.765, 0.740, 0.706)
#let orange = (0.997, 0.996, 0.991, 0.987, 0.981, 0.975, 0.966, 0.955, 0.944, 0.930, 0.914, 0.896, 0.868, 0.846, 0.822, 0.790, 0.758, 0.722, 0.676, 0.632, 0.556)
#let gray = (0.997, 0.996, 0.992, 0.987, 0.982, 0.976, 0.966, 0.955, 0.943, 0.929, 0.913, 0.893, 0.871, 0.845, 0.818, 0.792, 0.756, 0.724, 0.690, 0.652, 0.583)
#let yellow = (0.997, 0.996, 0.993, 0.990, 0.986, 0.982, 0.977, 0.970, 0.963, 0.954, 0.940, 0.925, 0.912, 0.896, 0.879, 0.862, 0.840, 0.818, 0.790, 0.768, 0.727)

// 带方形标记的折线
#let series-sq(data, col) = {
  let pp = ()
  for i in range(data.len()) { pp.push((X(i + 1), Y(data.at(i)))) }
  ln(pp, stroke: (paint: col, thickness: 2pt))
  for i in range(data.len()) {
    let x = X(i + 1); let y = Y(data.at(i))
    rect(x - 3.2, y - 3.2, x + 3.2, y + 3.2, fill: col, stroke: none)
  }
}
// 带菱形标记的折线
#let series-dia(data, col) = {
  let pp = ()
  for i in range(data.len()) { pp.push((X(i + 1), Y(data.at(i)))) }
  ln(pp, stroke: (paint: col, thickness: 2pt))
  for i in range(data.len()) {
    let x = X(i + 1); let y = Y(data.at(i))
    draw.line(P(x - 4, y), P(x, y - 4), P(x + 4, y), P(x, y + 4), close: true, fill: col, stroke: none)
  }
}
// 带叉号标记的折线
#let series-x(data, col) = {
  let pp = ()
  for i in range(data.len()) { pp.push((X(i + 1), Y(data.at(i)))) }
  ln(pp, stroke: (paint: rgb("#a0a0a0"), thickness: 2pt))
  for i in range(data.len()) {
    let x = X(i + 1); let y = Y(data.at(i))
    ln(((x - 3.5, y - 3.5), (x + 3.5, y + 3.5)), stroke: (paint: col, thickness: 1.2pt))
    ln(((x - 3.5, y + 3.5), (x + 3.5, y - 3.5)), stroke: (paint: col, thickness: 1.2pt))
  }
}
// 带圆点标记的折线
#let series-dot(data, col) = {
  let pp = ()
  for i in range(data.len()) { pp.push((X(i + 1), Y(data.at(i)))) }
  ln(pp, stroke: (paint: col, thickness: 2pt))
  for i in range(data.len()) { circ(X(i + 1), Y(data.at(i)), 3.5, fill: col, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平网格线与 y 刻度 0.55~1.00（步长 0.05）
  for i in range(10) {
    let v = 0.55 + i * 0.05
    let y = Y(v)
    ln(((x0, y), (x1, y)), stroke: (paint: rgb("#cccccc"), thickness: 0.6pt))
    txt(x0 - 8, y, str(v), size: 8.5pt, anchor: "east")
  }
  for d in range(1, 22) { txt(X(d), y1 + 16, str(d), size: 8pt) }
  draw.content(P(18, (y0 + y1) / 2), anchor: "center", text(size: 12pt, rotate(-90deg, reflow: true)[Pearson's r]))
  txt((x0 + x1) / 2, y1 + 52, [预测提前期（天）], size: 12pt)

  series-sq(blue, rgb("#2f4b90"))
  series-dia(orange, rgb("#e05020"))
  series-x(gray, rgb("#7a7a7a"))
  series-dot(yellow, rgb("#f0b020"))

  // 图例
  let leg = (
    (50, 618, rgb("#2f4b90"), [MLFrnn（3×3 卷积融合，4 层）]),
    (500, 618, rgb("#e05020"), [MLFrnn（新融合，2 层）]),
    (50, 650, rgb("#7a7a7a"), [MLFrnn（新融合，3 层）]),
    (500, 650, rgb("#f0b020"), [MLFrnn（新融合，4 层）]),
  )
  for g in leg {
    ln(((g.at(0), g.at(1)), (g.at(0) + 42, g.at(1))), stroke: (paint: g.at(2), thickness: 2pt))
    if g.at(2) == rgb("#2f4b90") { rect(g.at(0) + 16, g.at(1) - 3.2, g.at(0) + 22.4, g.at(1) + 3.2, fill: g.at(2), stroke: none) }
    if g.at(2) == rgb("#e05020") { draw.line(P(g.at(0) + 15, g.at(1)), P(g.at(0) + 19, g.at(1) - 4), P(g.at(0) + 23, g.at(1)), P(g.at(0) + 19, g.at(1) + 4), close: true, fill: g.at(2), stroke: none) }
    if g.at(2) == rgb("#7a7a7a") {
      ln(((g.at(0) + 16, g.at(1) - 3.5), (g.at(0) + 23, g.at(1) + 3.5)), stroke: (paint: g.at(2), thickness: 1.2pt))
      ln(((g.at(0) + 16, g.at(1) + 3.5), (g.at(0) + 23, g.at(1) - 3.5)), stroke: (paint: g.at(2), thickness: 1.2pt))
    }
    if g.at(2) == rgb("#f0b020") { circ(g.at(0) + 19, g.at(1), 3.5, fill: g.at(2), stroke: none) }
    txt(g.at(0) + 50, g.at(1), g.at(3), size: 8.5pt, anchor: "west")
  }
})
