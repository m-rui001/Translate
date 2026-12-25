// =====================================================================
// 图 12.8  不同扫描仪/人工数字化条件下三种方法的平均准确率
// 原图：fig_12_8.png（1032×489 px）。分组柱状图：Few-Shot（蓝）、
// Classical CNN（绿）、Ref. w/o Augmentation（灰）；含误差棒。
// 数值按原图量取（准确到 0.005 级近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1032
#let H = 489
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#6aaed6")
#let green = rgb("#548235")
#let grey = rgb("#a5a5a5")

// 绘图区：y 0.20..1.00 → py 420..42；x 130..980
#let Y(v) = 420 - (v - 0.20) / 0.80 * 378

#canvas({
  draw.rect(P(0, 0), P(1032, 489), fill: white, stroke: none)
  // 横向网格与 y 刻度
  for k in range(9) {
    let v = 0.2 + k * 0.1
    draw.line(P(130, Y(v)), P(990, Y(v)), stroke: 0.6pt + luma(200))
    draw.content(P(122, Y(v)), text(size: 8pt)[#if k == 8 { "1.00" } else { str(calc.round(v, digits: 1)) }], anchor: "east")
  }
  // 柱组
  let cats = ([原始扫描仪], [扫描仪 1], [扫描仪 2], [扫描仪 3], [扫描仪 4], [人工], [数字化])
  let vals = (
    ((0.92, 0.003), (0.935, 0.002), (0.95, 0.0)),
    ((0.92, 0.003), (0.915, 0.006), (0.39, 0.006)),
    ((0.915, 0.004), (0.912, 0.006), (0.73, 0.005)),
    ((0.895, 0.002), (0.885, 0.004), (0.35, 0.0)),
    ((0.92, 0.003), (0.92, 0.007), (0.36, 0.0)),
    ((0.81, 0.004), (0.77, 0.006), (0.29, 0.0)),
  )
  let cols = (blue, green, grey)
  let centers = (196, 340, 484, 628, 772, 905)
  let bw = 24
  for (ci, cx) in centers.enumerate() {
    let bars = vals.at(ci)
    for (si, bar) in bars.enumerate() {
      let (v, err) = bar
      let x1 = cx + (si - 1) * bw - bw / 2
      draw.rect(P(x1, Y(v)), P(x1 + bw, Y(0.20)), fill: cols.at(si), stroke: none)
      if err > 0 {
        draw.line(P(x1 + bw / 2, Y(v + err)), P(x1 + bw / 2, Y(v - err)), stroke: 0.8pt + black)
        draw.line(P(x1 + bw / 2 - 5, Y(v + err)), P(x1 + bw / 2 + 5, Y(v + err)), stroke: 0.8pt + black)
        draw.line(P(x1 + bw / 2 - 5, Y(v - err)), P(x1 + bw / 2 + 5, Y(v - err)), stroke: 0.8pt + black)
      }
    }
    // 类别标签
    if ci == 5 {
      draw.content(P(cx, 448), text(size: 10pt)[人工], anchor: "center")
      draw.content(P(cx, 466), text(size: 10pt)[数字化], anchor: "center")
    } else if ci == 0 {
      draw.content(P(220, 448), text(size: 10pt)[原始扫描仪], anchor: "center")
    } else {
      draw.content(P(cx, 448), text(size: 10pt, cats.at(ci)), anchor: "center")
    }
  }
  // y 轴标题
  draw.content(P(44, 230), text(size: 11pt, rotate(-90deg)[平均准确率]), anchor: "center")
  // 图例
  let lg = ((blue, [少样本], 250), (green, [经典 CNN], 380), (grey, [参考方法（无增强）], 560))
  for (c, t, x) in lg {
    draw.rect(P(x, 466), P(x + 14, 478), fill: c, stroke: none)
    draw.content(P(x + 22, 472), text(size: 9pt, t), anchor: "west")
  }
})
