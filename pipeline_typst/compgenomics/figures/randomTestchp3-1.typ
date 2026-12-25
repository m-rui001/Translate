// 零假设下均值差分布直方图（H0: 均值无差异），标注 0.05 阈值与原始差异。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
// 直方图各柱高度（中心 x 从 -1.8 到 1.8，步长 0.3）
// 对应原图 13 根柱
#let bins = (
  (0.02, 0.0), (0.02, 0.0), (0.18, 40), (0.48, 165), (0.78, 295), (1.08, 320),
  (1.38, 140), (1.68, 35), (1.98, 0), (2.28, 0),
)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(480, 62), text(size: 11.3pt)[H#sub[0] :no difference in means], anchor: "center")
  // 轴框（只有左轴与下轴）
  let x0 = 170
  let x1 = 840
  let y0 = 628
  let y1 = 180
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.8pt + black)
  draw.line(P(x0, y0), P(x1, y0), stroke: 1.8pt + black)
  // y 刻度 0..300，步长 50
  for v in range(0, 7).map(k => k * 50) {
    let yy = y0 - v / 320 * (y0 - y1)
    draw.line(P(x0, yy), P(x0 + 16, yy), stroke: 1.8pt + black)
    draw.content(P(x0 - 24, yy), text(size: 8.5pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(50, (y0 + y1) / 2), text(size: 12.0pt, weight: "bold", rot(-90deg, reflow: true)[Frequency]), anchor: "center")
  draw.content(P(505, 888), text(size: 10.6pt)[零分布 | 样本无差异], anchor: "center")
  // 直方图柱子：x 轴范围 -2..2 映射到 205..905
  let bx(v) = 205 + (v + 2) / 4 * 700
  let by(v) = y0 - v / 320 * (y0 - y1)
  // 每个区间（以 0.3 为宽，以 0.2 为步长）对应一组柱
  let xs = (-1.9, -1.6, -1.3, -1.0, -0.7, -0.4, -0.1, 0.2, 0.5, 0.8, 1.1, 1.4, 1.7)
  let hs = (0.005, 0.005, 0.04, 0.18, 0.4, 0.65, 0.97, 1.0, 0.42, 0.13, 0.02, 0.005, 0.003)
  for (i, x) in xs.enumerate() {
    let h = hs.at(i)
    let xa = bx(x)
    let xb = bx(x + 0.3)
    if h > 0.01 {
      draw.rect(P(xa, by(h * 310)), P(xb, by(0)), fill: rgb("#4a6fe3"), stroke: rgb("#ffffff"))
    }
  }
  // 0.05 红色阈值线（x≈0.93）
  draw.line(P(744, by(0)), P(744, by(330)), stroke: 2.2pt + rgb("#ff0000"))
  draw.content(P(730, by(200)), text(size: 9.6pt, fill: rgb("#ff0000"))[0.05], anchor: "east")
  // 原始差异蓝色线（x≈1.75）
  draw.line(P(806, by(0)), P(806, by(330)), stroke: 2.2pt + rgb("#0000ff"))
  draw.content(P(796, by(200)), text(size: 9.6pt, fill: rgb("#0000ff"))[原始差异], anchor: "east")
  // x 轴刻度
  for v in (-2, -1, 0, 1, 2) {
    let xx = bx(v)
    draw.line(P(xx, y0), P(xx, y0 + 16), stroke: 1.8pt + black)
    draw.content(P(xx, y0 + 36), text(size: 8.9pt)[#v], anchor: "center")
  }
})
