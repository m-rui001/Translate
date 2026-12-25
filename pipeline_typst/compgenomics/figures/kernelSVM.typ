// 支持向量机核技巧示意：左为原始特征空间（不可线性分离），右为二次核空间（线性可分）。原图 800×469。
#set page(width: 13cm, height: 7.621cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 13.0 / 800
#let P(x, y) = (x * u, -y * u)

// 红色三角形
#let tri(x, y, s: 5) = draw.line(P(x - s, y + s), P(x + s, y + s), P(x, y - s), close: true, fill: rgb("#f01010"), stroke: 0.5pt + rgb("#c00000"))
// 绿色圆点
#let dot(x, y, r: 4.5) = draw.circle(P(x, y), radius: r * u, fill: rgb("#10e010"), stroke: 0.6pt + rgb("#00a000"))
// 空心圆（支持向量）
#let oc(x, y, r: 6) = draw.circle(P(x, y), radius: r * u, fill: white, stroke: 1.2pt + black)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(800, 469), fill: white, stroke: none)
  // ===== 左：Feature Space =====
  draw.content(P(190, 34), text(size: 13pt, weight: "bold")[特征空间], anchor: "center")
  tri(80, 56, s: 5)
  draw.content(P(86, 56), text(size: 9pt)[&], anchor: "west")
  dot(100, 56, r: 5)
  draw.content(P(112, 56), text(size: 9pt)[：线性不可分], anchor: "west")
  let lx0 = 56
  let lx1 = 338
  let ly0 = 78
  let ly1 = 362
  draw.rect(P(lx0, ly0), P(lx1, ly1), stroke: 1.0pt + black)
  // 坐标：x,y ∈ [-3.2, 3.2]
  let px(v) = lx0 + (lx1 - lx0) * (v + 3.2) / 6.4
  let py(v) = ly1 - (ly1 - ly0) * (v + 3.2) / 6.4
  for v in (-3, -2, -1, 0, 1, 2, 3) {
    draw.line(P(px(v), ly1), P(px(v), ly1 + 4), stroke: 0.8pt + black)
    draw.content(P(px(v), ly1 + 14), text(size: 8pt)[#v], anchor: "center")
    draw.line(P(lx0 - 4, py(v)), P(lx0, py(v)), stroke: 0.8pt + black)
    draw.content(P(lx0 - 12, py(v)), text(size: 8pt)[#v], anchor: "east")
  }
  draw.content(P(196, 396), text(size: 10pt)[x], anchor: "center")
  draw.content(P(24, 220), text(size: 10pt, rot(-90deg, reflow: true)[y]), anchor: "center")
  // 绿色中心簇
  for (x, y) in ((-0.6, 0.2), (-0.3, 0.45), (-0.2, 0.0), (0.0, 0.55), (0.1, -0.15), (0.25, 0.35), (0.35, 0.0), (0.5, 0.45), (0.6, -0.2), (0.0, 0.05), (-0.45, -0.25), (0.25, 0.75)) {
    dot(px(x), py(y), r: 5.5)
  }
  // 红色外环三角形
  let red_pts = ((-1.5, 1.0), (-2.3, 0.2), (-2.4, -0.7), (-2.0, -1.4), (-1.2, -2.0), (-0.3, -2.4), (0.6, -2.2), (1.6, -1.5),
    (2.4, -0.9), (2.6, 0.2), (2.3, 1.0), (1.7, 1.6), (0.7, 2.2), (-0.2, 2.4), (-1.0, 2.0), (-1.9, 1.8),
    (0.1, 2.9), (-2.9, 0.6), (1.0, -0.8), (-1.5, -1.2), (1.4, 0.3), (-1.0, 0.55), (-0.6, -1.5), (2.0, -0.4), (0.9, -1.6))
  for (x, y) in red_pts { tri(px(x), py(y), s: 6) }
  // 支持向量圈注
  oc(px(0.1), py(2.9), r: 7)
  oc(px(-0.6), py(-1.5), r: 7)
  // 中间蓝色箭头
  let arrow = ((352, 240), (458, 240), (458, 220), (478, 248), (458, 276), (458, 256), (352, 256))
  draw.line(..arrow.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#00b4f0"), stroke: 0.8pt + rgb("#0088c0"))
  draw.content(P(418, 248), text(size: 10pt)[核函数], anchor: "center")
  // ===== 右：Quadratic Kernel Space =====
  draw.content(P(620, 34), text(size: 13pt, weight: "bold")[二次核空间], anchor: "center")
  tri(530, 56, s: 5)
  draw.content(P(540, 56), text(size: 9pt)[&], anchor: "west")
  dot(552, 56, r: 5)
  draw.content(P(564, 56), text(size: 9pt)[：线性可分], anchor: "west")
  let rx0 = 506
  let rx1 = 776
  let ry0 = 78
  let ry1 = 362
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: 1.0pt + black)
  // 坐标：x^2, y^2 ∈ [-1.5, 9.5]
  let qx(v) = rx0 + (rx1 - rx0) * (v + 1.5) / 11
  let qy(v) = ry1 - (ry1 - ry0) * (v + 1.5) / 11
  for v in (0, 2, 4, 6, 8) {
    draw.line(P(qx(v), ry1), P(qx(v), ry1 + 4), stroke: 0.8pt + black)
    draw.content(P(qx(v), ry1 + 14), text(size: 8pt)[#v], anchor: "center")
    draw.line(P(rx0 - 4, qy(v)), P(rx0, qy(v)), stroke: 0.8pt + black)
    draw.content(P(rx0 - 12, qy(v)), text(size: 8pt)[#v], anchor: "east")
  }
  draw.content(P(640, 396), text(size: 10pt)[x^2], anchor: "center")
  draw.content(P(494, 220), text(size: 10pt, rot(-90deg, reflow: true)[y^2]), anchor: "center")
  // 绿色点（低 x^2,y^2）
  for (x, y) in ((0.3, 0.15), (0.4, 0.35), (0.7, 0.2), (0.8, 0.45), (0.6, 0.55), (1.0, 0.25), (0.35, 0.42), (0.55, 0.3), (0.65, 0.65)) {
    dot(qx(x), qy(y), r: 5.5)
  }
  // 红色三角形（大 x^2 或 y^2）
  for (x, y) in ((0.05, 8.2), (0.5, 7.0), (0.9, 7.4), (2.8, 5.0), (3.5, 4.7), (7.6, 5.6), (9.0, 1.9), (8.2, 2.0), (6.4, 1.2),
    (7.1, 1.1), (7.8, 1.0), (8.6, 1.1), (7.0, 0.6), (7.5, 0.6), (8.5, 0.75), (0.25, 6.1), (0.12, 7.7)) {
    tri(qx(x), qy(y), s: 5.5)
  }
  // 支持向量圈注
  oc(qx(0.05), qy(8.2), r: 7)
  oc(qx(0.65), qy(0.65), r: 7)
  // 最大间隔线（黑色实线）与两条虚线
  draw.line(P(qx(0.2), qy(2.1)), P(qx(4.8), qy(-2.2)), stroke: 1.8pt + black)
  draw.line(P(qx(-0.3), qy(4.95)), P(qx(4.4), qy(0.6)), stroke: 1.0pt + black, dash: "dashed")
  draw.line(P(qx(0.75), qy(0.25)), P(qx(5.4), qy(-4.0)), stroke: 1.0pt + black, dash: "dashed")
  // 蓝色双箭头 Maximal Margin（带角度）
  draw.line(P(qx(0.35), qy(3.0)), P(qx(1.7), qy(1.7)), stroke: 1.6pt + rgb("#1a2ae0"), mark: (end: "stealth", start: "stealth"))
  draw.content(P(qx(0.4), qy(2.2)), text(size: 8pt, fill: rgb("#1a2ae0"), rot(-45deg, reflow: true)[最大间隔]), anchor: "center")
  // 图例框
  draw.rect(P(612, 148), P(788, 208), fill: white, stroke: 0.8pt + black)
  draw.line(P(626, 166), P(636, 178), P(646, 166), close: true, stroke: 1.0pt + black)
  draw.content(P(656, 172), text(size: 7.5pt)[支持向量], anchor: "west")
  draw.circle(P(636, 194), radius: 5.5 * u, stroke: 1.0pt + black)
  draw.content(P(656, 194), text(size: 7.5pt)[支持向量], anchor: "west")
})
