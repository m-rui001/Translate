// =====================================================================
// 图 5.8 —— 不确定性工程的“模型/流程/方法”三行 × 四阶段矩阵图
// 原图：figures/fig05-08.png（825×488）
// 说明：中间灰色人字带为流程四步；上行为模型，下行为方法。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 825
#let H = 488
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 多行文字
#let block(x, y0, lines, dy: 32, size: 15.5pt) = {
  for (i, s) in lines.enumerate() {
    txt(x, y0 + i * dy, s, size: size)
  }
}
#let bandcol = rgb("#d9d9d9")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 列边界
  let xs = (50, 215, 405, 595, 785)
  for x0 in xs {
    draw.line(P(x0, 8), P(x0, 142), stroke: st(1pt, black))
    draw.line(P(x0, 294), P(x0, 482), stroke: st(1pt, black))
  }

  // 中间流程人字带
  let y0 = 142
  let y1 = 294
  // 段1：矩形 + 右凸
  let poly1 = ((50, y0), (215, y0), (242, (y0 + y1) / 2), (215, y1), (50, y1))
  let poly2 = ((242, (y0 + y1) / 2), (215, y0), (405, y0), (432, (y0 + y1) / 2), (405, y1), (215, y1))
  let poly3 = ((432, (y0 + y1) / 2), (405, y0), (595, y0), (622, (y0 + y1) / 2), (595, y1), (405, y1))
  let poly4 = ((622, (y0 + y1) / 2), (595, y0), (785, y0), (812, (y0 + y1) / 2), (785, y1), (595, y1))
  for pl in (poly1, poly2, poly3, poly4) {
    let pts = ()
    for (px, py) in pl { pts.push(P(px, py)) }
    draw.line(..pts, close: true, fill: bandcol, stroke: st(1pt, black))
  }

  // 行标签（竖排）
  draw.content(P(18, 75), text(size: 16pt, rotate(90deg, reflow: true)[模型]), anchor: "center", padding: 0pt)
  draw.content(P(18, 218), text(size: 16pt, rotate(90deg, reflow: true)[流程]), anchor: "center", padding: 0pt)
  draw.content(P(18, 380), text(size: 16pt, rotate(90deg, reflow: true)[方法]), anchor: "center", padding: 0pt)

  // 模型行文字
  block(140, 40, ([目标分析], [模型], [生命周期], [模型]), dy: 28, size: 15.5pt)
  block(300, 82, ([模型], [的], [技术], [过程]), dy: 26, size: 15.5pt)
  block(500, 62, ([敏感性矩阵], [效应链], [模型]), dy: 30, size: 15.5pt)
  block(696, 52, ([风险模型], [组合图], [评分模型]), dy: 30, size: 15.5pt)

  // 流程行文字
  block(140, 180, ([环境], [与目标], [分析]), dy: 34, size: 15.5pt)
  block(322, 180, ([识别], [不确定性与], [原因]), dy: 34, size: 15.5pt)
  block(510, 180, ([确定], [不确定性], [效应]), dy: 34, size: 15.5pt)
  block(694, 166, ([评估], [不确定性], [与风险/], [决策]), dy: 30, size: 15.5pt)

  // 方法行文字
  block(140, 322, ([环境], [分析], [质量功能], [展开]), dy: 30, size: 15.5pt)
  block(312, 308, ([危险 分析], [过程分析], [故障树], [分析]), dy: 30, size: 15.5pt)
  block(505, 310, ([事件树], [分析], [蒙特 卡罗], [模拟], [敏感性], [分析]), dy: 27, size: 15.5pt)
  block(694, 310, ([失效模式 与], [影响分析], [风险分析], [决策树], [分析]), dy: 31, size: 15.5pt)
})
