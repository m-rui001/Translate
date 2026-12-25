// 图 3.7：弱裸 JNW 奇点（右）与 Schwarzschild 黑洞（左）的薄吸积盘图像比较
#set page(width: 15cm, height: (15 * 403 / 1215) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1215
#let H = 403
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let left-panel(ox, oy, w, h, kind, lab, axes) = {
    let (xmin, xmax, ymin, ymax) = axes
    let X(v) = ox + (v - xmin) / (xmax - xmin) * w
    let Y(v) = oy + (ymax - v) / (ymax - ymin) * h
    if kind == "heat" {
      // 吸积盘热图：沿水平方向拉长的暖色椭圆盘，中间白/蓝色阴影区与亮环
      let n = 26
      for k in range(0, n) {
        let t = k / (n - 1)
        let col = if t < 0.12 { rgb("#b2182b") } else if t < 0.3 { rgb("#d6604d") } else if t < 0.5 { rgb("#f4a582") } else if t < 0.68 { rgb("#fddbc7") } else if t < 0.84 { rgb("#f7f7f7") } else { rgb("#e0e8f0") }
        // 由外向内收缩的椭圆盘
        let rx = 1.0 - t * 0.72
        let ry = 1.0 - t * 0.9
        draw.circle(P(X(0), Y(1)), radius: rx * w * 0.5 * u, fill: col, stroke: none)
      }
      // 扁平盘：用拉伸椭圆覆盖
      for k in range(0, 18) {
        let t = k / 17
        let col = if t < 0.2 { rgb("#b2182b") } else if t < 0.45 { rgb("#d6604d") } else if t < 0.65 { rgb("#f4a582") } else if t < 0.8 { rgb("#fddbc7") } else { rgb("#f7f7f7") }
        let ry2 = 0.22 - t * 0.18
        let rx2 = 0.95 - t * 0.55
        draw.circle(P(X(0), Y(1)), radius: rx2 * (xmax - xmin) / (ymax - ymin) * 0.34 * h * u * 1.35, fill: col, stroke: none)
      }
      // 黑色内阴影与蓝色/橙色边缘环
      draw.circle(P(X(0), Y(1)), radius: 0.16 * w * u, fill: rgb("#151515"), stroke: none)
      draw.circle(P(X(0), Y(1)), radius: 0.115 * w * u, fill: white, stroke: none)
      draw.circle(P(X(0), Y(1)), radius: 0.09 * w * u, stroke: 1.6pt + rgb("#e67e22"))
      draw.circle(P(X(0), Y(1)), radius: 0.07 * w * u, stroke: 1.2pt + rgb("#2e6da4"))
      draw.line(P(X(-0.8), Y(1)), P(X(0.8), Y(1)), stroke: 0.5pt + gray)
      draw.line(P(X(0), Y(-4)), P(X(0), Y(14)), stroke: 0.5pt + gray)
    } else {
      // 轮廓图：橙色/蓝色/黑色环
      draw.line(P(X(xmin), Y(0)), P(X(xmax), Y(0)), stroke: 0.5pt + gray)
      draw.line(P(X(0), Y(ymin)), P(X(0), Y(ymax)), stroke: 0.5pt + gray)
      let R = w * 0.22
      // 外橙环
      draw.circle(P(X(0), Y(0.8)), radius: R * u, stroke: 1.8pt + rgb("#e67e22"))
      draw.circle(P(X(0), Y(0.8)), radius: R * 0.46 * u, stroke: 1.8pt + rgb("#e67e22"))
      // 蓝色内环（下方弧与侧弧）
      draw.circle(P(X(0), Y(0.1)), radius: R * 0.72 * u, stroke: 1.8pt + rgb("#2e4ea4"))
      // 遮挡形成断开：用白色弧线覆盖上半部一段
      draw.circle(P(X(0), Y(3.5)), radius: R * 0.95 * u, fill: white, stroke: none)
      draw.circle(P(X(0), Y(3.5)), radius: R * 0.95 * u, stroke: 1.8pt + rgb("#e67e22"))
    }
    // 坐标刻度和标签
    draw.content(P(ox + w / 2, oy + h + 20), text(size: 8pt)[$alpha, "[" "M" "]"$])
    draw.content(P(ox - 30, oy + h / 2), text(size: 8pt, rotate(-90deg, reflow: true)[$beta, "[" "M" "]"$]))
    let ticks-x = if kind == "heat" { (-20, 0, 20) } else { (-4, 0, 4) }
    let ticks-y = if kind == "heat" { (-10, 0, 10) } else { (-4, 0, 4) }
    for v in ticks-x { draw.content(P(X(v), oy + h + 8), text(size: 6.5pt, str(v))) }
    for v in ticks-y { draw.content(P(ox - 5, Y(v)), anchor: "east", text(size: 6.5pt, str(v))) }
  }
  left-panel(40, 30, 520, 330, "contour", [[Schwarzschild]], (-30, 30, -15, 20))
  left-panel(650, 30, 520, 330, "contour", [[JNW gamma=0.51]], (-5, 5, -4, 4))
})
