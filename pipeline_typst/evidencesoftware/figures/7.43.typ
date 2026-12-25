// =====================================================================
// 图 7.43 —— 颜色名称及其位置关系示意（棕色折线箭头分隔的意见/类别图）
// 原图：figures/7.43.png（758×725 px）
// 各行以棕色“^”形折线分隔；文字保留原文：紫色/Orange、粉红/灰色、棕色、
// 蓝色、绿色/黄色、红、黑色/白色。文字颜色对应其语义。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.5
#let u = W / 758
#set page(width: W*1cm, height: 725 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let BR = rgb("#B5523B")

#let chev(y, x1, x2) = {
  draw.line(P(x1, y + 40), P((x1 + x2) / 2, y - 10), P(x2, y + 40), stroke: 2pt + BR)
}
#let word(x, y, t, col) = {
  draw.content(P(x, y), text(size: 11pt, fill: col)[#t], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(758, 725), fill: white, stroke: none)
  word(110, 40, "紫色", rgb("#8B2FC9"))
  word(150, 75, "Orange", rgb("#E89020"))
  word(690, 40, "粉红", rgb("#E07090"))
  word(690, 75, "灰色", rgb("#808080"))
  chev(65, 480, 630)
  word(390, 130, "棕色", rgb("#8B4513"))
  chev(160, 480, 630)
  word(385, 215, "蓝色", rgb("#2040D0"))
  chev(255, 480, 630)
  word(110, 305, "绿色", rgb("#28A040"))
  word(690, 290, "黄色", rgb("#E8D020"))
  chev(350, 480, 630)
  word(375, 410, "红", rgb("#D02020"))
  chev(450, 480, 630)
  word(100, 480, "黑色", rgb("#000000"))
  word(675, 472, "白色", rgb("#000000"))
  draw.rect(P(630, 458), P(638, 486), fill: rgb("#000000"), stroke: none)
  draw.rect(P(712, 458), P(720, 486), fill: rgb("#000000"), stroke: none)
})
