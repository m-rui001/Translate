#import "template.typ": *
#import "@preview/cetz:0.4.2": canvas, draw

// CeTZ 重绘的关键示意图（中文标注）
// 图 10.1：点击序列按不活动期切分为学习时段
#let seq-session-diagram() = canvas({
  import draw: *
  let y0 = 0
  let y1 = 1.15
  let stroke = 0.85pt
  // 学习时段 1：8 次相继点击
  for i in range(8) {
    let x = i * 0.22
    line((x, y0), (x, y1), stroke: stroke)
  }
  // 学习时段 2：5 次相继点击
  for i in range(5) {
    let x = 3.6 + i * 0.22
    line((x, y0), (x, y1), stroke: stroke)
  }
  // 学习时段 3：12 次相继点击
  for i in range(12) {
    let x = 6.35 + i * 0.22
    line((x, y0), (x, y1), stroke: stroke)
  }
  // 不活动期标注（间隔比点击间隔大，表示时段边界）
  content((2.55, 0.58), text(size: 9pt)[不活动期], anchor: "center")
  content((5.42, 0.58), text(size: 9pt)[不活动期], anchor: "center")
  // 时段标注
  content((0.77, -0.18), text(size: 9pt)[学习时段 1], anchor: "center")
  content((4.04, -0.18), text(size: 9pt)[学习时段 2], anchor: "center")
  content((7.56, -0.18), text(size: 9pt)[学习时段 3], anchor: "center")
  // 图例：竖线代表一次点击
  content((4.4, -0.62), text(size: 8.8pt, fill: luma(90))[每条竖线 = 一次点击；竖线簇之间的空白 = 不活动期], anchor: "center")
})
