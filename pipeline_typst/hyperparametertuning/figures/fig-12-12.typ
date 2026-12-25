// 图 12.12：nfactors 与 cardinality 组合下，调优器（SPOT/RS/default）在各排名上的频率热图
#set page(width: 14cm, height: 14cm * 575 / 1409, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1409
#let H = 575
#let u = 14cm / W

#let px0 = (206, 531, 856)
#let h1 = ("因子数：低", "因子数：高", "因子数：高")
#let h2 = ("基数：缺失", "基数：低", "基数：高")
#let cells = (
  (("#A48BCC", "#9478C2", "#F6F4F9"), ("#9478C2", "#9478C2", "#F3F3F3"), ("#F6F4F9", "#F4F4F4", "#463198")),
  (("#7A5CB4", "#B4A0D5", "#FFFFFF"), ("#BCA8D9", "#7253B0", "#FFFFFF"), ("#F6F4F9", "#F6F6F6", "#463198")),
  (("#583DA4", "#D6C8E9", "#FFFFFF"), ("#D6C8E9", "#583DA4", "#FFFFFF"), ("#FFFFFF", "#FFFFFF", "#463198")),
)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  for k in range(0, 3) {
    let x0 = px0.at(k)
    let x1 = x0 + 303
    // 两层分面标题
    rect(u, x0, 25, x1, 91, fill: rgb("#E4E4E4"), color: ink, thick: 1.4pt)
    lbl(u, (x0 + x1) / 2, 58, h1.at(k), size: 10pt)
    rect(u, x0, 91, x1, 164, fill: rgb("#E4E4E4"), color: ink, thick: 1.4pt)
    lbl(u, (x0 + x1) / 2, 128, h2.at(k), size: 10pt)
    // 3×3 单元格
    for r in range(0, 3) {
      for c in range(0, 3) {
        let cx0 = x0 + c * 101
        let cy0 = 164 + r * 93.3
        rect(u, cx0, cy0, cx0 + 101, cy0 + 93.3, fill: rgb(cells.at(k).at(r).at(c)), color: rgb("#EDEDED"), thick: 0.5pt)
      }
    }
    rect(u, x0, 164, x1, 444, fill: none, color: ink, thick: 1.4pt)
    for c in range(0, 3) { lbl(u, x0 + (c + 0.5) * 101, 478, c + 1, size: 11pt) }
  }
  for (r, s) in ((0, [SPOT]), (1, [RS]), (2, [默认])) {
    lbl(u, 198, 164 + (r + 0.5) * 93.3 + 1, s, size: 11pt, anchor: "east")
  }
  lbl(u, 35, 280, [调优器], size: 11.5pt, rot: -90deg)
  lbl(u, 686, 535, [排名], size: 13pt)

  // 色标
  let mix(t) = rgb(
    int(255 * (1 - t) + 67 * t),
    int(255 * (1 - t) + 48 * t),
    int(255 * (1 - t) + 155 * t),
  )
  for k in range(0, 40) {
    let y0 = 165 + k * (260 / 40)
    rect(u, 1220, y0, 1264, y0 + 260 / 40, fill: mix(1 - k / 39), color: none)
  }
  lbl(u, 1218, 120, [频数], size: 12pt)
  for (t, s) in ((0.75, "0.75"), (0.50, "0.50"), (0.25, "0.25")) {
    let yy = 165 + (1 - t) * 260
    lbl(u, 1278, yy, s, size: 10pt, anchor: "west")
  }
})
