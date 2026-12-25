// =====================================================================
// 图 7.5 —— s2geometry（球面）与 GEOS（平面）上的经纬网与多边形（CeTZ 手工重绘）
// 原图：pipeline_typst/spatialdatascience/figures/fig_7_5.png（1342×956 px）
//
// 左图 s2geometry：经线向两极收敛、纬线弯曲，多边形边为大圆（曲线）；
// 右图 GEOS：直角经纬网（经线竖直、纬线水平），多边形为矩形（直线）。
// 两图均有红色点（位于 50°N、50°E）。坐标按原图像素重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1342×956，宽 18 cm
#let u = 18 / 1342
#set page(width: 18cm, height: 956 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let cgrid = rgb("#b0b0b0")

// 二次 Bézier 曲线采样（端点 a、b，中点 m 约束反求控制点）
#let curve(a, b, m, n: 24) = {
  let c = (2 * m.at(0) - (a.at(0) + b.at(0)) / 2, 2 * m.at(1) - (a.at(1) + b.at(1)) / 2)
  let pts = ()
  for k in range(0, n + 1) {
    let s = k / n
    pts.push(P(
      (1 - s) * (1 - s) * a.at(0) + 2 * s * (1 - s) * c.at(0) + s * s * b.at(0),
      (1 - s) * (1 - s) * a.at(1) + 2 * s * (1 - s) * c.at(1) + s * s * b.at(1),
    ))
  }
  pts
}

// 竖排文字辅助（避免与 CeTZ draw.rotate 冲突）
#let vtext(s, size: 11pt) = rotate(-90deg, reflow: true, text(size: size, s))

#context canvas({
  import draw: *
  rect(P(0, 0), P(1342, 956), fill: white, stroke: none)

  // =================== 左图：s2geometry ===================
  let x0 = 79
  let x1 = 650
  let y0 = 45
  let y1 = 877
  // 弯曲纬线：5 条（55°N…35°N），在中央下垂约 27 px
  let lats = (104, 281, 458, 635, 806)
  let sags = (27, 27, 27, 27, 14)
  for i in range(0, 5) {
    let pts = ()
    for k in range(0, 49) {
      let x = x0 + k * (x1 - x0) / 48
      let yy = lats.at(i) + sags.at(i) * (1 - ((x - 364) / 285) * ((x - 364) / 285))
      pts.push(P(x, yy))
    }
    draw.line(..pts, stroke: 0.8pt + cgrid)
  }
  // 弯曲经线：5 条（40°E…60°E），由顶部/中部/底部三点确定
  let inner = ((92, 122, 148), (192, 232, 290)) // 半偏移：(顶, 中, 底)
  for sgn in (-1, 1) {
    for grp in inner {
      let a = (364 + sgn * grp.at(0), y0)
      let m = (364 + sgn * grp.at(1), 461)
      let b = (364 + sgn * grp.at(2), y1)
      draw.line(..curve(a, b, m), stroke: 0.8pt + cgrid)
    }
  }
  // 中心经线（50°E，竖直）
  draw.line(P(364, y0), P(364, y1), stroke: 0.8pt + cgrid)
  // 外框
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 1.5pt + black)
  // 大圆多边形（4 条弯曲边）
  let tl = (144, 288)
  let tr = (581, 288)
  let br = (623, 629)
  let bl = (103, 629)
  let poly = ()
  poly += curve(tl, tr, (363, 297))
  poly += curve(tr, br, (605, 458))
  poly += curve(br, bl, (363, 620))
  poly += curve(bl, tl, (120, 458))
  draw.line(..poly, close: true, stroke: 1.6pt + black)
  // 红点（50°N, 50°E）
  draw.circle(P(364, 297), radius: 6.5 * u, fill: rgb("#e01010"), stroke: none)
  // 轴标签
  let yl = ("55°N", "50°N", "45°N", "40°N", "35°N")
  let yc = (97, 278, 456, 634, 820)
  for i in range(0, 5) {
    draw.content(P(36, yc.at(i)), vtext(yl.at(i)))
    draw.line(P(65, yc.at(i)), P(x0, yc.at(i)), stroke: 1.1pt + black)
  }
  let xl = ("45°E", "50°E", "55°E")
  let xc = (214, 373, 531)
  for i in range(0, 3) {
    draw.content(P(xc.at(i), 915), text(size: 11pt, xl.at(i)))
    draw.line(P(xc.at(i), y1), P(xc.at(i), y1 + 13), stroke: 1.1pt + black)
  }
  draw.content(P(364, 20), text(size: 15pt, weight: "bold", "s2geometry"))

  // =================== 右图：GEOS ===================
  let rx0 = 751
  let rx1 = 1322
  let gx = (772, 904, 1036, 1168, 1301)
  let gy = (86, 274, 461, 648, 836)
  for x in gx {
    draw.line(P(x, y0), P(x, y1), stroke: 0.8pt + cgrid)
  }
  for y in gy {
    draw.line(P(rx0, y), P(rx1, y), stroke: 0.8pt + cgrid)
  }
  draw.rect(P(rx0, y0), P(rx1, y1), fill: none, stroke: 1.5pt + black)
  // 矩形多边形（40°E–60°E，40°N–50°N）
  draw.rect(P(772, 274), P(1301, 648), fill: none, stroke: 1.6pt + black)
  // 红点
  draw.circle(P(1036, 277), radius: 6.5 * u, fill: rgb("#e01010"), stroke: none)
  // 轴标签
  for i in range(0, 5) {
    draw.content(P(707, gy.at(i)), vtext(yl.at(i)))
    draw.line(P(735, gy.at(i)), P(rx0, gy.at(i)), stroke: 1.1pt + black)
  }
  let xr = ("40°E", "45°E", "50°E", "55°E", "60°E")
  for i in range(0, 5) {
    draw.content(P(gx.at(i), 915), text(size: 11pt, xr.at(i)))
    draw.line(P(gx.at(i), y1), P(gx.at(i), y1 + 13), stroke: 1.1pt + black)
  }
  draw.content(P(1036, 20), text(size: 15pt, weight: "bold", "GEOS"))
})
