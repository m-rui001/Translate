// biostats 第 5–8 章手写 CeTZ 矢量图共用辅助函数（VecHugB2）
// 坐标约定：使用原图像素坐标（左上原点、y 向下），各图按 u = 画布宽cm / 原图宽px 换算。
#import "@preview/cetz:0.5.3": canvas, draw

#let P(u, x, y) = (x * u, -y * u)

// 满幅白色底板：固定包围盒，防止 CeTZ 自动裁切造成坐标漂移
#let bg(u, w, h) = draw.rect(P(u, 0, 0), P(u, w, h), fill: white, stroke: none)

#let rect(u, x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = draw.rect(
  P(u, x0, y0), P(u, x1, y1), fill: fill, stroke: stroke, radius: radius * u,
)

#let ln(u, x1, y1, x2, y2, stroke: 0.7pt + rgb("#333333"), ..a) = draw.line(
  P(u, x1, y1), P(u, x2, y2), stroke: stroke, ..a,
)

#let pl(u, pts, stroke: 0.8pt + rgb("#333333"), ..a) = {
  let pp = pts.map(p => P(u, p.at(0), p.at(1)))
  draw.line(..pp, stroke: stroke, ..a)
}

#let dot(u, x, y, r: 2.0, fill: black, stroke: none) = draw.circle(
  P(u, x, y), radius: r * u, fill: fill, stroke: stroke,
)

#let txt(u, x, y, body, size: 8pt, fill: black, anchor: "center") = draw.content(
  P(u, x, y), text(size: size, fill: fill)[#body], anchor: anchor,
)

// 旋转文字（用于纵轴标题）：ang 为 Typst 角度
#let txtr(u, x, y, body, size: 8pt, fill: black, ang: -90deg) = draw.content(
  P(u, x, y), text(size: size, fill: fill, rotate(ang, reflow: true)[#body]), anchor: "center",
)

// 带箭头直线
#let arw(u, x1, y1, x2, y2, stroke: 0.8pt + rgb("#333333"), fill: rgb("#333333"), scale: 0.55, ..a) = draw.line(
  P(u, x1, y1), P(u, x2, y2), stroke: stroke, mark: (end: "stealth", fill: fill, scale: scale), ..a,
)

// ggplot 默认灰色面板 + 白色主/次网格
#let gpanel(u, x0, y0, x1, y1, fill: rgb("#EBEBEB"), gx: (), gy: (), grid: 0.5pt + white) = {
  draw.rect(P(u, x0, y0), P(u, x1, y1), fill: fill, stroke: none)
  for x in gx { draw.line(P(u, x, y0), P(u, x, y1), stroke: grid) }
  for y in gy { draw.line(P(u, x0, y), P(u, x1, y), stroke: grid) }
}

// ggplot 风格坐标轴：xticks/yticks 为 ((像素位置, 标签), ...)
#let gaxis(u, x0, y0, x1, y1, xticks: (), yticks: (), xlab: none, ylab: none,
           tick: 7pt, lab: 8pt, col: rgb("#4D4D4D"), xoff: 12, yoff: 8, xlab-off: 36, ylab-off: 42) = {
  for (x, t) in xticks {
    draw.line(P(u, x, y1), P(u, x, y1 + 3), stroke: 0.6pt + col)
    txt(u, x, y1 + xoff, t, size: tick, fill: col, anchor: "north")
  }
  for (y, t) in yticks {
    draw.line(P(u, x0 - 3, y), P(u, x0, y), stroke: 0.6pt + col)
    txt(u, x0 - yoff, y, t, size: tick, fill: col, anchor: "east")
  }
  if xlab != none { txt(u, (x0 + x1) / 2, y1 + xlab-off, xlab, size: lab, fill: black) }
  if ylab != none { txtr(u, x0 - ylab-off, (y0 + y1) / 2, ylab, size: lab, fill: black) }
}

// standard ggplot theme_bw / base-R 白底黑框面板
#let bpanel(u, x0, y0, x1, y1, gx: (), gy: (), grid: 0.4pt + rgb("#D9D9D9"), frame: 0.9pt + black) = {
  draw.rect(P(u, x0, y0), P(u, x1, y1), fill: white, stroke: none)
  for x in gx { draw.line(P(u, x, y0), P(u, x, y1), stroke: grid) }
  for y in gy { draw.line(P(u, x0, y), P(u, x1, y), stroke: grid) }
  draw.rect(P(u, x0, y0), P(u, x1, y1), fill: none, stroke: frame)
}

// 确定性伪随机数（0..1）：用于大型散点云的定性重绘，保证构建结果稳定
#let rnd(i, seed: 1) = {
  let x = calc.sin(i * 12.9898 + seed * 78.233) * 43758.5453
  x - calc.floor(x)
}

// 近似标准正态（Box-Muller）
#let gauss(i, seed: 1) = {
  let a = rnd(i, seed: seed)
  let b = rnd(i + 1000, seed: seed + 3)
  calc.sqrt(-2 * calc.ln(a + 0.000001)) * calc.cos(2 * calc.pi * b)
}

// 椭圆采样点（中心 cx,cy；半轴 rx,ry；旋转角 ang；n 段）
#let ellipse-pts(cx, cy, rx, ry, ang: 0, n: 32) = range(n).map(k => {
  let a = 2 * calc.pi * k / n
  let ex = rx * calc.cos(a); let ey = ry * calc.sin(a)
  (cx + ex * calc.cos(ang) - ey * calc.sin(ang), cy + ex * calc.sin(ang) + ey * calc.cos(ang))
})
