// =====================================================================
// 图 8.28 —— 21 个安全关键应用中 1,257 个故障的根因与修复位置（三维条形图）
// 原图：figures/8.28.png（758×656 px）
// 三个轴：故障位置（集成 / 其他）、请求数（代码 / 其他）、涉及的修复；
// 柱体颜色：红、粉、紫、蓝（原图四系列）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 758
#set page(width: W*1cm, height: 656 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RED = rgb("#D04040")
#let PINK = rgb("#E8849C")
#let PUR = rgb("#9A5AA8")
#let BLU = rgb("#4A70B0")

// 斜投影条形（dx, dy 为柱体深度方向）
#let bar3d(x, y, w, h, d, col) = {
  let top = (x + d * 0.6, y + d * 0.4)
  draw.line(P(x, y - h), P(x + w, y - h), P(x + w + d * 0.6, y - h + d * 0.4), P(x + d * 0.6, y - h + d * 0.4), close: true, fill: col.lighten(30%), stroke: 0.8pt + K)
  draw.line(P(x + w, y), P(x + w, y - h), P(x + w + d * 0.6, y - h + d * 0.4), P(x + w + d * 0.6, y + d * 0.4), close: true, fill: col.darken(15%), stroke: 0.8pt + K)
  draw.rect(P(x, y - h), P(x + w, y), fill: col, stroke: 0.8pt + K)
}

#context canvas({
  draw.rect(P(0, 0), P(758, 656), fill: white, stroke: none)
  // 底面网格与三轴
  let ox = 190; let oy = 560; let dx = 45; let dy = -26
  for i in range(6) {
    draw.line(P(ox + i * 70, oy), P(ox + i * 70 + 240, oy + 140), stroke: 0.6pt + rgb("#888888"))
    draw.line(P(ox + i * 45, oy + i * -26), P(ox + 400 + i * 45, oy + i * -26), stroke: 0.6pt + rgb("#888888"))
  }
  draw.line(P(ox, oy), P(ox + 30, oy - 400), stroke: 1.4pt + K)
  draw.line(P(ox, oy), P(ox + 380, oy - 140), stroke: 1.4pt + K)
  draw.line(P(ox, oy), P(ox + 240, oy + 120), stroke: 1.4pt + K)
  draw.content(P(ox + 20, oy - 430), [涉及的修复], anchor: "center")
  draw.content(P(ox + 430, oy - 160), [请求数], anchor: "center")
  draw.content(P(ox + 280, oy + 120), [故障位置], anchor: "center")
  draw.content(P(ox + 440, oy - 190), text(size: 8pt)[代码], anchor: "center")
  draw.content(P(ox + 150, oy - 120), text(size: 8pt)[集成], anchor: "center")
  // 柱群（网格位置 × 高度示意）
  let cols = (RED, PINK, PUR, BLU)
  for g in range(4) {
    for j in range(3) {
      let x = ox + 60 + g * 85 + j * 30
      let y = oy + 120 - g * 30 - j * 30
      let h = 60 + 110 * calc.rem(g * 3 + j * 5 + 2, 7) / 6
      bar3d(x, y, 20, h, 22, cols.at(calc.rem(g + j, 4)))
    }
  }
})
