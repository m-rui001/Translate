// 图 6.41　不同测试层级之间故障发现/传递数量的上三角热力图
// 原图：figures/6.41.png（746×641）
// 说明：5×5 矩阵仅上三角有数值（品红表示低值、青色表示高值），
// 行列标签分别为测试层级名称（列标签旋转约 45°）。
#import "kit_es.typ": *

#let W = 746
#let H = 641
#escanvas(W, H, 10cm, (P, u) => {
  let x0 = 278
  let y0 = 33
  let cs = 86.0
  // 颜色映射：数值越小越偏品红，越大越偏青
  let cellcol(v) = {
    if v <= 5 { rgb("#ef7fee") }
    else if v <= 12 { rgb("#f2a8e8") }
    else if v <= 25 { rgb("#e8f5f5") }
    else if v <= 36 { rgb("#78eeee") }
    else { rgb("#50ecec") }
  }
  // 上三角数值（行, 列）
  let vals = (
    (0, 0, 2), (0, 1, 4), (0, 2, 22), (0, 3, 25), (0, 4, 25),
    (1, 1, 3), (1, 2, 2), (1, 3, 1), (1, 4, 5),
    (2, 2, 34), (2, 3, 12), (2, 4, 20),
    (3, 3, 23), (3, 4, 9),
    (4, 4, 41),
  )
  for it in vals {
    let (r, c, v) = it
    draw.rect(P(x0 + c * cs, y0 + r * cs), P(x0 + (c + 1) * cs, y0 + (r + 1) * cs), fill: cellcol(v), stroke: none)
    T(P, x0 + (c + 0.5) * cs, y0 + (r + 0.5) * cs, str(v), size: 10.5)
  }
  // 网格边框与刻度
  draw.rect(P(x0, y0), P(x0 + 5 * cs, y0 + 5 * cs), fill: none, stroke: (paint: black, thickness: 2pt))
  for i in range(1, 5) {
    draw.line(P(x0 + i * cs, y0), P(x0 + i * cs, y0 - 14), stroke: (paint: black, thickness: 1.6pt))
    draw.line(P(x0 + i * cs, y0), P(x0 + i * cs, y0 + 5 * cs), stroke: (paint: black, thickness: 1.2pt))
    draw.line(P(x0, y0 + i * cs), P(x0 + 5 * cs, y0 + i * cs), stroke: (paint: black, thickness: 1.2pt))
    draw.line(P(x0 + 5 * cs, y0 + i * cs), P(x0 + 5 * cs + 14, y0 + i * cs), stroke: (paint: black, thickness: 1.6pt))
  }
  draw.line(P(x0, y0), P(x0 - 14, y0), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(x0 + 5 * cs, y0), P(x0 + 5 * cs + 14, y0), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(x0, y0 + 5 * cs), P(x0 - 14, y0 + 5 * cs), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(x0 + 5 * cs, y0 + 5 * cs), P(x0 + 5 * cs + 14, y0 + 5 * cs), stroke: (paint: black, thickness: 1.6pt))

  // 行标签
  let rowlab = ("桌面检查", "模拟器测试", "函数测试", "集成测试", "系统测试")
  for r in range(5) {
    T(P, 243, y0 + (r + 0.5) * cs, rowlab.at(r), size: 11, anchor: "east")
  }
  // 列标签（首个水平，其余旋转 -45°）
  T(P, x0 + 0.5 * cs, 535, "桌面检查", size: 10.5)
  let collab = ("or.test", "unction.test", "Integration.test", "System.test")
  for i in range(4) {
    let cx = x0 + (i + 0.5) * cs
    let t = text(size: 11pt, rotate(-45deg, reflow: true, collab.at(i)))
    draw.content(P(cx - 10, 552), anchor: "center", t)
  }
})
