// =====================================================================
// 图 8.2 —— 常见可充电电池体系的重力 / 体积能量密度对比（CeTZ 手工重绘）
// 原图：figures/fig8.2.png（1084×684 px）
// 横轴：体积能量密度 0–800 Wh/l；纵轴：重力能量密度 0–300 Wh/kg。
// 蓝色椭圆表示各体系范围，部分小椭圆用引线标注。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1084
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
#let xmax = 800
#let ymax = 300
// 数据 -> 像素换算
#let X(v) = x0 + v / xmax * (x1 - x0)
#let Y(v) = yb - v / ymax * (yb - yt)

#let c-blue = rgb("#384aa3")

// 用 72 点闭合多段线手工绘制椭圆（cetz 0.5.3 无内置 ellipse）
#let ellipse(cx, cy, rx, ry, stroke-style) = {
  let pts = range(0, 72).map(i => {
    let a = 2 * calc.pi * i / 72
    P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  })
  draw.line(..pts, close: true, fill: none, stroke: stroke-style)
}

// 椭圆：名称、中心、半轴（原图像素）
#let ellipses = (
  ("NMC", 695, 166, 302, 101),
  ("LFP", 417, 311, 126, 82),
  ("NiCd", 383, 493, 103, 41),
  ("NiMh", 394, 447, 92, 16),
  ("铅酸", 218, 497, 40, 41),
  ("NaNiCl", 314, 349, 16, 46),
  ("NaS", 300, 376, 7, 20),
  ("VRFB", 164, 534, 4, 6),
)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, yt), P(x0, yb), stroke: 1.2pt)
  draw.line(P(x0, yb), P(x1, yb), stroke: 1.2pt)

  // 刻度：次刻度每 10（x 轴每 20），主刻度每 100，标签 0–800 / 0–300
  for v in range(0, xmax + 1, step: 20) {
    let major = calc.rem(v, 100) == 0
    let len = if major { 11 } else { 5 }
    draw.line(P(X(v), yb), P(X(v), yb + len), stroke: 0.8pt)
    if major {
      draw.content(P(X(v), yb + 18), text(size: 11pt, str(v)), anchor: "north")
    }
  }
  for v in range(0, ymax + 1, step: 10) {
    let major = calc.rem(v, 100) == 0
    let len = if major { 11 } else { 5 }
    draw.line(P(x0, Y(v)), P(x0 - len, Y(v)), stroke: 0.8pt)
    if major {
      draw.content(P(x0 - 18, Y(v)), text(size: 11pt, str(v)), anchor: "east")
    }
  }

  // 轴标题
  draw.content(P((x0 + x1) / 2, 640), text(size: 13pt)[体积能量密度（Wh/l）], anchor: "center")
  draw.content(P(28, (yt + yb) / 2), text(size: 13pt, rotate(-90deg, reflow: true)[质量能量密度（Wh/kg）]), anchor: "center")

  // 绘制所有蓝色椭圆
  for (name, cx, cy, rx, ry) in ellipses {
    ellipse(cx, cy, rx, ry, 1.2pt + c-blue)
  }

  // 椭圆内标签
  draw.content(P(695, 175), text(size: 11pt)[NMC], anchor: "center")
  draw.content(P(417, 305), text(size: 11pt)[LFP], anchor: "center")
  draw.content(P(383, 498), text(size: 11pt)[NiCd], anchor: "center")
  draw.content(P(218, 495), text(size: 11pt)[铅酸], anchor: "center")

  // 引线标注：NaNiCl
  draw.content(P(222, 282), text(size: 11pt)[NaNiCl], anchor: "center")
  draw.line(P(242, 292), P(300, 337), stroke: 0.9pt)
  // 引线标注：NaS
  draw.content(P(220, 424), text(size: 11pt)[NaS], anchor: "center")
  draw.line(P(249, 432), P(295, 396), stroke: 0.9pt)
  // 引线标注：NiMh
  draw.line(P(486, 443), P(501, 434), stroke: 0.9pt)
  draw.content(P(505, 432), text(size: 11pt)[NiMh], anchor: "west")
  // 引线标注：VRFB
  draw.line(P(168, 540), P(200, 553), stroke: 0.9pt)
  draw.content(P(212, 554), text(size: 11pt)[VRFB], anchor: "west")
})
