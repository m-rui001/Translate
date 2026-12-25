// 图 12.15：4 种难度（difficulty 1–4）下调优器在各排名上的频率热图
#set page(width: 14cm, height: 14cm * 484 / 1409, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1409
#let H = 484
#let u = 14cm / W

#let px0 = (176, 440, 705, 969)
#let pw = 246
#let cells = (
  (("#3E2C92", "#F3F0F7", "#F4F4F4"), ("#E5D9F1", "#452998", "#F4F4F4"), ("#E9E9E9", "#F9F4F8", "#3C2C8F")),
  (("#442A98", "#E8DFF2", "#F6F6F6"), ("#C9BAE1", "#593FA4", "#F7F7F7"), ("#EDEDED", "#ECE5F5", "#412A96")),
  (("#452998", "#E5DCF1", "#F4F4F4"), ("#BCAADC", "#6A4CAC", "#F5F5F5"), ("#EBEBEB", "#E0D6EE", "#452B99")),
  (("#7154B0", "#BCAADC", "#FFFFFF"), ("#9478C3", "#9478C3", "#F3F3F3"), ("#FFFFFF", "#DED4ED", "#4C329F")),
)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  for k in range(0, 4) {
    let x0 = px0.at(k)
    let x1 = x0 + pw
    // 分面标题条
    rect(u, x0, 25, x1, 86, fill: rgb("#E0E0E0"), color: none)
    lbl(u, (x0 + x1) / 2, 56, [难度：#(k + 1)], size: 10.5pt)
    // 面板浅灰底
    rect(u, x0, 86, x1, 371, fill: rgb("#EBEBEB"), color: none)
    for r in range(0, 3) {
      for c in range(0, 3) {
        let cx0 = x0 + c * pw / 3 + 3
        let cy0 = 86 + r * (371 - 86) / 3 + 3
        rect(u, cx0, cy0, cx0 + pw / 3 - 6, cy0 + (371 - 86) / 3 - 6, fill: rgb(cells.at(k).at(r).at(c)), color: none)
      }
    }
    rect(u, x0, 25, x1, 371, fill: none, color: rgb("#B8B8B8"), thick: 0.8pt)
    for c in range(0, 3) { lbl(u, x0 + (c + 0.5) * pw / 3, 403, c + 1, size: 11pt) }
  }
  for (r, s) in ((0, [SPOT]), (1, [RS]), (2, [默认])) {
    lbl(u, 168, 86 + (r + 0.5) * (371 - 86) / 3 + 1, s, size: 11pt, anchor: "east")
  }
  lbl(u, 22, 225, [调优器], size: 11.5pt, rot: -90deg)
  lbl(u, 686, 455, [排名], size: 13pt)

  // 色标
  let mix(t) = rgb(
    int(255 * (1 - t) + 60 * t),
    int(255 * (1 - t) + 44 * t),
    int(255 * (1 - t) + 147 * t),
  )
  for k in range(0, 40) {
    let y0 = 110 + k * (255 / 40)
    rect(u, 1264, y0, 1340, y0 + 255 / 40, fill: mix(1 - k / 39), color: none)
  }
  lbl(u, 1262, 82, [频数], size: 12pt)
  for (t, s) in ((0.8, "0.8"), (0.6, "0.6"), (0.4, "0.4"), (0.2, "0.2")) {
    let yy = 110 + (1 - t) * 255
    lbl(u, 1352, yy, s, size: 10pt, anchor: "west")
  }
})
