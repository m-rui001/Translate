// =====================================================================
// 图 9.12 —— 约 100 个 C/C++/Java 程序中语句百分比发生率的密度（3×3 面板）
// 原图：figures/9.12.png（1405×1467 px）
// 九个面板分别为不同语句类别；红/绿/蓝曲线为三种语言，标题在各面板右上角。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.6
#let u = W / 1405
#set page(width: W*1cm, height: 1467 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let cols = (rgb("#ff1010"), rgb("#20e020"), rgb("#1020ff"))

// 面板参数：标题、x 上限、y 上限、x 刻度、y 刻度、三条曲线的 (峰值位置比例, 宽度, 高度比例)
#let panels = (
  ("功能", 0.14, 50, (0.0, 0.04, 0.08, 0.12), (0, 10, 20, 30, 40, 50), ((0.20, 0.045, 1.0), (0.32, 0.075, 0.63), (0.49, 0.11, 0.55))),
  ("赋值", 0.45, 12, (0.0, 0.1, 0.2, 0.3, 0.4), (0, 2, 4, 6, 8, 10, 12), ((0.48, 0.05, 0.96), (0.49, 0.06, 0.86), (0.48, 0.065, 0.83))),
  ("返回", 0.13, 35, (0.0, 0.04, 0.08, 0.12), (0, 5, 10, 15, 20, 25, 30, 35), ((0.27, 0.06, 1.0), (0.35, 0.09, 0.76), (0.39, 0.12, 0.96))),
  ("如果", 0.10, 14, (0.0, 0.05, 0.10), (0, 2, 4, 6, 8, 10, 12, 14), ((0.32, 0.09, 0.95), (0.35, 0.10, 0.85), (0.32, 0.10, 0.86))),
  ("声明", 0.32, 10, (0.0, 0.1, 0.2, 0.3), (0, 2, 4, 6, 8, 10), ((0.065, 0.045, 1.0), (0.10, 0.075, 0.75), (0.13, 0.105, 0.56))),
  ("While 循环", 0.14, 200, (0.0, 0.04, 0.08, 0.12), (0, 50, 100, 150, 200), ((0.18, 0.05, 1.0), (0.22, 0.07, 0.55), (0.29, 0.09, 0.90))),
  ("否则", 0.07, 60, (0.0, 0.02, 0.04, 0.06), (0, 10, 20, 30, 40, 50, 60), ((0.17, 0.055, 1.0), (0.18, 0.065, 0.80), (0.18, 0.065, 0.95))),
  ("中断", 0.045, 120, (0.0, 0.02, 0.04), (0, 20, 40, 60, 80, 100, 120), ((0.18, 0.075, 1.0), (0.18, 0.085, 0.80), (0.20, 0.085, 1.0))),
  ("交换机", 0.011, 400, (0.0, 0.005, 0.010), (0, 100, 200, 300, 400), ((0.10, 0.06, 1.0), (0.14, 0.085, 0.66), (0.11, 0.075, 0.90))),
)

#context canvas({
  draw.rect(P(0, 0), P(1405, 1467), fill: white, stroke: none)
  for (pi, (title, xmax, ymax, xt, yt, curves)) in panels.enumerate() {
    let x0 = 110 + calc.rem(pi, 3) * 462
    let x1 = x0 + 330
    let yo = 30 + calc.quo(pi, 3) * 480
    let yb = yo + 335
    let X(v) = x0 + v / xmax * (x1 - x0)
    let Y(v) = yb - v / ymax * (yb - yo)
    draw.line(P(x0, yo), P(x0, yb), stroke: 1.4pt + K)
    draw.line(P(x0, yb), P(x1, yb), stroke: 1.4pt + K)
    for v in xt {
      draw.line(P(X(v), yb), P(X(v), yb + 8), stroke: 1.2pt + K)
      draw.content(P(X(v), yb + 30), text(size: 8pt)[#v], anchor: "center")
    }
    for v in yt {
      draw.line(P(x0 - 8, Y(v)), P(x0, Y(v)), stroke: 1.2pt + K)
      draw.content(P(x0 - 14, Y(v)), text(size: 8pt)[#v], anchor: "east")
    }
    draw.content(P(x1 - 6, yo + 34), text(size: 11pt)[#title], anchor: "east")
    for (k, (frac, wd, pk)) in curves.enumerate() {
      let mu = frac * xmax
      let sd = wd * xmax
      let pts = ()
      for i in range(0, 81) {
        let t = i / 80 * xmax
        let d = t - mu
        let s = if d < 0 { sd * 0.7 } else { sd * 1.35 }
        let val = calc.max(0, pk * ymax * calc.exp(-calc.pow(d / s, 2) / 2))
        pts.push(P(X(t), Y(calc.min(ymax, val))))
      }
      for i in range(80) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.5pt + cols.at(k)) }
    }
  }
})
