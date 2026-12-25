// 图 3.3　先进子抽样置信区间方法的覆盖率（Conservative-Z 与 Corrected Resampled-T 两面板）
// 三色表示模型类别：Random Forest（黑蓝）、Ridge-penalized Linear or Logistic regression（橙）、
// XGBoost（紫）；实线/虚线分别表示 Expected Risk 与 Risk；底部条形表示中位宽度。
#set page(width: 15cm, height: 15cm * 740 / 1382, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 740
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 80
  let y0 = 55
  let y1 = 370
  let ymin = 0.85
  let ymax = 1.0
  let Y(v) = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)
  let heads = ([Conservative-Z (105 repetitions)], [Corrected Resampled-T (25 repetitions)])
  let pw = 630
  let cols = (rgb("#1f2a5a"), rgb("#e08a2e"), rgb("#7a52a8"))

  for ci in range(2) {
    let px = x0 + ci * (pw + 28)
    draw.rect(P(px, y0), P(px + pw, y1), fill: white, stroke: 0.6pt + luma(120))
    draw.rect(P(px, 18), P(px + pw, 49), fill: luma(215), stroke: 0.6pt + luma(120))
    draw.content(P(px + pw / 2, 33), text(size: 8.2pt, fill: luma(25), heads.at(ci)))
    let ylabs = ("0.85", "0.9", "0.95", "1.0")
    for k in range(0, 4) {
      let v = 0.85 + k * 0.05
      let yy = Y(v)
      draw.line(P(px, yy), P(px + pw, yy), stroke: 0.3pt + luma(205))
      if ci == 0 { draw.content(P(px - 8, yy), anchor: "east", text(size: 7.4pt, fill: luma(25))[#(ylabs.at(k))]) }
    }
    for k in range(0, 5) {
      let xx = px + pw * k / 4
      draw.line(P(xx, y0), P(xx, y1), stroke: 0.3pt + luma(215))
      draw.content(P(xx, y1 + 14), text(size: 7.0pt, fill: luma(25))[#(k * 2500)])
    }
    draw.line(P(px, Y(0.95)), P(px + pw, Y(0.95)), stroke: 0.8pt + luma(15))

    // 折线数据（0..1 对应 1000..10000）
    let series = if ci == 0 {
      (
        ((0.962, 0.955, 0.952, 0.950, 0.949), none),
        ((0.948, 0.944, 0.940, 0.935, 0.930), "dash"),
        ((0.953, 0.948, 0.945, 0.943, 0.942), none),
        ((0.947, 0.942, 0.938, 0.933, 0.930), "dash"),
        ((0.957, 0.952, 0.948, 0.943, 0.938), none),
        ((0.953, 0.946, 0.940, 0.937, 0.932), "dash"),
      )
    } else {
      (
        ((0.972, 0.974, 0.973, 0.971, 0.962), none),
        ((0.955, 0.952, 0.950, 0.948, 0.946), "dash"),
        ((0.947, 0.950, 0.948, 0.945, 0.941), none),
        ((0.945, 0.943, 0.940, 0.936, 0.932), "dash"),
        ((0.915, 0.915, 0.916, 0.918, 0.920), none),
        ((0.895, 0.888, 0.890, 0.888, 0.885), "dash"),
      )
    }
    // 每条曲线颜色：前两条 RF，接着两条 Ridge，最后两条 XGBoost
    let xs = (0.0, 0.22, 0.5, 0.78, 1.0)
    for (si, (arr, dash)) in series.enumerate() {
      let col = cols.at(calc.floor(si / 2))
      for i in range(1, 5) {
        let a = P(px + pw * xs.at(i - 1), Y(arr.at(i - 1)))
        let b = P(px + pw * xs.at(i), Y(arr.at(i)))
        if dash != none { draw.line(a, b, stroke: 0.9pt + col, dash: (3pt, 2pt)) }
        else { draw.line(a, b, stroke: 0.9pt + col) }
      }
    }
    // 底部中位宽度条形
    let bars = if ci == 0 {
      ((0.35, 0.12, 0.08), (0.42, 0.12, 0.07), (0.65, 0.11, 0.05))
    } else {
      ((0.30, 0.09, 0.06), (0.34, 0.09, 0.05), (0.30, 0.09, 0.05))
    }
    for (bi, vals) in bars.enumerate() {
      for (j, v) in vals.enumerate() {
        let bx = px + 55 + bi * 190 + j * 13
        let bh = 210 * v
        draw.rect(P(bx, y1 - bh), P(bx + 9, y1), fill: cols.at(j), stroke: none)
      }
    }
  }

  draw.content(P(30, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 8.8pt, fill: luma(20))[Average coverage]))
  draw.content(P(690, 410), text(size: 8.8pt, fill: luma(20))[Data size])

  // 图例
  draw.content(P(90, 462), anchor: "west", text(size: 7.0pt, fill: luma(25))[Model-class])
  draw.line(P(190, 462), P(222, 462), stroke: 1.0pt + cols.at(0))
  draw.content(P(228, 462), anchor: "west", text(size: 7.0pt, fill: luma(25))[Random Forest])
  draw.line(P(340, 462), P(372, 462), stroke: 1.0pt + cols.at(1))
  draw.content(P(378, 462), anchor: "west", text(size: 7.0pt, fill: luma(25))[Ridge-penalized Linear or Logistic regression])
  draw.line(P(800, 462), P(832, 462), stroke: 1.0pt + cols.at(2))
  draw.content(P(838, 462), anchor: "west", text(size: 7.0pt, fill: luma(25))[XGBoost (tuned with 50 evals of BO)])
  draw.content(P(380, 510), anchor: "west", text(size: 7.0pt, fill: luma(25))[Coverage of])
  draw.line(P(500, 510), P(532, 510), stroke: 1.0pt + luma(20))
  draw.content(P(538, 510), anchor: "west", text(size: 7.0pt, fill: luma(25))[Expected Risk])
  draw.line(P(680, 510), P(712, 510), stroke: 1.0pt + luma(20), dash: (4pt, 2pt))
  draw.content(P(718, 510), anchor: "west", text(size: 7.0pt, fill: luma(25))[Risk])
})
