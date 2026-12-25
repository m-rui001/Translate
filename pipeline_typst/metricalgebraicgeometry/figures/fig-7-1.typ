// 图 7.1：Trott 曲线 (2.7) 及其瓶颈（bottleneck）法线。
// Trott 四字曲线方程：144(x^4+y^4) - 225(x^2+y^2) + 350 x^2 y^2 + 81 = 0，
// 由四个分离的卵形线组成（上、下、左、右），每个卵形线关于坐标轴对称。
// 瓶颈：曲线上共享同一条法线的点对；黄色圆点为法线端点，灰色虚线为法线本身。
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：与原图 (705, 414) 同比例
#let W = 11.0
#let H = 11.0 * 414 / 705
#let u = W / 705
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

#let blue = rgb("#009ee3")
#let yellow = rgb("#fbb900")
#let grey = rgb("#c6c6c5")
#let ink = rgb("#1c1c1b")

// 原图像素坐标系：曲线中心 (224.5, 234)，1 个代数单位 = 170 像素
#let cx = 224.5
#let cy = 234.0
#let s = 170.0
#let px(x) = cx + s * x
#let py(y) = cy - s * y

// 瓶颈法线的端点对（像素坐标，按原图量取）
#let pts = (
  (224.8, 63.5), (160.8, 90.3), (288.5, 90.1), (150.4, 105.9), (299.4, 105.9),
  (159.5, 113.7), (289.9, 113.7), (224.5, 106.5), (147.5, 117.0), (301.5, 117.0),
  (97.0, 158.4), (353.2, 159.0), (104.9, 167.8), (345.3, 168.4), (81.5, 169.1),
  (368.8, 169.7), (109.0, 157.0), (340.0, 157.0), (54.6, 232.9), (395.5, 233.6),
  (97.6, 233.2), (352.5, 233.3), (81.4, 296.8), (368.8, 297.3), (104.8, 298.2),
  (345.3, 298.6), (97.0, 307.5), (353.2, 308.1), (109.0, 311.0), (340.0, 311.0),
  (158.9, 354.0), (289.4, 354.1), (149.6, 362.0), (298.6, 362.0), (147.5, 351.0),
  (301.5, 351.0), (160.4, 377.5), (288.0, 377.5), (224.4, 361.4), (224.1, 404.4),
)
// 被绘制的瓶颈法线（下标对；共享同一直线的端点对全部列出，与原图一致）
#let normals = (
  (0, 38), (0, 39), (7, 38), (7, 39),
  (18, 19), (18, 21), (19, 20), (20, 21),
  (1, 23), (2, 22), (14, 37), (15, 36),
  (1, 26), (2, 27), (10, 36), (11, 37),
  (3, 17), (4, 16), (3, 11), (4, 10),
  (12, 34), (13, 35),
)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(705, 414), fill: white, stroke: none)

  // Trott 曲线的上卵形线：解 144 y^4 + (350x^2-225)y^2 + (144x^4-225x^2+81) = 0
  // 判别式 D(x^2) = 39556 t^2 - 27900 t + 3969；支点 x 满足 D = 0
  let t1 = (27900 - calc.sqrt(27900 * 27900 - 4 * 39556 * 3969)) / (2 * 39556)
  let xm = calc.sqrt(t1)
  // 在代数坐标中构造上卵形线（x 从 -xm 到 xm 取外支，再反向取内支）
  let top = ()
  let n = 60
  for i in range(n + 1) {
    let x = -xm + 2 * xm * i / n
    let t = x * x
    let disc = calc.sqrt(calc.max(0, 39556 * t * t - 27900 * t + 3969))
    let y = calc.sqrt((225 - 350 * t + disc) / 288)
    top.push((x, y))
  }
  for i in range(n + 1) {
    let x = xm - 2 * xm * i / n
    let t = x * x
    let disc = calc.sqrt(calc.max(0, 39556 * t * t - 27900 * t + 3969))
    let y = calc.sqrt((225 - 350 * t - disc) / 288)
    top.push((x, y))
  }
  // 代数坐标 → 页面坐标
  let to-page = q => P(px(q.at(0)), py(q.at(1)))
  // 上、下卵形线（关于 x 轴反射）
  draw.line(..top.map(to-page), close: true, stroke: (paint: blue, thickness: 2.0pt))
  draw.line(..top.map(q => (q.at(0), -q.at(1))).map(to-page), close: true,
    stroke: (paint: blue, thickness: 2.0pt))
  // 左、右卵形线（上卵形线旋转 ±90°）
  draw.line(..top.map(q => (-q.at(1), q.at(0))).map(to-page), close: true,
    stroke: (paint: blue, thickness: 2.0pt))
  draw.line(..top.map(q => (q.at(1), -q.at(0))).map(to-page), close: true,
    stroke: (paint: blue, thickness: 2.0pt))

  // 灰色虚线瓶颈法线
  for (i, j) in normals {
    let a = pts.at(i)
    let b = pts.at(j)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
      stroke: (paint: grey, thickness: 1.2pt, dash: (4pt, 3pt)))
  }

  // 黄色瓶颈端点（半径约 7 像素）
  for p in pts {
    draw.circle(P(p.at(0), p.at(1)), radius: 7.2 * u * 1cm,
      fill: yellow, stroke: (paint: rgb("#3a3a3a"), thickness: 0.5pt))
  }

  // 图例：蓝色曲线样本 + 黄色圆点 + 文字
  draw.line(P(372, 64), P(392, 64), stroke: (paint: blue, thickness: 2.0pt))
  draw.circle(P(383.3, 86.1), radius: 7.2 * u * 1cm,
    fill: yellow, stroke: (paint: rgb("#3a3a3a"), thickness: 0.5pt))
  draw.content(P(405, 64), text(size: 10pt, fill: ink)[Trott 曲线], anchor: "west")
  draw.content(P(405, 88), text(size: 10pt, fill: ink)[瓶颈], anchor: "west")
})
