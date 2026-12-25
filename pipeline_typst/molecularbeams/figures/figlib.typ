// 分子束一书插图重绘公共函数库（CeTZ 0.5.3）
// 所有坐标沿用原图像素坐标（左上原点、y 向下），单位 u = 画布宽 cm / 原图宽 px。
#import "@preview/cetz:0.5.3": canvas, draw

// 通用页面：白色满幅底板固定坐标系包围盒。
#let page-setup(w-px, h-px, w-cm: 12) = {
  let u = w-cm / w-px
  set page(width: w-px * u * 1cm, height: h-px * u * 1cm, margin: 0pt)
  set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
  return (u: u, w: w-px * u * 1cm, h: h-px * u * 1cm)
}

// 根据像素坐标计算 P 函数；返回 (P, u)
#let coords(u) = (
  P: (x, y) => (x * u, -y * u),
  u: u,
)

// 线宽换算：像素 → pt（1px 约 u cm）
#let px(u, n) = n * u * 1cm

// 画文字标签（像素坐标，左上对齐）
#let label(x, y, body, size: 8pt, fill: black, anchor: "center", rotate: 0deg) = {
  draw.content((x, y), [ #text(size: size, fill: fill, rotate(rotate, reflow: true, body)) ], anchor: anchor)
}

// 多段折线（像素点列）
#let pline(pts, stroke: 0.8pt + black, close: false, fill: none) = {
  draw.line(..pts, stroke: stroke, close: close, fill: fill)
}

// Catmull-Rom 平滑插值：由手选控制点生成平滑曲线采样点
#let smooth-pts(pts, n: 8) = {
  let N = pts.len()
  if N < 3 { return pts }
  let out = ()
  for i in range(0, N - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 >= N { pts.at(N - 1) } else { pts.at(i + 2) }
    for j in range(0, n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(N - 1))
  return out
}

// 平滑曲线绘制
#let scurve(pts, stroke: 0.8pt + black, n: 8) = {
  draw.line(..smooth-pts(pts, n: n), stroke: stroke)
}

// 平滑闭合填充区域
#let sfilled(pts, fill: luma(220), stroke: none, n: 8) = {
  draw.line(..smooth-pts(pts, n: n), fill: fill, stroke: stroke, close: true)
}
