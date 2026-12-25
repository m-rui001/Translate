// 图 12.10：6 种模型下调优器（SPOT/RS/default）在各排名（rank 1–3）上的频率热图
// 单元格颜色按原图像素取色。
#set page(width: 14cm, height: 14cm * 443 / 1409, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1409
#let H = 443
#let u = 14cm / W

#let facets = ("cvglmnet", "rpart", "xgboost", "ranger", "kknn", "svm")
#let px0 = (175, 349, 522, 696, 869, 1042)
#let cells = (
  (("#D2C6E6", "#A58ECC", "#D2C6E6"), ("#B4A0D6", "#A58ECC", "#F1EBF8"), ("#C4B2DE", "#FFFFFF", "#886CBE")),
  (("#684CAC", "#D2C6E6", "#FBFBFB"), ("#D2C6E6", "#684CAC", "#F2F2F2"), ("#FFFFFF", "#F2F2F2", "#3A2C90")),
  (("#886CBE", "#B4A0D6", "#FFFFFF"), ("#B4A0D6", "#886CBE", "#F2F2F2"), ("#FFFFFF", "#F2F2F2", "#3A2C90")),
  (("#482D9A", "#F1EBF8", "#FBFBFB"), ("#F1EBF8", "#482D9A", "#F2F2F2"), ("#FFFFFF", "#F2F2F2", "#3A2C90")),
  (("#6647AC", "#D7CBE9", "#FFFFFF"), ("#D7CBE9", "#6647AC", "#F2F2F2"), ("#FFFFFF", "#F2F2F2", "#3A2C90")),
  (("#C4B2DE", "#795BB4", "#FDFDFD"), ("#795BB4", "#C4B2DE", "#F2F2F2"), ("#FFFFFF", "#F2F2F2", "#3A2C90")),
)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  for k in range(0, 6) {
    let x0 = px0.at(k)
    let x1 = x0 + 155
    // 分面标题条
    rect(u, x0, 25, x1, 80, fill: rgb("#D9D9D9"), color: ink, thick: 0.9pt)
    lbl(u, (x0 + x1) / 2, 53, facets.at(k), size: 9pt)
    // 3×3 单元格
    for r in range(0, 3) {
      for c in range(0, 3) {
        let cx0 = x0 + c * (x1 - x0) / 3
        let cy0 = 80 + r * (324 - 80) / 3
        rect(u, cx0, cy0, cx0 + (x1 - x0) / 3, cy0 + (324 - 80) / 3, fill: rgb(cells.at(k).at(r).at(c)), color: rgb("#E8E8E8"), thick: 0.4pt)
      }
    }
    rect(u, x0, 80, x1, 324, fill: none, color: ink, thick: 1.0pt)
    for c in range(0, 3) {
      lbl(u, x0 + (c + 0.5) * (x1 - x0) / 3, 348, c + 1, size: 9pt)
    }
  }
  // 左侧行标签
  for (r, s) in ((0, [SPOT]), (1, [RS]), (2, [默认])) {
    lbl(u, 167, 80 + (r + 0.5) * (324 - 80) / 3 + 1, s, size: 9pt, anchor: "east")
  }
  lbl(u, 25, 220, [调优器], size: 10pt, rot: -90deg)
  lbl(u, 686, 390, [排名], size: 11pt)

  // 图例色标（白 → 深紫，sRGB 线性插值）
  let mix(t) = rgb(
    int(255 * (1 - t) + 58 * t),
    int(255 * (1 - t) + 44 * t),
    int(255 * (1 - t) + 144 * t),
  )
  for k in range(0, 40) {
    let y0 = 155 + k * (160 / 40)
    rect(u, 1238, y0, 1272, y0 + 160 / 40, fill: mix(1 - k / 39), color: none)
  }
  rect(u, 1238, 155, 1272, 315, fill: none, color: ink, thick: 0.9pt)
  lbl(u, 1240, 120, [频数], size: 10pt)
  for (t, s) in ((1.0, "1.00"), (0.75, "0.75"), (0.50, "0.50"), (0.25, "0.25")) {
    let yy = 155 + (1 - t) * 160
    lbl(u, 1284, yy, s, size: 9pt, anchor: "west")
  }
})
