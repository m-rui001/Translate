// SVD 示例：左为原始基因表达矩阵 assays[,1] vs assays[,2] 的样本散点；右为 SVD 后 pr$x[,1] vs pr$x[,2] 的样本散点。原图 1632×960。
#set page(width: 14cm, height: 8.235cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 14.0 / 1632
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
// 5 组各 10 个样本：定义每组在原始空间(左)与 SVD 空间(右)的中心和散布
#let specs = (
  // 颜色, 左中心, 左散布, 右中心, 右散布
  (rgb("#e02020"), (13, -13), (4.0, 2.5), (24, 2), (4.0, 1.2)),
  (rgb("#1f6fd4"), (28.6, 10), (0.5, 1.5), (-21, -15), (3.5, 2.5)),
  (rgb("#20c0e0"), (28.4, 7), (0.4, 0.7), (-19, -15), (1.8, 1.3)),
  (rgb("#20b020"), (11, -21), (3.0, 3.0), (20, -3), (4.0, 1.0)),
  (rgb("#111111"), (13, -15), (4.5, 3.5), (-11, -27), (3.5, 5.0)),
)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1632, 960), fill: white, stroke: none)
  // ===== 左面板 =====
  let lx0 = 206
  let lx1 = 740
  let ly0 = 130
  let ly1 = 756
  let lpx(v) = lx0 + (v - 4) / 28 * (lx1 - lx0)
  let lpy(v) = ly1 - (v + 28) / 42 * (ly1 - ly0)
  draw.rect(P(lx0, ly0), P(lx1, ly1), fill: white, stroke: 2pt + black)
  for v in (10, 15, 20, 25, 30) {
    draw.line(P(lpx(v), ly1), P(lpx(v), ly1 + 18), stroke: 2pt + black)
    draw.content(P(lpx(v), ly1 + 54), text(size: 7.8pt)[#v], anchor: "center")
  }
  for v in (-20, -10, 0, 10) {
    draw.line(P(lx0, lpy(v)), P(lx0 - 18, lpy(v)), stroke: 2pt + black)
    draw.content(P(lx0 - 44, lpy(v)), text(size: 7.8pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  for (g, (col, lc, ls, rc, rs)) in specs.enumerate() {
    for i in range(10) {
      let x = lc.at(0) + (rnd(g * 20 + i, 1) - 0.5) * 2 * ls.at(0)
      let y = lc.at(1) + (rnd(g * 20 + i, 2) - 0.5) * 2 * ls.at(1)
      draw.circle(P(lpx(x), lpy(y)), radius: 8.2 * u, fill: col, stroke: none)
    }
  }
  draw.content(P((lx0 + lx1) / 2, 878), text(size: 8.8pt)[assays\[,1\]], anchor: "center")
  draw.content(P(44, (ly0 + ly1) / 2), text(size: 8.8pt, rot(-90deg, reflow: true)[assays\[,2\]]), anchor: "center")

  // ===== 右面板 =====
  let rx0 = 1008
  let rx1 = 1540
  let ry0 = 142
  let ry1 = 756
  let rpx(v) = rx0 + (v + 32) / 60 * (rx1 - rx0)
  let rpy(v) = ry1 - (v + 28) / 52 * (ry1 - ry0)
  draw.rect(P(rx0, ry0), P(rx1, ry1), fill: white, stroke: 2pt + black)
  for v in (-30, -20, -10, 0, 10, 20) {
    draw.line(P(rpx(v), ry1), P(rpx(v), ry1 + 18), stroke: 2pt + black)
    draw.content(P(rpx(v), ry1 + 54), text(size: 7.8pt)[#v], anchor: "center")
  }
  for v in (-20, -10, 0, 10, 20) {
    draw.line(P(rx0, rpy(v)), P(rx0 - 18, rpy(v)), stroke: 2pt + black)
    draw.content(P(rx0 - 48, rpy(v)), text(size: 7.8pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  for (g, (col, lc, ls, rc, rs)) in specs.enumerate() {
    for i in range(10) {
      let x = rc.at(0) + (rnd(g * 20 + i, 1) - 0.5) * 2 * rs.at(0)
      let y = rc.at(1) + (rnd(g * 20 + i, 2) - 0.5) * 2 * rs.at(1)
      draw.circle(P(rpx(x), rpy(y)), radius: 8.0 * u, stroke: 2.2pt + col, fill: white)
    }
  }
  draw.content(P((rx0 + rx1) / 2, 878), text(size: 8.8pt)[pr\$x\[,1\]], anchor: "center")
  draw.content(P(814, (ry0 + ry1) / 2), text(size: 8.8pt, rot(-90deg, reflow: true)[pr\$x\[,2\]]), anchor: "center")
})
