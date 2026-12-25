// ChIP 与 Input 的 CPM 散点图（ggplot2 风格；红色为富集峰 TRUE，灰色为非富集 FALSE）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
// 坐标映射：x 轴 Input CPM -20..370，y 轴 CTCF CPM -300..3800
#let x0 = 148
#let x1 = 930
#let y0 = 66
#let y1 = 840
#let px(v) = x0 + (v + 20) / 390 * (x1 - x0)
#let py(v) = y1 - (v + 300) / 4100 * (y1 - y0)
// 生成大量散点：主体集中在低值区，高值区按幂律稀疏
#let pts = range(900).map(i => {
  let a = rnd(i, 1)
  let b = rnd(i, 2)
  let x = 0.5 + 280 * calc.pow(a, 2.4) * (0.55 + 0.45 * b)
  let base = 0.85 * x + 40
  let scale = 20 + 90 * calc.pow(rnd(i, 3), 2.0) + 4.5 * x
  let y = base + (rnd(i, 4) - 0.35) * scale * (0.4 + 0.9 * rnd(i, 5))
  if y < 0 { y = 0.5 }
  (x, y)
})
// 原图中显著的高值点
#let outliers = (
  (61, 2300), (56, 2320), (68, 1500), (82, 1810), (96, 1880), (100, 1650),
  (112, 1870), (120, 1900), (128, 1820), (137, 3860), (148, 1830), (154, 2700),
  (167, 1850), (195, 820), (230, 1130), (287, 900), (88, 2100), (345, 80),
  (316, 70), (305, 30), (284, 160), (287, 300), (86, 1450), (57, 1310),
  (30, 1300), (140, 1380), (162, 1130), (171, 1150), (174, 1200),
)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 标题
  draw.content(P(480, 30), text(size: 10.6pt)[ChIP 与 Input 对比], anchor: "center")
  // 背景网格
  for v in (0, 1000, 2000, 3000) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 2pt + rgb("#e6e6e6"))
  }
  for v in (0, 100, 200, 300) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 2pt + rgb("#e6e6e6"))
  }
  // 坐标框
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), P(x0, y0), stroke: 1.8pt + rgb("#111111"))
  // 刻度
  for v in (0, 1000, 2000, 3000) {
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 1.8pt + rgb("#111111"))
    draw.content(P(x0 - 22, py(v)), text(size: 8.5pt)[#v], anchor: "east")
  }
  for v in (0, 100, 200, 300) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 1.8pt + rgb("#111111"))
    draw.content(P(px(v), y1 + 50), text(size: 8.5pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  // 散点
  for (x, y) in pts {
    draw.circle(P(px(x), py(y)), radius: 7.0 * u, fill: rgb("#b8b8b8"), stroke: none)
  }
  for (i, (x, y)) in outliers.enumerate() {
    draw.circle(P(px(x), py(y)), radius: 8.2 * u, fill: rgb("#f02020"), stroke: none)
    // 为形成密集的红色富集点云，在其周围附加若干红色点
    for k in range(6) {
      let dx = (rnd(i * 7 + k, 31) - 0.5) * 42
      let dy = (rnd(i * 7 + k, 33) - 0.5) * 380 * (1 - x / 400)
      let xx = calc.max(0, x + dx)
      let yy = calc.max(0, y + dy)
      draw.circle(P(px(xx), py(yy)), radius: 6.8 * u, fill: rgb("#f02020"), stroke: none)
    }
  }
  // 回归线（斜率约 1.2 CPM / CPM，截距约 10）
  draw.line(P(px(-20), py(10)), P(px(370), py(460)), stroke: 2.6pt + black)
  // 图例 enriched_regions
  draw.content(P(700, 340), text(size: 9.2pt)[enriched_regions], anchor: "west")
  draw.circle(P(736, 400), radius: 8 * u, fill: rgb("#b8b8b8"))
  draw.content(P(766, 390), text(size: 8.5pt)[FALSE], anchor: "west")
  draw.circle(P(736, 452), radius: 8 * u, fill: rgb("#f02020"))
  draw.content(P(766, 442), text(size: 8.5pt)[TRUE], anchor: "west")
  // 轴标题
  draw.content(P((x0 + x1) / 2, 922), text(size: 12.0pt, weight: "bold")[Input CPM], anchor: "center")
  draw.content(P(36, (y0 + y1) / 2), text(size: 12.0pt, weight: "bold", rot(-90deg, reflow: true)[CTCF CPM]), anchor: "center")
})
