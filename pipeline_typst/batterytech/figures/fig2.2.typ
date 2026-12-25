// =====================================================================
// 图 2.2 —— 2020 年与 2040 年电池材料需求最小/最大估算（CeTZ 手工重绘）
// 原图：figures/fig2.2.png（1380×823 px）
// 六个子图：Li、Mn、Co（上排）与 Ni、Cu、石墨（下排），单位 kt。
// 每个情景用圆点表示最小/最大值，虚线连接同情景的最小与最大值。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1380
#let H = 823
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.8pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 系列颜色
#let c-blue = rgb("#2b6cb0")
#let c-orange = rgb("#e07b39")
#let c-green = rgb("#3a923a")

// 各子图几何（原图像素）：绘图区左边界、底线
#let panels = (
  (title: "Li", left: 105, bottom: 361, top: 25, ymax: 700, ticks: (0, 200, 400, 600), x2020: 173, x2040: 376),
  (title: "Mn", left: 538, bottom: 361, top: 25, ymax: 700, ticks: (0, 200, 400, 600), x2020: 611, x2040: 814),
  (title: "Co", left: 971, bottom: 361, top: 25, ymax: 700, ticks: (0, 200, 400, 600), x2020: 1048, x2040: 1251),
  (title: "Ni", left: 105, bottom: 785, top: 440, ymax: 6500, ticks: (0, 1000, 2000, 3000, 4000, 5000, 6000), x2020: 186, x2040: 387),
  (title: "Cu", left: 538, bottom: 785, top: 440, ymax: 6500, ticks: (0, 1000, 2000, 3000, 4000, 5000), x2020: 619, x2040: 820),
  (title: "石墨", left: 971, bottom: 785, top: 440, ymax: 6500, ticks: (0, 1000, 2000, 3000, 4000, 5000, 6000), x2020: 1052, x2040: 1253),
)
#let panel-w = 390

// 数据：(min, max)，单位 kt；顺序 blue(Dunn)、orange(DERA)、green(Xu)
#let data = (
  // Li
  (
    ((27, 47), (63, 374)),
    ((41, 41), (106, 549)),
    ((68, 95), (158, 639)),
  ),
  // Mn
  (
    ((29, 50), (34, 509)),
    ((43, 43), (133, 702)),
    ((50, 72), (108, 441)),
  ),
  // Co
  (
    ((32, 54), (34, 545)),
    ((45, 45), (92, 425)),
    ((68, 95), (153, 675)),
  ),
  // Ni
  (
    ((370, 370), (292, 2199)),
    ((311, 311), (662, 2783)),
    ((350, 525), (915, 3600)),
  ),
  // Cu
  (
    ((370, 370), (448, 2977)),
    ((292, 292), (292, 525)),
    ((450, 800), (1440, 5313)),
  ),
  // graphite
  (
    ((253, 409), (311, 3367)),
    ((311, 311), (467, 1226)),
    ((603, 876), (1187, 6072)),
  ),
)
#let series-colors = (c-blue, c-orange, c-green)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for (i, p) in panels.enumerate() {
    let (left, bottom, top, ymax) = (p.left, p.bottom, p.top, p.ymax)
    let Y(v) = bottom - v / ymax * (top - bottom) * -1
    // Y(v)：数值越大，像素 y 越小
    let Yc(v) = bottom - v / ymax * (bottom - top)

    // 仅绘制左轴与下轴（风格与原图一致）
    draw.line(P(left, top), P(left, bottom), stroke: 0.9pt)
    draw.line(P(left, bottom), P(left + panel-w, bottom), stroke: 0.9pt)

    // 标题
    draw.content(P(left + panel-w / 2, 14), text(size: 6.8pt, p.title), anchor: "center")

    // y 轴刻度与标签
    for v in p.ticks {
      let yy = Yc(v)
      draw.line(P(left - 6, yy), P(left, yy), stroke: 0.8pt)
      draw.content(P(left - 9, yy), text(size: 5.8pt, str(v)), anchor: "east")
    }
    // x 轴刻度与标签（仅 2020 与 2040）
    for (xx, lab) in ((p.x2020, "2020"), (p.x2040, "2040")) {
      draw.line(P(xx, bottom), P(xx, bottom + 6), stroke: 0.8pt)
      draw.content(P(xx, bottom + 20), text(size: 5.8pt, lab), anchor: "center")
    }

    // 三个系列的数据点：2020 在左组，2040 在右组
    let d = data.at(i)
    for s in range(3) {
      let col = series-colors.at(s)
      let ((a0, a1), (b0, b1)) = d.at(s)
      for (xb, v0, v1) in ((p.x2020 + 20.5 * s, a0, a1), (p.x2040 + 20.5 * s, b0, b1)) {
        let y0 = Yc(v0)
        let y1 = Yc(v1)
        // 最小/最大值之间用灰色点线连接
        if v1 - v0 > 5 {
          draw.line(P(xb, y0), P(xb, y1), stroke: (paint: gray, thickness: 0.9pt, dash: "dotted"))
        }
        draw.circle(P(xb, y0), radius: 4.2 * u * 1cm, fill: col, stroke: none)
        draw.circle(P(xb, y1), radius: 4.2 * u * 1cm, fill: col, stroke: none)
      }
    }
  }

  // 共享 y 轴标题（上下两排各一处）
  draw.content(P(32, 190), text(size: 6.8pt, rotate(-90deg, reflow: true)[材料需求估计（kt）]), anchor: "center")
  draw.content(P(32, 615), text(size: 6.8pt, rotate(-90deg, reflow: true)[材料需求估计（kt）]), anchor: "center")

  // 图例（位于 Li 子图左上角）
  draw.rect(P(117, 46), P(414, 146), fill: white, stroke: 0.6pt + rgb("#888888"), radius: 4 * u * 1cm)
  let legend-items = (("Dunn et al. 2021", c-blue), ("DERA 2021", c-orange), ("Xu et al. 2020", c-green))
  for (k, (lab, col)) in legend-items.enumerate() {
    let yy = 65 + 32 * k
    draw.circle(P(133, yy), radius: 4.2 * u * 1cm, fill: col, stroke: none)
    draw.content(P(151, yy), text(size: 6.1pt, lab), anchor: "west")
  }
})
