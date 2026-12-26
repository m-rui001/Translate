// =====================================================================
// 图 5.14 —— 最大成形力（maximum force）的概率密度函数
// 原图：figures/fig05-14.png（997×833，原图为英文轴标）
// 说明：横轴 3.5~4.3×10^4 N，纵轴 0~1.4×10^-3；
//       绘图区 x=103..973（4.3 刻度），y=36..749（0 在 y=749）；
//       单峰分布曲线按原图像素逐列量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 997
#let H = 833
#let wcm = 13.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en", region: "us")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 8pt, anchor: "center", style: "normal", fill: black) = draw.content(
  P(x, y), text(size: size, style: style, fill: fill)[#s], anchor: anchor, padding: 0pt,
)
// 数据坐标 → 像素（绘图区按原图实测）
#let x0 = 103
#let x1 = 973
#let y0 = 749
#let y1 = 36
#let X(v) = x0 + (v - 3.5) / 0.8 * (x1 - x0)
#let Y(v) = y0 - (v / 1.4) * (y0 - y1)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(x0, y0), P(988, y0), stroke: st(0.55pt, black))
  draw.line(P(x0, y0), P(x0, y1), stroke: st(0.55pt, black))
  // x 轴刻度与标签（3.5 ~ 4.3，步长 0.1）
  let xvals = ("3.5", "3.6", "3.7", "3.8", "3.9", "4", "4.1", "4.2", "4.3")
  for (i, s) in xvals.enumerate() {
    let px = X(3.5 + i * 0.1)
    draw.line(P(px, y0), P(px, y0 + 8), stroke: st(0.55pt, black))
    txt(px, 777, s, size: 7.8pt)
  }
  // y 轴刻度与标签（0 ~ 1.4，步长 0.2；右对齐于 x=99）
  let yvals = ("0", "0.2", "0.4", "0.6", "0.8", "1", "1.2", "1.4")
  for (i, s) in yvals.enumerate() {
    let py = Y(i * 0.2)
    draw.line(P(x0, py), P(x0 - 8, py), stroke: st(0.55pt, black))
    draw.content(P(99, py), text(size: 7.8pt)[#s], anchor: "east", padding: 0pt)
  }
  // 数量级标注（原图位置：左上 ×10^-3，右下 ×10^4）
  txt(132.5, 22, [×10#super[-3]], size: 8.5pt)
  txt(950, 806, [×10#super[4]], size: 8.5pt)

  // ---------- 概率密度曲线（按原图逐列量取的数据点）----------
  let pts = (
    (3.720, 0.000), (3.735, 0.010), (3.745, 0.025), (3.749, 0.032), (3.753, 0.039),
    (3.757, 0.047), (3.760, 0.052), (3.764, 0.058), (3.768, 0.069), (3.771, 0.088),
    (3.775, 0.109), (3.779, 0.139), (3.782, 0.176), (3.786, 0.220), (3.790, 0.276),
    (3.793, 0.340), (3.797, 0.399), (3.801, 0.471), (3.804, 0.548), (3.808, 0.624),
    (3.812, 0.700), (3.815, 0.777), (3.819, 0.841), (3.823, 0.898), (3.826, 0.955),
    (3.830, 1.024), (3.834, 1.095), (3.837, 1.155), (3.841, 1.207), (3.845, 1.251),
    (3.849, 1.264), (3.852, 1.264), (3.856, 1.262), (3.860, 1.241), (3.863, 1.193),
    (3.867, 1.125), (3.871, 1.045), (3.874, 0.950), (3.878, 0.842), (3.882, 0.732),
    (3.885, 0.624), (3.889, 0.520), (3.893, 0.424), (3.896, 0.335), (3.900, 0.254),
    (3.904, 0.186), (3.907, 0.124), (3.911, 0.073), (3.915, 0.033), (3.918, 0.015),
    (3.922, 0.005), (3.928, 0.000),
  )
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    draw.line(P(X(a.at(0)), Y(a.at(1))), P(X(b.at(0)), Y(b.at(1))), stroke: st(0.55pt, black))
  }

  // ---------- 轴标题（原图为斜体英文）----------
  txt(527, 813.5, [maximum force in N], size: 8.5pt, style: "italic")
  draw.content(
    P(20, 395),
    text(size: 8.5pt, style: "italic", rotate(-90deg, reflow: true)[probability density function]),
    anchor: "center", padding: 0pt,
  )
})
