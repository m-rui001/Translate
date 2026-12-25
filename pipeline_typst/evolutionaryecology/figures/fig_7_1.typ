// 图 7.1：最优食谱模型——按 e_i/h_i 降序排列的猎物类型及其能量收益（对数刻度）；虚线为最优食谱边界
#set page(width: 9.99cm, height: 6.81cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1180
#let H = 805
#let u = 9.99 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 箭头
#let arrow(x0, y0, x1, y1) = {
  // 细线 + 开口 V 形箭头
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let vx = dx / L
  let vy = dy / L
  let px = -vy
  let py = vx
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.0pt + ink)
  draw.line(P(x1, y1), P(x1 - vx * 20 + px * 8, y1 - vy * 20 + py * 8), stroke: 1.0pt + ink)
  draw.line(P(x1, y1), P(x1 - vx * 20 - px * 8, y1 - vy * 20 - py * 8), stroke: 1.0pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(145, 10), P(145, 680), stroke: 1.1pt + ink)
  draw.line(P(145, 680), P(1170, 680), stroke: 1.1pt + ink)

  // 纵轴：对数刻度 10^0 ~ 10^1（每十倍 430 px）
  let ylog(v) = 680 - 430 * calc.log(v, base: 10)
  for (v, lab) in ((1, $10^0$), (10, $10^1$)) {
    let y = ylog(v)
    draw.line(P(145, y), P(158, y), stroke: 1.1pt + ink)
    draw.content(P(132, y), anchor: "east", text(size: 11pt, fill: ink)[#lab])
  }
  // 对数次刻度（0.2~0.9、2~9）
  for v in (2, 3, 4, 5, 6, 7, 8, 9, 20, 30, 40) { draw.line(P(145, ylog(v)), P(152, ylog(v)), stroke: 0.7pt + ink) }

  // 横轴：第 1~21 类猎物，标注奇数编号
  let xi(i) = 170 + (i - 1) * 48.7
  for i in range(1, 22) {
    draw.line(P(xi(i), 680), P(xi(i), 668), stroke: 1.1pt + ink)
    if calc.rem(i - 1, 4) == 0 { draw.content(P(xi(i), 706), anchor: "center", text(size: 9.5pt, fill: ink)[#i]) }
  }
  draw.content(P(600, 758), anchor: "center", text(size: 9.5pt, fill: ink)[按 $e_i slash h_i$ 降序排列的猎物类型])
  draw.content(P(35, 360), anchor: "center", text(size: 9.5pt, fill: ink, rotate(-90deg, reflow: true)[$e_i slash h_i$ 与 $R_i$（对数刻度）]))

  // ---- 数据点 ----
  // 空心圆：e_i/h_i（按原图取点）
  let ehy = (97, 112, 127, 142, 157, 171, 187, 203, 218, 233, 248, 263, 278, 293, 309, 324, 339, 354, 369, 384, 399)
  // 实心圆：R_i
  let ry = (222, 178, 163, 158, 158, 161, 164, 168, 172, 177, 182, 187, 192, 197, 203, 208, 213, 218, 224, 229, 234)
  for i in range(1, 22) {
    draw.circle(P(xi(i), ehy.at(i - 1)), radius: 7.5 * u, fill: white, stroke: 1.6pt + ink)
  }
  for i in range(1, 22) {
    draw.circle(P(xi(i), ry.at(i - 1)), radius: 7.5 * u, fill: ink, stroke: none)
  }

  // ---- 最优食谱边界（虚线）----
  draw.line(P(398, 20), P(398, 680), stroke: (paint: ink, thickness: 0.8pt, dash: (3pt, 2pt)))
  draw.content(P(540, 506), anchor: "center", text(size: 10.5pt, fill: ink)[最优食谱边界])
  arrow(420, 488, 402, 452)

  // ---- 图例（左下角）----
  draw.circle(P(216, 560), radius: 8 * u, fill: white, stroke: 1.6pt + ink)
  draw.content(P(245, 560), anchor: "west", text(size: 10pt, fill: ink)[$e_i slash h_i$])
  draw.circle(P(216, 620), radius: 8 * u, fill: ink, stroke: none)
  draw.content(P(245, 620), anchor: "west", text(size: 10pt, fill: ink)[$R_i$])
})
