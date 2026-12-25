// 图 9.3：具有超平面的合成线性可分数据集
#import "../fig_common.typ": *
#let W = 920
#let H = 792
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标系：x1∈[8.5,12]，x2∈[2.5,8.5]，原点区域
  let x0 = 95
  let x1p = 900
  let y0 = 700
  let y1p = 10
  let xm(v) = x0 + (v - 8.5) / 3.5 * (x1p - x0)
  let ym(v) = y0 - (v - 2.5) / 6.0 * (y0 - y1p)
  draw.line(P(x0, y1p), P(x0, y0), P(x1p, y0), stroke: (paint: black, thickness: 1pt))
  // 刻度
  for t in (9, 10, 11, 12) {
    draw.line(P(xm(t), y0), P(xm(t), y0 + 12), stroke: 0.7pt)
    draw.content(P(xm(t), y0 + 38), text(font: sans-font, size: 10pt, str(t)), anchor: "center", padding: 0pt)
  }
  for t in (3, 4, 5, 6, 7, 8) {
    draw.line(P(x0, ym(t)), P(x0 - 12, ym(t)), stroke: 0.7pt)
    draw.content(P(x0 - 24, ym(t)), text(font: sans-font, size: 10pt, rotate(-90deg, reflow: true, str(t))), anchor: "center", padding: 0pt)
  }
  draw.content(P(500, 760), text(font: sans-font, size: 12pt, "x1"), anchor: "center", padding: 0pt)
  draw.content(P(32, 350), text(font: sans-font, size: 12pt, rotate(-90deg, reflow: true, "x2")), anchor: "center", padding: 0pt)
  // 蓝色圆点（响应 -1，左上），绿色圆点（响应 +1，右下）
  let blue = ((8.9, 6.4), (9.1, 7.2), (9.3, 6.1), (9.6, 7.5), (9.8, 6.8), (10.0, 7.9), (10.2, 6.0), (9.0, 5.3), (9.4, 5.1), (10.5, 7.2), (8.8, 7.8), (9.7, 5.8), (10.1, 5.2), (8.7, 6.8), (10.9, 7.9), (10.4, 5.5))
  let green = ((10.0, 3.9), (10.3, 3.2), (10.5, 4.4), (10.7, 3.8), (10.9, 4.9), (11.1, 3.5), (11.3, 4.3), (11.5, 3.0), (11.7, 4.9), (11.9, 4.1), (11.0, 2.9), (11.6, 5.5), (10.2, 4.9), (10.8, 5.8), (11.2, 5.2), (10.6, 2.7))
  for (a, b) in blue { draw.circle(P(xm(a), ym(b)), radius: 11 * u, fill: rgb("#5b7fd4"), stroke: rgb("#3b5fa4")) }
  for (a, b) in green { draw.circle(P(xm(a), ym(b)), radius: 11 * u, fill: rgb("#4aa84a"), stroke: rgb("#2f7a2f")) }
  // 最优超平面：0.9927 x1 - 1.9779 x2 + 1.3467 = 0  → x2 = (0.9927 x1 + 1.3467)/1.9779
  let f1(v) = (0.9927 * v + 1.3467) / 1.9779
  let f2(v) = (0.9927 * v + 1.3467 - 1) / 1.9779
  let f3(v) = (0.9927 * v + 1.3467 + 1) / 1.9779
  draw.line(P(xm(8.5), ym(f1(8.5))), P(xm(12), ym(f1(12))), stroke: (paint: black, thickness: 2pt))
  draw.line(P(xm(8.5), ym(f2(8.5))), P(xm(12), ym(f2(12))), stroke: (paint: rgb("#e03a2a"), thickness: 1.6pt, dash: (7pt, 5pt)))
  draw.line(P(xm(8.5), ym(f3(8.5))), P(xm(12), ym(f3(12))), stroke: (paint: rgb("#e03a2a"), thickness: 1.6pt, dash: (7pt, 5pt)))
  // 其它两条候选线性超平面（黑色虚线）
  draw.line(P(xm(8.5), ym(6.75)), P(xm(12), ym(4.35)), stroke: (paint: black, thickness: 1.6pt, dash: (6pt, 4pt)))
  draw.line(P(xm(8.5), ym(5.35)), P(xm(12), ym(2.55)), stroke: (paint: black, thickness: 1.6pt, dash: (6pt, 4pt)))
})
