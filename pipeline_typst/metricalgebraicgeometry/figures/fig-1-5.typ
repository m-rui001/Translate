// 图 1.5：三次曲线 x^3 + y^3 + 5x^2 - 2xy + x - 1 = 0（蓝）
// 及其直径的包络 9xy + 15y - 1 = 0（红）、与 (2:1:0) 相关的直径（绿）
// 和直径二次曲线（黄）。原图网格相对代数坐标整体右移 4 个单位。
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：与原图 (1068, 447) 同比例
#let W = 14.0
#let H = 14.0 * 447 / 1068
#let u = W / 1068
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

#let ink = rgb("#1c1c1b")
#let blue = rgb("#009ee3")
#let red = rgb("#e30513")
#let yellow = rgb("#ffdd00")
#let green = rgb("#00973a")

// 原图像素坐标：坐标原点与每单位像素数
#let ox = 444.5
#let oy = 224.5
#let s = 46.6
#let px(x) = ox + s * x
#let py(y) = oy - s * y

// 蓝色三次曲线（把代数坐标 x 平移为 x-4 后的实轨迹）
#let cubic = ((-2.00, 2.41), (-1.38, 1.37), (-0.61, -0.28), (-0.31, -0.80), (-0.08, -1.09), (0.18, -1.32), (0.46, -1.48), (0.77, -1.58), (1.21, -1.63), (1.69, -1.56), (2.17, -1.39), (2.61, -1.13), (2.94, -0.83), (3.19, -0.51), (3.33, -0.21), (3.55, 0.48), (3.73, 0.79), (3.86, 0.92), (4.00, 1.00), (4.13, 1.02), (4.25, 0.97), (4.35, 0.84), (4.40, 0.63), (4.31, -0.52), (4.35, -0.85), (4.46, -1.20), (4.68, -1.65), (5.00, -2.19), (6.00, -3.50))

// 红色包络的两支（竖直渐近线 x = 7/3）
#let envL = ((2.31, -4.00), (2.28, -2.12), (2.24, -1.13), (2.15, -0.60), (2.08, -0.44), (1.99, -0.32), (1.85, -0.23), (1.68, -0.17), (1.10, -0.09), (-2.00, -0.03))
#let envR = ((2.36, 4.00), (2.43, 1.19), (2.51, 0.65), (2.65, 0.35), (2.76, 0.26), (2.92, 0.19), (3.41, 0.10), (4.32, 0.06), (6.00, 0.03))

// 黄色直径二次曲线：中心 (2.5, 2/3)，半轴 1.462 与 2.068（轴对齐椭圆）
#let ring(n: 96) = {
  let pts = ()
  for i in range(n) {
    let t = 2 * calc.pi * i / n
    pts.push(P(px(2.5 + 1.462 * calc.cos(t)), py(0.6667 + 2.068 * calc.sin(t))))
  }
  pts
}

#let poly(pts, col, thick: 1.2pt) = {
  let ps = ()
  for p in pts {
    ps.push(P(px(p.at(0)), py(p.at(1))))
  }
  draw.line(..ps, stroke: (paint: col, thickness: thick))
}

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1068, 447), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(px(-2), py(-4)), P(px(6), py(-4)), stroke: (paint: ink, thickness: 1.05pt))
  draw.line(P(px(-2), py(-4)), P(px(-2), py(4)), stroke: (paint: ink, thickness: 1.05pt))
  for t in (-2, 0, 2, 4, 6) {
    draw.line(P(px(t), py(-4)), P(px(t), py(-4) + 0.09 * s), stroke: (paint: ink, thickness: 0.9pt))
    draw.content(P(px(t), py(-4) + 0.42 * s), text(size: 8.6pt, fill: ink)[#t], anchor: "center")
  }
  for t in (-4, -2, 0, 2, 4) {
    draw.line(P(px(-2), py(t)), P(px(-2) - 0.09 * s, py(t)), stroke: (paint: ink, thickness: 0.9pt))
    draw.content(P(px(-2) - 0.38 * s, py(t)), text(size: 8.6pt, fill: ink)[#t], anchor: "east")
  }

  // 绿色直径：12(x-4) + 3y + 16 = 0  ⇔  y = (32 - 12x)/3
  draw.line(P(px(1.667), py(4)), P(px(3.667), py(-4)), stroke: (paint: green, thickness: 1.25pt))
  // 黄色直径二次曲线
  draw.line(..ring(), close: true, stroke: (paint: yellow, thickness: 1.25pt))
  // 蓝色三次曲线
  poly(cubic, blue)
  // 红色包络
  poly(envL, red)
  poly(envR, red)
})
