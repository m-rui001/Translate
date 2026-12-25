// 图 12.9　确定植被（“绿色”）区域阈值的 NDVI 直方图
// 直方图双峰分布，右侧高 NDVI 尾部用红色椭圆圈出并标注 “Vegetated areas”。
#set page(width: 15cm, height: 15cm * 614 / 950, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 950
#let H = 614
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 105
  let x1 = 885
  let y0 = 60
  let y1 = 490
  let Y(v) = y1 - v / 20000000 * (y1 - y0)
  let X(v) = x0 + (v + 0.692307711) / (1 + 0.692307711) * (x1 - x0)

  // 坐标轴与刻度
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.9pt + luma(10))
  draw.line(P(x0, y1), P(x1, y1), stroke: 0.9pt + luma(10))
  for k in range(0, 5) {
    let v = k * 5000000
    let yy = Y(v)
    draw.line(P(x0, yy), P(x0 - 6, yy), stroke: 0.8pt + luma(10))
    draw.content(P(x0 - 10, yy), anchor: "east", text(size: 8.0pt, fill: luma(15))[#v])
  }
  let xticks = ((-0.692307711, "-0,692307711"), (-0.269230783, "-0,269230783"), (0.153846145, "0,153846145"), (0.576923072, "0,576923072"), (1.0, "1"))
  for (v, lab) in xticks {
    let xx = X(v)
    draw.line(P(xx, y1), P(xx, y1 + 6), stroke: 0.8pt + luma(10))
    draw.content(P(xx, y1 + 20), text(size: 7.6pt, fill: luma(15), lab))
  }

  // 灰色直方图柱（双峰：负值峰与约 0.55 的植被峰）
  let nb = 96
  for i in range(nb) {
    let v = -0.55 + i * (1.35 / nb)
    let h = 0.0
    // 负值主峰
    h += 15500000 * calc.exp(-calc.pow((v + 0.02) / 0.12, 2))
    // 0.50–0.65 植被峰
    h += 6200000 * calc.exp(-calc.pow((v - 0.56) / 0.08, 2))
    // 少量小峰（约 -0.35 与 0.05）
    h += 1800000 * calc.exp(-calc.pow((v + 0.33) / 0.04, 2))
    // 简单离散抖动，形成参差不齐的柱顶
    let jitter = 1.0 + 0.18 * calc.sin(i * 2.3) + 0.1 * calc.cos(i * 5.1)
    h = h * jitter
    if h > 150000 {
      draw.rect(P(X(v), Y(h)), P(X(v + 1.35 / nb), y1), fill: luma(175), stroke: none)
    }
  }
  // 红色椭圆圈出右侧植被区
  draw.circle(P(X(0.60), y1 - 95), radius: 1 * u, fill: none, stroke: none)
  draw.line(P(X(0.66), y1 - 215), P(X(0.66), y1 - 20), stroke: 0.01pt, fill: none)
  // 用圆角矩形近似椭圆（CeTZ 无 ellipse；采用近似圆弧轮廓）
  let ecx = X(0.60)
  let ecy = y1 - 105
  let rx = 118
  let ry = 120
  let ep = ()
  for i in range(49) {
    let ang = i / 48 * 360deg
    ep.push(P(ecx + rx * calc.cos(ang), ecy + ry * calc.sin(ang)))
  }
  draw.line(..ep, close: true, fill: none, stroke: 3.0pt + rgb("#c0392b"))
  draw.content(P(X(0.30), 130), anchor: "west", text(size: 10pt, weight: "bold", fill: rgb("#c0392b"))[Vegetated areas])
})
