// 图 9.2：xgboost 默认参数与调优参数对照表（表 9.1）
#set page(width: 14cm, height: 14cm * 234 / 1433, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1433
#let H = 234
#let u = 14cm / W

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  // 上方被裁切的正文残留
  lbl(u, 40, 3, [因为理论默认值 0 并不合理。另见表 9.8], size: 10.5pt, anchor: "west")

  // 表头与列位置
  let cols = (30, 105, 185, 270, 375, 480, 590, 690, 790, 890, 1000, 1105, 1245)
  let head = ("方法", "nrounds", "eta", "lambda", "alpha", "subsample", "colsample", "gamma", "max_depth", "min_child_", "weight")
  // 表格横线
  for y in (22, 48, 74, 100) { seg(u, 30, y, 1245, y, color: ink, thick: 1.0pt) }
  // 表头
  for (i, s) in head.enumerate() {
    if i < 10 { lbl(u, (cols.at(i) + cols.at(i + 1)) / 2, 35, s, size: 10pt) }
  }
  lbl(u, 100, 42, [weight], size: 10pt)
  // 数据行
  let row1 = ([默认], [1], [0.3], [1], [0.001], [1], [1], [0.001], [6], [1])
  let row2 = ([调优], [1873], [0.058], [155.3], [2.46], [0.992], [0.408], [0.004], [13], [1.83])
  for (i, s) in row1.enumerate() { lbl(u, (cols.at(i) + cols.at(i + 1)) / 2, 63, s, size: 10pt) }
  for (i, s) in row2.enumerate() { lbl(u, (cols.at(i) + cols.at(i + 1)) / 2, 88, s, size: 10pt) }
})
