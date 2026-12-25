// 图 15.8：锯齿波的几何关系（Γ u dt、du、λ/2 与 −Γ u dt 的标注）
#set page(width: 14cm, height: 9.62cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 796
#let H = 547
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(60, 505), P(60, 20), stroke: 1.8pt + ink)
  draw.line(P(60, 20), P(52, 40), stroke: 1.8pt + ink)
  draw.line(P(60, 20), P(68, 40), stroke: 1.8pt + ink)
  draw.content(P(52, 14), anchor: "center", text(size: 15pt, style: "italic", fill: ink)[u])
  draw.line(P(60, 245), P(782, 245), stroke: 1.8pt + ink)
  draw.line(P(782, 245), P(762, 237), stroke: 1.8pt + ink)
  draw.line(P(782, 245), P(762, 253), stroke: 1.8pt + ink)
  draw.content(P(722, 262), anchor: "center", text(size: 15pt, fill: ink)[x - ct])

  // 锯齿波折线
  draw.line(P(0, 232), P(160, 70), stroke: 2.4pt + ink)
  draw.line(P(160, 70), P(160, 500), stroke: 2.4pt + ink)
  draw.line(P(160, 500), P(580, 62), stroke: 2.4pt + ink)
  draw.line(P(580, 62), P(580, 505), stroke: 2.4pt + ink)
  draw.line(P(675, 505), P(776, 398), stroke: 2.4pt + ink)
  // 水平轴上的小圆点与圆弧箭头
  draw.circle(P(385, 245), radius: 5 * u, fill: white, stroke: 1.6pt + ink)
  let arc = range(0, 25).map(i => {
    let a = 180deg - i * 7.5deg
    P(385 + 42 * calc.cos(a), 245 - 42 * calc.sin(a))
  })
  draw.line(..arc, stroke: 1.6pt + ink)
  draw.line(P(385 - 42, 245), P(376, 232), stroke: 1.6pt + ink)
  draw.line(P(385 - 42, 245), P(392, 224), stroke: 1.6pt + ink)
  draw.line(P(385 + 42, 245), P(408, 236), stroke: 1.6pt + ink)
  draw.line(P(385 + 42, 245), P(406, 250), stroke: 1.6pt + ink)

  // 阴影填充区（平行四边形带与右上小条带）
  draw.line(P(385, 245), P(580, 92), stroke: 2.2pt + ink)
  draw.line(P(385, 215), P(580, 62), stroke: 2.2pt + ink)
  draw.line(P(385, 245), P(385, 215), stroke: 1.6pt + ink)
  draw.line(P(580, 92), P(580, 62), stroke: 1.6pt + ink)
  // 斜向剖面线
  for k in range(0, 25) {
    let x0 = 385 + k * 8
    if x0 <= 580 {
      draw.line(P(x0, 245 - (x0 - 385) * 153 / 195), P(x0 + 6, 215 - (x0 - 385) * 153 / 195 - 2), stroke: 0.7pt + ink)
    }
  }
  // 右上 Γu dt 带状区
  draw.line(P(580, 62), P(675, 92), stroke: 1.8pt + ink)
  draw.line(P(675, 105), P(580, 75), stroke: 1.8pt + ink)
  draw.line(P(675, 92), P(675, 105), stroke: 1.4pt + ink)
  for k in range(0, 12) {
    draw.line(P(580 + k * 8, 62 + k * 2.4), P(586 + k * 8, 74 + k * 2.4), stroke: 0.7pt + ink)
  }
  draw.content(P(660, 40), anchor: "center", text(size: 15pt, fill: ink)[$Gamma u thin space d t$])
  // 顶部水平双箭头（Γu dt 标注引线）
  draw.line(P(478, 42), P(600, 42), stroke: 1.4pt + ink)
  draw.line(P(478, 42), P(492, 37), stroke: 1.4pt + ink)
  draw.line(P(478, 42), P(492, 47), stroke: 1.4pt + ink)
  draw.line(P(478, 42), P(478, 16), stroke: 1.4pt + ink)
  draw.line(P(478, 16), P(468, 16), stroke: 1.4pt + ink)
  draw.line(P(478, 16), P(464, 12), stroke: 1.4pt + ink)
  draw.line(P(478, 16), P(464, 20), stroke: 1.4pt + ink)
  // du 标注与竖直箭头
  draw.content(P(458, 115), anchor: "center", text(size: 15pt, fill: ink)[du])
  draw.line(P(482, 90), P(482, 145), stroke: 1.4pt + ink)
  draw.line(P(482, 90), P(477, 104), stroke: 1.4pt + ink)
  draw.line(P(482, 90), P(487, 104), stroke: 1.4pt + ink)
  draw.line(P(482, 145), P(477, 131), stroke: 1.4pt + ink)
  draw.line(P(482, 145), P(487, 131), stroke: 1.4pt + ink)

  // λ/2 尺寸标注
  draw.content(P(490, 330), anchor: "center", text(size: 15pt, fill: ink)[$lambda \/ 2$])
  draw.line(P(385, 350), P(465, 350), stroke: 1.4pt + ink)
  draw.line(P(465, 350), P(451, 344), stroke: 1.4pt + ink)
  draw.line(P(465, 350), P(451, 356), stroke: 1.4pt + ink)
  draw.line(P(520, 350), P(600, 350), stroke: 1.4pt + ink)
  draw.line(P(520, 350), P(534, 344), stroke: 1.4pt + ink)
  draw.line(P(520, 350), P(534, 356), stroke: 1.4pt + ink)
  draw.line(P(385, 350), P(385, 292), stroke: 1.2pt + ink)
  draw.line(P(385, 350), P(385, 370), stroke: 1.2pt + ink)
  draw.line(P(580, 350), P(580, 292), stroke: 1.2pt + ink)
  draw.line(P(580, 350), P(580, 370), stroke: 1.2pt + ink)

  // 左下 −Γu dt 标注与双箭头
  draw.content(P(95, 530), anchor: "center", text(size: 15pt, fill: ink)[$minus Gamma u thin space d t$])
  draw.line(P(40, 505), P(160, 505), stroke: 1.4pt + ink)
  draw.line(P(40, 505), P(54, 499), stroke: 1.4pt + ink)
  draw.line(P(40, 505), P(54, 511), stroke: 1.4pt + ink)
  draw.line(P(160, 505), P(146, 499), stroke: 1.4pt + ink)
  draw.line(P(160, 505), P(146, 511), stroke: 1.4pt + ink)
})
