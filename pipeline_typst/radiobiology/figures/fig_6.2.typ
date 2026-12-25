// =====================================================================
// 图 6.2 —— 不同分次方案的总剂量与分次数的关系（常规/超分次/低分次/放射外科）
// 原图：fig_6.2.png（617×418 px）
// 纯 CeTZ 手绘：坐标轴、网格线、四条方案连线与数据点、文字标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 418
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let X(n) = 80 + n / 90 * 488
#let Y(d) = 362 - d / 90 * 342

// 折线与数据点
#let poly(pts, color, dash: none) = {
  for i in range(pts.len() - 1) {
    let (n1, d1) = pts.at(i)
    let (n2, d2) = pts.at(i + 1)
    draw.line(P(X(n1), Y(d1)), P(X(n2), Y(d2)), stroke: (paint: color, thickness: 1.8pt, dash: dash))
  }
}
#let dot(n, d, color, kind: "circle") = {
  let (x, y) = P(X(n), Y(d))
  if kind == "square" {
    draw.rect((x - 3.6 * u, y + 3.6 * u), (x + 3.6 * u, y - 3.6 * u), fill: color, stroke: none)
  } else if kind == "diamond" {
    draw.line((x - 4 * u, y), (x, y + 4 * u), (x + 4 * u, y), (x, y - 4 * u), close: true, fill: color, stroke: none)
  } else {
    draw.circle((x, y), radius: 3.6 * u, fill: color, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 网格与 y 刻度
  for d in range(0, 91, step: 10) {
    draw.line(P(80, Y(d)), P(568, Y(d)), stroke: (paint: rgb("#444444"), thickness: 0.6pt))
    draw.line(P(74, Y(d)), P(80, Y(d)), stroke: 1pt)
    T(66, Y(d), str(d), size: 10pt, anchor: "east")
  }
  // x 刻度
  for n in range(0, 91, step: 10) {
    draw.line(P(X(n), 362), P(X(n), 368), stroke: 1pt)
    T(X(n), 386, str(n), size: 10pt)
  }
  // 坐标轴
  draw.line(P(80, 362), P(80, 26), stroke: 1pt)
  draw.line(P(80, 362), P(572, 362), stroke: 1pt)
  T(80, 14, [总剂量 (Gy)], size: 10pt)
  T(330, 406, [分次数], size: 10pt)

  // 常规分次（红）
  poly(((8, 12), (40, 80)), rgb("#e0245e"))
  dot(8, 12, rgb("#e0245e"), kind: "square")
  dot(40, 80, rgb("#e0245e"), kind: "square")
  T(250, 38, [常规分次], size: 10pt)

  // 超分次（青）
  poly(((30, 45), (80, 80)), rgb("#2a9ad5"))
  dot(30, 45, rgb("#2a9ad5"), kind: "square")
  dot(80, 80, rgb("#2a9ad5"), kind: "square")
  T(490, 118, [超分次], size: 10pt)

  // 低分次（橙）
  poly(((2, 16), (10, 30)), rgb("#f08a2a"))
  dot(2, 16, rgb("#f08a2a"))
  dot(4, 20, rgb("#f08a2a"))
  dot(4, 25, rgb("#f08a2a"))
  dot(5, 30, rgb("#f08a2a"))
  dot(10, 30, rgb("#f08a2a"))
  T(130, 260, [低分次], size: 10pt)
  // 指示箭头（指到低分次线）
  draw.line(P(148, 264), P(122, 250), stroke: 1.2pt)
  draw.line(P(122, 250), P(136, 252), stroke: 1.2pt)
  draw.line(P(122, 250), P(130, 262), stroke: 1.2pt)

  // 放射外科（蓝方点 + 黄点）
  dot(0, 10, rgb("#2a4ab5"), kind: "square")
  dot(1, 25, rgb("#2a4ab5"), kind: "square")
  dot(4, 12, rgb("#f2c94c"))
  T(140, 330, [放射外科], size: 10pt)
  draw.line(P(110, 340), P(92, 328), stroke: 1.2pt)
  draw.line(P(92, 328), P(106, 330), stroke: 1.2pt)
  draw.line(P(92, 328), P(100, 340), stroke: 1.2pt)
})
