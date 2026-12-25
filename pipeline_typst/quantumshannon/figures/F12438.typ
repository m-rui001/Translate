// F12438：优化态（蓝实线)与最大相干信息（绿虚线）随信道参数 p 的变化曲线
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 11cm, height: 11cm * 587 / 813, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 813
#let H = 587
#let u = 11 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt

#let ink = rgb("#111111")
#let blue = rgb("#1a1ae6")
#let green = rgb("#1a8c1a")

// 数据坐标 -> 像素坐标（绘图框 x 106..736，y 54..527）
#let X(p) = 106 + p * 630
#let Y(v) = 527 - v * 473
#let D(p, v) = P(X(p), Y(v))

// 最大相干信息：v = 1 - (p/p_c)^0.78，p_c=0.2525，p≥p_c 为 0
#let p0 = 0.2525
#let ci(p) = if p >= p0 { 0 } else { 1 - calc.pow(p / p0, 0.78) }

#let T(x, y, body, sz: 26, anchor: "center") = draw.content(
  P(x, y), anchor: anchor, text(font: "Arial", size: L(sz), fill: ink, body)
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 坐标框 =====
  draw.rect(P(106, 54), P(736, 527), fill: none, stroke: (paint: ink, thickness: L(4)))
  // 刻度（朝内）与数字
  for i in range(6) {
    let p = i / 5
    draw.line(D(p, 0), D(p, 0.018), stroke: (paint: ink, thickness: L(3.5)))
    draw.line(D(p, 1), D(p, 0.982), stroke: (paint: ink, thickness: L(3.5)))
    T(X(p), 550, str(calc.round(p, digits: 1)), sz: 26)
  }
  for i in range(6) {
    let v = i / 5
    draw.line(D(0, v), D(0.013, v), stroke: (paint: ink, thickness: L(3.5)))
    draw.line(D(1, v), D(0.987, v), stroke: (paint: ink, thickness: L(3.5)))
    T(90, Y(v) + 4, if i == 0 { "0" } else if i == 5 { "1" } else { str(v) }, sz: 26)
  }
  T(421, 572, "信道参数 p", sz: 30)

  // ===== 绿色虚线：最大相干信息 =====
  let seg = ()
  for i in range(121) {
    let p = p0 * i / 120
    seg.push(D(p, ci(p)))
  }
  draw.line(..seg, stroke: (paint: green, thickness: L(3.5), dash: "dashed"))
  draw.line(D(p0, 0), D(1, 0), stroke: (paint: green, thickness: L(3.5), dash: "dashed"))

  // ===== 蓝色实线：优化态 =====
  // p < 0.2525 恒为 0.5；其后垂直跌落为 0，再沿 0 延伸
  let pz = 0.2525
  draw.line(D(0, 0.5), D(pz, 0.5), D(pz, 0), D(1, 0), stroke: (paint: blue, thickness: L(4)), join: "round")

  // ===== 图例框 =====
  draw.rect(P(180, 56), P(724, 138), fill: white, stroke: (paint: ink, thickness: L(3)))
  draw.line(P(188, 78), P(280, 78), stroke: (paint: blue, thickness: L(3.5)))
  T(298, 78, "最优态", sz: 28, anchor: "start")
  // 绿虚线图例（像素坐标直接画）
  draw.line(P(188, 112), P(280, 112), stroke: (paint: green, thickness: L(3.5), dash: "dashed"))
  T(298, 112, "最大相干信息", sz: 28, anchor: "start")
})
