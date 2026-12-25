// =====================================================================
// 图 19.8  使用区间预测与电池电量时序（3 个共享时间轴面板）
// 原图：fig_19_8.png（1032×546 px）。
// 上：Ground Truth 阶跃 + Prediction × + Usage Interval 浅橙阴影；
// 中：Classifier Call × 与 Threshold Exceeded 橙色竖线；
// 下：Battery Level [%] 阶梯下降曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1032
#let H = 546
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#let blue = rgb("#1f5fa8")
#let orange = rgb("#f08a24")
#let green = rgb("#2f9a3a")

// 时间轴：0..47 分钟（对应 05:38–06:35），像素 x 40..930
#let X(t) = 70 + t / 130 * 880

#canvas({
  draw.rect(P(0, 0), P(1032, 546), fill: white, stroke: none)
  // 时间刻度
  let ticks = ((0, [05:45]), (43.3, [06:00]), (86.7, [06:15]), (124.5, [06:30]))
  for (t, lab) in ticks {
    for yy in (0, 184, 356) {
      draw.line(P(X(t), 22 + yy), P(X(t), 126 + yy), stroke: (paint: luma(190), thickness: 0.4pt, dash: "dotted"))
    }
    draw.content(P(X(t), 136), text(size: 7pt)[#lab], anchor: "center")
    draw.content(P(X(t), 314), text(size: 7pt)[#lab], anchor: "center")
    draw.content(P(X(t), 496), text(size: 7pt)[#lab], anchor: "center")
  }
  // ---------- 面板 1 ----------
  let py(v) = 126 - v * 96
  // 阴影使用区间
  for (a, b) in ((16, 19), (28, 31), (50, 53), (80, 83), (112, 115)) {
    draw.rect(P(X(a), py(1)), P(X(b), py(0)), fill: rgb("#f7e2c4"), stroke: none)
  }
  // Ground truth 阶跃
  let gt = ((0, 0), (17, 0), (17, 1), (20, 1), (20, 0), (29.5, 0), (29.5, 1), (32, 1), (32, 0), (51.5, 0), (51.5, 1), (54, 1), (54, 0), (81.5, 0), (81.5, 1), (84, 1), (84, 0), (113.5, 0), (113.5, 1), (116, 1), (116, 0), (130, 0))
  let pts = ()
  for (t, v) in gt { pts.push(P(X(t), py(v))) }
  draw.line(..pts, stroke: 1.4pt + blue)
  for t in (11, 50, 80, 113) {
    // Prediction ×
    draw.line(P(X(t) - 4, py(0) - 4), P(X(t) + 4, py(0) + 4), stroke: 1.2pt + orange)
    draw.line(P(X(t) - 4, py(0) + 4), P(X(t) + 4, py(0) - 4), stroke: 1.2pt + orange)
  }
  draw.content(P(14, (22 + 126) / 2), text(size: 9pt)[#rotate(-90deg)[预测]], anchor: "center")
  // 面板 1 图例
  draw.rect(P(46, 26), P(126, 104), fill: rgb("#ffffffdd"), stroke: 0.5pt + luma(160))
  draw.line(P(52, 38), P(72, 38), stroke: 1.4pt + blue)
  draw.content(P(78, 38), text(size: 7pt)[真实值], anchor: "west")
  draw.line(P(51, 53), P(57, 59), stroke: 1.2pt + orange)
  draw.line(P(51, 59), P(57, 53), stroke: 1.2pt + orange)
  draw.content(P(78, 56), text(size: 7pt)[预测], anchor: "west")
  draw.rect(P(52, 70), P(70, 82), fill: rgb("#f7e2c4"), stroke: none)
  draw.content(P(78, 78), text(size: 7pt)[使用区间], anchor: "west")
  // ---------- 面板 2 ----------
  // 阈值线（底）
  draw.line(P(X(0), 276), P(X(130), 276), stroke: 1.2pt + orange)
  // 竖线（threshold exceeded）
  for t in (17, 20, 29.5, 32, 51.5, 54, 81.5, 84, 113.5, 116) {
    draw.line(P(X(t), 276), P(X(t), 192), stroke: 1.2pt + orange)
  }
  // 分类器调用 ×
  for t in (17.5, 20, 29.5, 32, 51.5, 54, 81.5, 84, 113.5, 116) {
    draw.line(P(X(t) - 4, 190), P(X(t) + 4, 198), stroke: 1pt + rgb("#5a8fd0"))
    draw.line(P(X(t) - 4, 198), P(X(t) + 4, 190), stroke: 1pt + rgb("#5a8fd0"))
  }
  draw.content(P(14, (184 + 286) / 2), text(size: 9pt)[#rotate(-90deg)[推理调用]], anchor: "center")
  draw.rect(P(54, 190), P(140, 240), fill: rgb("#ffffffdd"), stroke: 0.5pt + luma(160))
  draw.line(P(59, 199), P(65, 205), stroke: 1pt + rgb("#5a8fd0"))
  draw.line(P(59, 205), P(65, 199), stroke: 1pt + rgb("#5a8fd0"))
  draw.content(P(86, 202), text(size: 7pt)[分类器调用], anchor: "west")
  draw.line(P(60, 222), P(78, 222), stroke: 1.2pt + orange)
  draw.content(P(86, 222), text(size: 7pt)[超过阈值], anchor: "west")
  // ---------- 面板 3：电池电量 ----------
  let By(v) = 484 - v / 32 * 140
  let bat = ((0, 25), (16, 25), (18, 22), (19, 21), (24, 21), (28, 17), (46, 17), (51, 13.5), (58, 13.5), (60, 12.6), (78, 12.6), (80, 9), (96, 9), (98, 8.2), (110, 8.2), (112, 5), (130, 5))
  let bp = ()
  for (t, v) in bat { bp.push(P(X(t), By(v))) }
  draw.line(..bp, stroke: 1.5pt + green)
  for v in (0, 10, 20, 30) {
    draw.content(P(60, By(v)), text(size: 7pt)[#v], anchor: "east")
  }
  draw.rect(P(70, 356), P(950, 484), fill: none, stroke: 0.6pt + luma(80))
  draw.content(P(14, (356 + 484) / 2), text(size: 9pt)[#rotate(-90deg)[电池电量 %]], anchor: "center")
  draw.content(P(485, 528), text(size: 10pt)[时间], anchor: "center")
})
