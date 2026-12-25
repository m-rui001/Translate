// 图 12.11：5 种样本量（n: 10000 … 1e+05）下调优器（SPOT/RS/default）在各排名上的频率热图
#set page(width: 14cm, height: 14cm * 485 / 1409, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1409
#let H = 485
#let u = 14cm / W

#let facets = ("n: 10000", "n: 17783", "n: 31623", "n: 56234", "n: 1e+05")
#let px0 = (175, 383, 591, 800, 1008)
#let cells = (
  (("#977EC5", "#A38BCB", "#FFFFFF"), ("#A38BCB", "#8A6CBE", "#F2F2F2"), ("#FFFFFF", "#F3F3F3", "#453198")),
  (("#A38BCB", "#977EC5", "#FFFFFF"), ("#977EC5", "#977EC5", "#F2F2F2"), ("#FFFFFF", "#F2F2F2", "#453198")),
  (("#7154B0", "#CBBAE1", "#FFFFFF"), ("#D8CDE9", "#6447A7", "#FFFFFF"), ("#F2ECF6", "#F2F2F2", "#482D9B")),
  (("#7154B0", "#BEABDC", "#FFFFFF"), ("#CBBAE1", "#7154B0", "#FFFFFF"), ("#FFFFFF", "#F2F2F2", "#453198")),
  (("#5B40A4", "#E5DCF1", "#F8F6F8"), ("#D1C3E5", "#5B40A4", "#F2F2F2"), ("#FFFFFF", "#F8F6F8", "#463099")),
)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  for k in range(0, 5) {
    let x0 = px0.at(k)
    let x1 = x0 + 189
    rect(u, x0, 25, x1, 80, fill: rgb("#D9D9D9"), color: ink, thick: 0.9pt)
    lbl(u, (x0 + x1) / 2, 53, facets.at(k), size: 9pt)
    for r in range(0, 3) {
      for c in range(0, 3) {
        let cx0 = x0 + c * (x1 - x0) / 3
        let cy0 = 80 + r * (372 - 80) / 3
        rect(u, cx0, cy0, cx0 + (x1 - x0) / 3, cy0 + (372 - 80) / 3, fill: rgb(cells.at(k).at(r).at(c)), color: rgb("#E8E8E8"), thick: 0.4pt)
      }
    }
    rect(u, x0, 80, x1, 372, fill: none, color: ink, thick: 1.0pt)
    for c in range(0, 3) {
      lbl(u, x0 + (c + 0.5) * (x1 - x0) / 3, 396, c + 1, size: 9pt)
    }
  }
  for (r, s) in ((0, [SPOT]), (1, [RS]), (2, [默认])) {
    lbl(u, 167, 80 + (r + 0.5) * (372 - 80) / 3 + 1, s, size: 9pt, anchor: "east")
  }
  lbl(u, 25, 240, [调优器], size: 10pt, rot: -90deg)
  lbl(u, 686, 438, [排名], size: 11pt)

  let mix(t) = rgb(
    int(255 * (1 - t) + 58 * t),
    int(255 * (1 - t) + 44 * t),
    int(255 * (1 - t) + 144 * t),
  )
  for k in range(0, 40) {
    let y0 = 165 + k * (170 / 40)
    rect(u, 1238, y0, 1272, y0 + 170 / 40, fill: mix(1 - k / 39), color: none)
  }
  rect(u, 1238, 165, 1272, 335, fill: none, color: ink, thick: 0.9pt)
  lbl(u, 1240, 125, [频数], size: 10pt)
  for (t, s) in ((0.75, "0.75"), (0.50, "0.50"), (0.25, "0.25")) {
    let yy = 165 + (1 - t) * 170
    lbl(u, 1284, yy, s, size: 9pt, anchor: "west")
  }
})
