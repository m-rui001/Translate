// 图 14.9：受扰动数据集中 Fourier 与 B 样条表示在不同基函数数量下的 BIC
#import "../fig_common.typ": *
#let W = 1381
#let H = 1025
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let fourier = ((5, -19.7), (6, -16.8), (7, -15.8), (8, -16.5), (9, -12.4), (10, -11.5), (11, -9.0), (12, -8.5), (13, -5.6), (14, -3.2), (15, -1.2), (16, 0.4), (17, 1.8), (18, 5.2), (19, 5.8), (20, 11.2), (21, 11.8), (22, 16.0), (23, 16.2), (24, 22.2), (25, 27.2), (26, 27.8), (27, 31.6), (28, 32.0))
  let bspline = ((5, -53.0), (6, -53.0), (7, -52.0), (8, -48.0), (9, -45.5), (10, -44.6), (11, -42.0), (12, -41.4), (13, -38.4), (14, -35.2), (15, -31.8), (16, -30.9), (17, -33.0), (18, -26.0), (19, -34.2), (20, -35.8), (21, -44.0), (22, -43.5), (23, -43.0), (24, -42.7), (25, -33.8), (26, -46.0))
  let panel(bx0, bx1, title, data, ymin, ymax, yticks, xlo, xhi) = {
    let by0 = 55.0
    let by1 = 870.0
    let xm(v) = bx0 + (v - xlo) / (xhi - xlo) * (bx1 - bx0)
    let ym(v) = by1 - (v - ymin) / (ymax - ymin) * (by1 - by0)
    draw.line(P(bx0, by0), P(bx1, by0), P(bx1, by1), P(bx0, by1), close: true, stroke: (paint: black, thickness: 1pt))
    draw.content(P((bx0 + bx1) / 2, 24), text(font: sans-font, size: 13pt, weight: "bold", title), anchor: "center", padding: 0pt)
    for t in (5, 10, 15, 20, 25) {
      draw.line(P(xm(t), by1), P(xm(t), by1 + 10), stroke: (paint: black, thickness: 0.8pt))
      draw.content(P(xm(t), by1 + 34), text(font: sans-font, size: 11pt, str(t)), anchor: "center", padding: 0pt)
    }
    for v in yticks {
      draw.line(P(bx0, ym(v)), P(bx0 - 10, ym(v)), stroke: (paint: black, thickness: 0.8pt))
      draw.content(P(bx0 - 36, ym(v)), text(font: sans-font, size: 11pt, str(v)), anchor: "center", padding: 0pt)
    }
    // 空心圆数据点（仅点线，无连线）
    for (xx, yy) in data {
      draw.circle(P(xm(xx), ym(yy)), radius: 6.0 * u, fill: white, stroke: (paint: black, thickness: 1.3pt))
    }
    draw.content(P((bx0 + bx1) / 2, by1 + 82), text(font: sans-font, size: 12pt, "基函数数量（L2）"), anchor: "center", padding: 0pt)
  }
  panel(85, 660, "傅里叶基", fourier, -22, 34, (-20, -10, 0, 10, 20, 30), 4, 29)
  panel(760, 1330, "B 样条基", bspline, -56, -22, (-50, -45, -40, -35, -30, -25), 4, 28)
  draw.content(P(30, 460), text(font: sans-font, size: 13pt, rotate(-90deg, reflow: true, "BIC")), anchor: "center", padding: 0pt)
})
