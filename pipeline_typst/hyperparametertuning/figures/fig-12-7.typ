// 图 12.7：nnumericals（low/med/high）下调优器在各排名上的频率热图
#set page(width: 14cm, height: 14cm * 575 / 1409, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1409
#let H = 575
#let u = 14cm / W
#let px0 = (206, 531, 856)
#let strip = ("数值特征数：低", "数值特征数：中", "数值特征数：高")
#let cells = (
  (("#4F339F", "#E2D8EF", "#FFFFFF"), ("#C6B6E0", "#5A3EA5", "#F5F5F5"), ("#F5F5F5", "#D8CCE9", "#3A2C90")),
  (("#4F339F", "#E2D8EF", "#FFFFFF"), ("#C6B6E0", "#5A3EA5", "#F5F5F5"), ("#F5F5F5", "#D8CCE9", "#3A2C90")),
  (("#4F339F", "#E2D8EF", "#FFFFFF"), ("#C6B6E0", "#5A3EA5", "#F5F5F5"), ("#F5F5F5", "#D8CCE9", "#3A2C90")),
)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  for k in range(0, 3) {
    let x0 = px0.at(k)
    let x1 = x0 + 303
    rect(u, x0, 25, x1, 89, fill: rgb("#E3E3E3"), color: ink, thick: 1.1pt)
    lbl(u, (x0 + x1) / 2, 57, strip.at(k), size: 10pt)
    rect(u, x0, 89, x1, 360, fill: white, color: ink, thick: 1.1pt)
    for r in range(0, 3) {
      for c in range(0, 3) {
        let cx0 = x0 + c * 101
        let cy0 = 89 + r * 90.3
        rect(u, cx0, cy0, cx0 + 101, cy0 + 90.3, fill: rgb(cells.at(k).at(r).at(c)), color: rgb("#EDEDED"), thick: 0.5pt)
      }
    }
    for c in range(0, 3) { lbl(u, x0 + (c + 0.5) * 101, 392, c + 1, size: 11pt) }
  }
  for (r, s) in ((0, [SPOT]), (1, [RS]), (2, [默认])) { lbl(u, 198, 89 + (r + 0.5) * 90.3 + 1, s, size: 11pt, anchor: "east") }
  lbl(u, 35, 210, [调优器], size: 11.5pt, rot: -90deg)
  lbl(u, 686, 442, [排名], size: 13pt)

  let mix(t) = rgb(int(255 * (1 - t) + 67 * t), int(255 * (1 - t) + 48 * t), int(255 * (1 - t) + 155 * t))
  for k in range(0, 40) {
    let y0 = 100 + k * (250 / 40)
    rect(u, 1218, y0, 1262, y0 + 250 / 40, fill: mix(1 - k / 39), color: none)
  }
  lbl(u, 1216, 62, [频数], size: 12pt)
  for (t, s) in ((0.75, "0.75"), (0.50, "0.50"), (0.25, "0.25")) {
    lbl(u, 1274, 100 + (1 - t) * 250, s, size: 10pt, anchor: "west")
  }
})
