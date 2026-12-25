// =====================================================================
// 图 5.27 —— 正常组织并发症概率（NTCP）与剂量关系：m=0.5 与 m=1.0
// 原图：fig_5.27.png（1245×527 px）
// 纯 CeTZ 手绘：两个并排面板的 NTCP 曲线、网格、D50 标记与读数，
// 以及斜率参数 m 的横线示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1245
#let H = 527
#let wcm = 17
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 7.5pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let brown = rgb("#b5651d")
#let teal = rgb("#2a9d9a")
#let gridc = rgb("#e8e8e8")

// 面板参数：x0=剂量0处像素，x1=剂量145处像素，y0=NTCP=1.1，y1=NTCP=0
#let plot(px0, title-r, d50, mval, k, mark-d, mark-v, r-d50-text, m-text) = {
  let x0 = px0 + 30
  let x1 = px0 + 590
  let ytop = 22
  let yzero = 405
  let yscale = (yzero - ytop) / 1.1
  let X(d) = x0 + d / 145 * (x1 - x0)
  let Y(v) = yzero - v * 380
  // 外框（青绿圆角）
  draw.rect(P(px0 + 2, 8), P(px0 + 600, 458), fill: white, stroke: (paint: teal, thickness: 1pt), radius: 8pt)
  // 网格
  for d in range(0, 141, step: 10) {
    draw.line(P(X(d), ytop), P(X(d), 422), stroke: (paint: gridc, thickness: 0.5pt))
  }
  for v in (0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0) {
    draw.line(P(x0, Y(v)), P(x1, Y(v)), stroke: (paint: gridc, thickness: 0.5pt))
    T(x0 - 8, Y(v), if v == 1.0 { "1" } else { "0." + str(calc.round(v * 10)) }, size: 7pt, anchor: "east")
  }
  T(x0 - 8, ytop, "1.1", size: 7pt, anchor: "east")
  T(x0 - 8, 447, "-0.1", size: 7pt, anchor: "east")
  // 轴（青绿）
  draw.line(P(x0, ytop), P(x0, yzero + 16), stroke: teal)
  draw.line(P(x0, yzero + 16), P(x0 + 8, yzero + 8), stroke: teal)
  draw.line(P(x0, yzero + 16), P(x0 + 4, yzero + 22), stroke: teal)
  draw.line(P(x0, yzero), P(x1 + 10, yzero), stroke: teal)
  draw.line(P(x1 + 10, yzero), P(x1, yzero - 7), stroke: teal)
  draw.line(P(x1 + 10, yzero), P(x1, yzero + 7), stroke: teal)
  for d in range(0, 141, step: 10) {
    draw.line(P(X(d), yzero), P(X(d), yzero + 5), stroke: teal)
    T(X(d), yzero + 18, str(d), size: 7pt, fill: teal)
  }
  T(px0 + 300, 14, [NTCP（相对单位）], size: 9pt, fill: teal, anchor: "west")
  T(px0 + 300, 446, [剂量 (Gy)], size: 9pt, fill: teal)
  // NTCP 曲线（logistic）
  let pts = ()
  for i in range(0, 146) {
    let d = i
    let v = 1 / (1 + calc.exp(-k * (d - d50)))
    pts.push(P(X(d), Y(v)))
  }
  draw.line(..pts, stroke: (paint: brown, thickness: 2.4pt))
  // 50% 标记点与竖直虚线
  draw.circle(P(X(mark-d), Y(mark-v)), radius: 8 * u, fill: rgb("#f2c94c"), stroke: (paint: brown, thickness: 2pt))
  for j in range(16) {
    let y = yzero - j * 23
    draw.line(P(X(mark-d), y), P(X(mark-d), y - 10), stroke: (paint: brown, thickness: 1.2pt))
  }
  T(title-r.at(0), title-r.at(1), title-r.at(2), size: 9pt, fill: teal)
  // 底部两条参数横线与圆点
  let yy1 = 360
  let yy2 = 386
  draw.line(P(X(60), yy1), P(X(110), yy1), stroke: (paint: brown, thickness: 2pt))
  draw.line(P(X(60), yy2), P(X(110), yy2), stroke: (paint: brown, thickness: 2pt))
  draw.circle(P(X(85), yy1), radius: 7 * u, fill: rgb("#f2c94c"), stroke: (paint: brown, thickness: 1.6pt))
  draw.circle(P(X(85), yy2), radius: 7 * u, fill: rgb("#f2c94c"), stroke: (paint: brown, thickness: 1.6pt))
  T(X(60), yy1 - 18, r-d50-text, size: 8.5pt, fill: teal, anchor: "west")
  T(X(60), yy2 - 18, m-text, size: 8.5pt, fill: teal, anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左面板：D50=50, m=0.5
  plot(4, (352, 224, [NTCP = 0.5000]), 50, 0.5, 0.105, 50, 0.52, [D50 = 50.0], [m = 0.50])
  // 右面板：D50=60, m=1.0，标记点 48 Gy 处 0.4338
  plot(638, (1060, 222, [NTCP = 0.4338]), 60, 1.0, 0.028, 48, 0.4338, [D50 = 60.0], [m = 1.00])
})
