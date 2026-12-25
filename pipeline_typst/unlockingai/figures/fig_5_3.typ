// =====================================================================
// 图 5.3  可靠性图（Reliability Diagram）：校准曲线与理想校准线
// 原图：fig_5_3.png（932×727 px）。
// 折线点（预测概率 x → 准确率 y）：
//   0.1→0.40, 0.2→0.43, 0.3→0.46, 0.4→0.50, 0.5→0.50,
//   0.6→0.45, 0.7→0.45, 0.8→0.53, 0.9→0.65, 1.0→0.71
// 阴影：x∈[0.1,0.5] 欠自信区（粉红）；x∈[0.5,1.0] 过自信区（淡紫）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 932
#let H = 727
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

// 数据坐标 → 像素坐标（绘图区：x 128..893, y 52..633；y 值 0..1）
#let X(x) = 128 + x * (893 - 128)
#let Y(y) = 633 - y * (633 - 52)

#canvas({
  draw.rect(P(0, 0), P(932, 727), fill: white, stroke: none)
  let xs = (0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0)
  let ys = (0.40, 0.43, 0.46, 0.50, 0.50, 0.45, 0.45, 0.53, 0.65, 0.71)
  // 阴影多边形：欠自信（0.1–0.5）
  let under = ((X(0.1), Y(0.1)),)
  for i in range(4) { under.push((X(xs.at(i)), Y(ys.at(i)))) }
  under.push((X(0.5), Y(0.5)))
  draw.line(..under.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#fdd9d9"), stroke: none)
  // 阴影多边形：过自信（0.5–1.0）
  let over = ((X(0.5), Y(0.5)),)
  for i in range(4, 10) { over.push((X(xs.at(i)), Y(ys.at(i)))) }
  over.push((X(1.0), Y(1.0)))
  draw.line(..over.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c9c8f4"), stroke: none)
  // 理想校准虚线
  draw.line(P(X(0), Y(0)), P(X(1), Y(1)), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  // 校准折线
  let pts = ()
  for i in range(10) { pts.push(P(X(xs.at(i)), Y(ys.at(i)))) }
  draw.line(..pts, stroke: 1.6pt + black)
  for i in range(10) {
    draw.circle(P(X(xs.at(i)), Y(ys.at(i))), radius: 4.2 * u, fill: black, stroke: black)
  }
  // 区域文字
  draw.content(P(X(0.26), Y(0.30)), text(size: 8pt, fill: rgb("#9a3a3a"))[置信不足], anchor: "center")
  draw.content(P(X(0.73), Y(0.62)), text(size: 8pt, fill: rgb("#3a3a9a"))[过度自信], anchor: "center")
  // 坐标轴
  draw.line(P(110, 30), P(110, 650), stroke: 1pt + black)
  draw.line(P(110, 650), P(915, 650), stroke: 1pt + black)
  // x 轴刻度 0.0–1.0
  for i in range(6) {
    let v = i / 5
    let px = X(v)
    draw.line(P(px, 650), P(px, 657), stroke: 0.8pt + black)
    draw.content(P(px, 674), text(size: 9pt)[#v], anchor: "center")
  }
  // y 轴刻度 0.0–1.0
  for i in range(6) {
    let v = i / 5
    let py = Y(v)
    draw.line(P(110, py), P(103, py), stroke: 0.8pt + black)
    draw.content(P(92, py), text(size: 9pt)[#v], anchor: "east")
  }
  // 轴标题
  draw.content(P(510, 712), text(size: 11pt)[预测概率], anchor: "center")
  draw.content(P(28, 340), text(size: 11pt, rotate(-90deg)[准确率]), anchor: "center")
  draw.content(P(430, 22), text(size: 11pt)[可靠性图], anchor: "center")
  // 图例框
  draw.rect(P(114, 66), P(378, 130), fill: white, stroke: 0.7pt + luma(120), radius: 2pt)
  draw.line(P(134, 88), P(176, 88), stroke: 1.5pt + black)
  draw.circle(P(155, 88), radius: 4.2 * u, fill: black, stroke: black)
  draw.content(P(188, 88), text(size: 9.5pt)[校准线], anchor: "west")
  draw.line(P(134, 114), P(176, 114), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.content(P(188, 114), text(size: 9.5pt)[完美校准], anchor: "west")
})
