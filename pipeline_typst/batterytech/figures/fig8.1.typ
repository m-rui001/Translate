// =====================================================================
// 图 8.1 —— 不同电池体系的重力 / 体积能量密度对比（CeTZ 手工重绘）
// 原图：figures/fig8.1.png（1100×684 px）
// 横轴：体积能量密度 0–1200 Wh/l；纵轴：重力能量密度 0–800 Wh/kg。
// 椭圆为各技术路线的典型范围；室温钠离子 用蓝色椭圆和引线标注。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1100
#let H = 684
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 绘图区像素边界（原图）：左 143，右 1054，上 28，下 576
#let x0 = 143
#let x1 = 1054
#let yt = 28
#let yb = 576
// 数据坐标范围
#let xmax = 1200
#let ymax = 800
// 数据 -> 像素换算
#let X(v) = x0 + v / xmax * (x1 - x0)
#let Y(v) = yb - v / ymax * (yb - yt)

// 颜色
#let c-red = rgb("#df4b3f")
#let c-blue = rgb("#384aa3")

// 用 72 点闭合多段线手工绘制椭圆（cetz 0.5.3 无内置 ellipse）
#let ellipse(cx, cy, rx, ry, stroke-style) = {
  let pts = range(0, 72).map(i => {
    let a = 2 * calc.pi * i / 72
    P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  })
  draw.line(..pts, close: true, fill: none, stroke: stroke-style)
}

// 各技术体系的椭圆：中心、半轴（均为原图像素）
#let ellipses = (
  ("第 2a 代", 567, 474, 104, 38),
  ("第 2b 代", 645, 441, 105, 41),
  ("第 3a 代", 778, 443, 101, 43),
  ("第 3b 代", 845, 357, 66, 18),
  ("SSB", 768, 345, 228, 108),
  ("锂硫", 428, 255, 58, 86),
  ("锂空气", 730, 137, 58, 102),
)
// 椭圆内文字位置（原图像素）
#let labels = (
  ("第 2a 代", 567, 474),
  ("第 2b 代", 650, 432),
  ("第 3a 代", 790, 432),
  ("第 3b 代", 845, 357),
  ("SSB", 768, 335),
  ("锂硫", 428, 255),
  ("锂空气", 730, 135),
)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, yt), P(x0, yb), stroke: 1.2pt)
  draw.line(P(x0, yb), P(x1, yb), stroke: 1.2pt)

  // 刻度：次刻度每 20（x）/ 20（y），主刻度每 200，标签 0–1200 / 0–800
  for v in range(0, xmax + 1, step: 20) {
    let major = calc.rem(v, 200) == 0
    let len = if major { 11 } else { 5 }
    draw.line(P(X(v), yb), P(X(v), yb + len), stroke: 0.8pt)
    if major {
      let lab = if v == 1000 { "1.000" } else if v == 1200 { "1.200" } else { str(v) }
      draw.content(P(X(v), yb + 18), text(size: 11pt, lab), anchor: "north")
    }
  }
  for v in range(0, ymax + 1, step: 20) {
    let major = calc.rem(v, 200) == 0
    let len = if major { 11 } else { 5 }
    draw.line(P(x0, Y(v)), P(x0 - len, Y(v)), stroke: 0.8pt)
    if major {
      draw.content(P(x0 - 18, Y(v)), text(size: 11pt, str(v)), anchor: "east")
    }
  }

  // 轴标题
  draw.content(P((x0 + x1) / 2, 640), text(size: 13pt)[体积能量密度（Wh/l）], anchor: "center")
  draw.content(P(28, (yt + yb) / 2), text(size: 13pt, rotate(-90deg, reflow: true)[质量能量密度（Wh/kg）]), anchor: "center")

  // 各技术体系的椭圆（室温钠离子 蓝色，其余红色）
  for (name, cx, cy, rx, ry) in ellipses {
    ellipse(cx, cy, rx, ry, 1.2pt + c-red)
  }
  // 室温钠离子 蓝色小椭圆
  ellipse(332, 478, 26, 38, 1.4pt + c-blue)

  // 椭圆内标签
  for (name, cx, cy) in labels {
    draw.content(P(cx, cy), text(size: 11pt, name), anchor: "center")
  }

  // 室温钠离子 标签与引线
  draw.content(P(240, 408), text(size: 11pt)[室温钠离子], anchor: "center")
  draw.line(P(278, 425), P(323, 463), stroke: 0.9pt)
})
