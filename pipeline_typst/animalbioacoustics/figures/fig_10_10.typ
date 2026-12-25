// 图 10.10 适应性阶梯法（staircase）测量阈值：刺激级随试验号按 YES/NO 折返，YES 处椭圆标记
#set page(width: 14cm, height: 5.07cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1129
#let H = 413
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#2a55b0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 表格：列 0 标签 + 11 试验列；行 0 头 + 7 刺激级
  let x0 = 6
  let y0 = 8
  let cw = 92
  let rh = 46
  let lw = 152
  let xL = x0 + lw
  let yH = y0 + 2 * rh // 数据区顶
  // 外框
  draw.rect(P(x0, y0), P(x0 + lw + 11 * cw, y0 + 2 * rh + 7 * rh), fill: white, stroke: 1.5pt + ink)
  // 左上标题
  draw.content(P(x0 + lw / 2, y0 + rh), anchor: "center", text(size: 9pt, weight: "bold", fill: ink)[声级])
  draw.content(P(x0 + lw / 2, y0 + 1.5 * rh), anchor: "center", text(size: 9pt, weight: "bold", fill: ink)[(dB re])
  draw.content(P(x0 + lw / 2, y0 + 1.9 * rh), anchor: "center", text(size: 9pt, weight: "bold", fill: ink)[20 µPa)])
  draw.content(P(xL + 5.5 * cw, y0 + rh), anchor: "center", text(size: 12pt, weight: "bold", fill: ink)[试验序号])
  // 行列线（标题区内的网格）
  draw.line(P(xL, y0 + rh), P(x0 + lw + 11 * cw, y0 + rh), stroke: 0.8pt + ink)
  draw.line(P(xL, y0), P(xL, y0 + 2 * rh + 7 * rh), stroke: 0.8pt + ink)
  for j in range(0, 12) {
    let x = xL + j * cw
    if j > 0 { draw.line(P(x, y0), P(x, y0 + 2 * rh + 7 * rh), stroke: 0.8pt + ink) }
    if j < 11 {
      draw.line(P(x, y0 + rh), P(x + cw, y0 + rh), stroke: 0.8pt + ink)
      draw.content(P(x + cw / 2, y0 + 1.5 * rh), anchor: "center", text(size: 9pt, fill: ink)[#(j + 1)])
    }
  }
  // 刺激级行
  let levels = ("40", "35", "30", "25", "20", "15", "10")
  for i in range(0, 7) {
    let y = y0 + 2 * rh + i * rh
    draw.line(P(x0, y), P(x0 + lw + 11 * cw, y), stroke: 0.8pt + ink)
    draw.content(P(x0 + lw / 2, y + rh / 2), anchor: "center", text(size: 9.4pt, fill: ink)[#levels.at(i)])
  }
  // 试验-刺激级序列（第 1..11 次）
  // (trial, level 索引 0..6) 40=0,35=1,...；YES 标蓝椭圆
  let seq = (
    (1, 0, "是"), (2, 1, "是"), (3, 2, "是"), (4, 3, "否"),
    (5, 2, "是"), (6, 3, "是"), (7, 4, "否"), (8, 3, "否"),
    (9, 2, "是"), (10, 3, "否"), (11, 2, "是"),
  )
  // 折线
  let pts = seq.map(((t, li, _)) => P(xL + (t - 0.5) * cw, yH + (li + 0.5) * rh))
  draw.line(..pts, stroke: 1.3pt + blue)
  // 每个点与文本
  for (t, li, lab) in seq {
    let cx = xL + (t - 0.5) * cw
    let cy = yH + (li + 0.5) * rh
    if lab == "是" {
      let ov = ()
      for k in range(0, 24) {
        let a = k * 15deg
        ov.push(P(cx + calc.cos(a) * 27, cy + calc.sin(a) * 14))
      }
      draw.line(..ov, close: true, fill: white, stroke: 1.4pt + blue)
      draw.content(P(cx, cy), anchor: "center", text(size: 9.4pt, fill: ink)[是])
    } else {
      draw.line(..(P(cx - 34, cy), P(cx, cy + 15), P(cx + 34, cy)), stroke: 1.6pt + blue)
      draw.line(..(P(cx, cy), P(cx + 34, cy + 1)), stroke: 1.6pt + blue)
      draw.content(P(cx - 4, cy - 12), anchor: "center", text(size: 9.4pt, fill: ink)[否])
    }
  }
})
