// 转录调控元件示意：A 为 GATA4 与 TFIIB 的 DNA 结合基序；B 为增强子/沉默子/绝缘子/长程调控元件与核心启动子的组成。原图 720×498。
#set page(width: 13cm, height: 8.992cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 13.0 / 720
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(720, 498), fill: white, stroke: none)

  // ================= 面板 A =================
  draw.content(P(20, 24), text(size: 10pt, weight: "bold")[A], anchor: "center")
  // 蛋白椭圆
  draw.circle(P(118, 66), radius: (40 * u, 20 * u), fill: rgb("#f5c8c8"), stroke: 1.2pt + rgb("#c03030"))
  draw.content(P(118, 66), text(size: 8pt)[GATA], anchor: "center")
  draw.circle(P(272, 66), radius: (40 * u, 20 * u), fill: rgb("#ddd4f0"), stroke: 1.2pt + rgb("#6a5aa8"))
  draw.content(P(272, 66), text(size: 8pt)[TFIIB], anchor: "center")
  // DNA 序列（等宽，每字符约 6.2px）
  let seq = "TTTAAAGATAAGAGCCCGATATAAAGAC"
  let cw = 6.4
  let sx = 26
  let sy = 122
  // 高亮：GATAA（红）与 TATAAA（绿）
  draw.rect(P(sx + 6 * cw, sy - 11), P(sx + 11 * cw, sy + 11), fill: rgb("#f8c8c8").transparentize(25%), stroke: none)
  draw.rect(P(sx + 17 * cw, sy - 11), P(sx + 23 * cw, sy + 11), fill: rgb("#c0ecc0").transparentize(25%), stroke: none)
  draw.content(P(sx, sy), text(size: 8.5pt, font: ("DejaVu Sans Mono", "Consolas"))[#seq], anchor: "west")
  draw.content(P(118, 154), text(size: 8pt)[GATA4 蛋白的 DNA 基序], anchor: "center")
  draw.content(P(272, 176), text(size: 8pt)[TFIIB 蛋白的 DNA 基序], anchor: "center")

  // ================= 面板 B =================
  draw.content(P(20, 214), text(size: 10pt, weight: "bold")[B], anchor: "center")
  // 顶部大括号：Long-range regulatory elements
  draw.line(P(150, 232), P(150, 244), P(470, 244), P(470, 232), stroke: 1.0pt + black)
  draw.content(P(310, 228), text(size: 7.5pt)[远距离调控元件], anchor: "center")
  // 元件框
  let boxes = (
    (154, 254, 208, 280, rgb("#3a9a94"), "LCR"),
    (224, 254, 282, 280, rgb("#5aa84a"), "增强子"),
    (300, 254, 356, 280, rgb("#d04040"), "沉默子"),
    (376, 254, 436, 280, rgb("#5a6a8a"), "绝缘子"),
  )
  for (xa, ya, xb, yb, col, lab) in boxes {
    draw.rect(P(xa, ya), P(xb, yb), fill: col.lighten(35%), stroke: col)
    draw.content(P((xa + xb) / 2, (ya + yb) / 2 - 1), text(size: 6.5pt)[#lab], anchor: "center")
  }
  // DNA 线：从右端折向下，再回到启动子区
  draw.bezier(P(486, 266), P(540, 266), P(556, 300), P(520, 320), stroke: 1.3pt + rgb("#333333"))
  draw.line(P(300, 300), P(520, 300), stroke: 1.3pt + rgb("#333333"))
  // 近端启动子元件（3 个深色块）
  for (xa, xb, col) in ((330, 348, rgb("#2f5f9a")), (356, 374, rgb("#2f5f9a")), (382, 400, rgb("#2f5f9a"))) {
    draw.rect(P(xa, 314), P(xb, 332), fill: col, stroke: none)
  }
  // 核心启动子元件（彩色小块）
  for (xa, xb, col) in ((408, 420, rgb("#c06090")), (428, 440, rgb("#d0a040")), (448, 460, rgb("#60a860")), (470, 482, rgb("#d08030")), (490, 502, rgb("#d08030")), (510, 524, rgb("#d08030"))) {
    draw.rect(P(xa, 314), P(xb, 332), fill: col.lighten(20%), stroke: col)
  }
  // TSS 箭头
  draw.line(P(540, 310), P(540, 286), stroke: 1.4pt + black, mark: (end: "stealth", size: 6pt))
  draw.content(P(550, 300), text(size: 7pt)[TSS], anchor: "west")
  // Gene 长条
  draw.rect(P(430, 352), P(650, 382), fill: rgb("#2f7fae"), stroke: none)
  draw.content(P(540, 367), text(size: 10pt, fill: white)[Gene], anchor: "center")
  // 括号与说明
  draw.line(P(410, 338), P(410, 346), P(524, 346), P(524, 338), stroke: 0.9pt + black)
  draw.content(P(468, 358), text(size: 7pt)[核心启动子元件], anchor: "center")
  draw.line(P(330, 338), P(330, 344), P(400, 344), P(400, 338), stroke: 0.9pt + black)
  draw.content(P(365, 358), text(size: 7pt)[近端启动子元件], anchor: "center")
  draw.line(P(330, 392), P(330, 400), P(650, 400), P(650, 392), stroke: 0.9pt + black)
  draw.content(P(490, 412), text(size: 7pt)[启动子元件], anchor: "center")
  draw.content(P(500, 462), text(size: 7pt)[DNA], anchor: "center")
})
