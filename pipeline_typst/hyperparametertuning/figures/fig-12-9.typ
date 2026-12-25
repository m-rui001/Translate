// 图 12.9：4 个模型（cvglmnet/rpart/xgboost/ranger）下调优器的中选排名热图
#set page(width: 14cm, height: 14cm * 488 / 1409, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1409
#let H = 488
#let u = 14cm / W
#let px0 = (100, 345, 590, 835)
#let models = ("cvglmnet", "rpart", "xgboost", "ranger")

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  for k in range(0, 4) {
    let x0 = px0.at(k)
    let x1 = x0 + 195
    // 标题条
    rect(u, x0, 30, x1, 78, fill: rgb("#E3E3E3"), color: ink, thick: 1.0pt)
    lbl(u, (x0 + x1) / 2, 54, models.at(k), size: 8.5pt)
    // 面板
    rect(u, x0, 78, x1, 240, fill: white, color: ink, thick: 1.0pt)
    for r in range(0, 3) {
      for c in range(0, 3) {
        let tx = x0 + c * 65
        let ty = 78 + r * 54
        rect(u, tx, ty, tx + 65, ty + 54, fill: white, color: rgb("#EBEBEB"), thick: 0.6pt)
      }
    }
    // 对角单元格为选中排名
    rect(u, x0, 78, x0 + 65, 132, fill: rgb("#A48BCC"), color: rgb("#EBEBEB"), thick: 0.6pt)
    rect(u, x0 + 65, 132, x0 + 130, 186, fill: rgb("#A48BCC"), color: rgb("#EBEBEB"), thick: 0.6pt)
    rect(u, x0 + 130, 186, x0 + 195, 240, fill: rgb("#A48BCC"), color: rgb("#EBEBEB"), thick: 0.6pt)
    for c in range(0, 3) { lbl(u, x0 + (c + 0.5) * 65, 265, c + 1, size: 9pt) }
  }
  for (r, s) in ((0, [SPOT]), (1, [RS]), (2, [默认])) {
    lbl(u, 88, 78 + (r + 0.5) * 54 + 1, s, size: 8.5pt, anchor: "east")
  }
  lbl(u, 30, 160, [调优器], size: 10pt, rot: -90deg)
  lbl(u, 660, 318, [排名], size: 11pt)

  // 图例（离散单色）
  for k in range(0, 14) {
    let yy = 120 + k * (160 / 14)
    rect(u, 1210, yy, 1245, yy + 160 / 14, fill: rgb("#A48BCC"), color: none)
  }
  lbl(u, 1205, 95, [频数], size: 10pt)
  lbl(u, 1252, 200, [1], size: 9pt, anchor: "west")
})
