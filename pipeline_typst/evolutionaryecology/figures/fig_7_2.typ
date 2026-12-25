// 图 7.2：低、中、高密度条件下三种猎物的能量收益/处理时间比 e_i/h_i（实心圆）与 R_i（空心圆），纵轴为对数刻度
#set page(width: 13.52cm, height: 6.30cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1642
#let H = 765
#let u = 13.52 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 单面板：垂直轴 x0、水平轴 y0=644、标题与数据点
#let panel(x0, title, filled, open) = {
  draw.line(P(x0, 60), P(x0, 644), stroke: 1.2pt + ink)
  draw.line(P(x0, 644), P(x0 + 435, 644), stroke: 1.2pt + ink)
  draw.content(P(x0 + 215, 28), anchor: "center", text(size: 10pt, fill: ink)[#title])
  // 纵轴对数刻度：10^1 与 10^2（每十倍 303 px）
  let ylog(v) = 590 - 303 * calc.log(v / 10, base: 10)
  for (v, lab) in ((10, $10^1$), (100, $10^2$)) {
    let y = ylog(v)
    draw.line(P(x0, y), P(x0 + 12, y), stroke: 1.1pt + ink)
    draw.content(P(x0 - 14, y), anchor: "east", text(size: 9pt, fill: ink)[#lab])
  }
  for v in (20, 30, 40, 50, 60, 70, 80, 90, 200, 300, 400) { draw.line(P(x0, ylog(v)), P(x0 + 7, ylog(v)), stroke: 0.7pt + ink) }
  // 横轴三个猎物类型
  for (dx, lab) in ((51, "1"), (219, "2"), (388, "3")) {
    let x = x0 + dx
    draw.line(P(x, 644), P(x, 632), stroke: 1.1pt + ink)
    draw.content(P(x, 690), anchor: "center", text(size: 9pt, fill: ink)[#lab])
  }
  draw.content(P(x0 + 218, 728), anchor: "center", text(size: 9.5pt, fill: ink)[猎物类型])
  // 数据点：实心圆 e_i/h_i，空心圆 R_i
  for (x, y) in filled { draw.circle(P(x, y), radius: 10.5 * u, fill: ink, stroke: none) }
  for (x, y) in open { draw.circle(P(x, y), radius: 10.5 * u, fill: white, stroke: 1.4pt + ink) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 低密度 ----
  panel(142, [低密度], ((193, 133), (361, 306), (530, 558)), ((193, 581), (361, 559), (530, 558)))
  // ---- 中密度 ----
  panel(668, [中密度], ((718, 133), (887, 306), (1055, 556)), ((718, 359), (887, 351), (1055, 356)))
  // ---- 高密度 ----
  panel(1193, [高密度], ((1243, 133), (1412, 306), (1580, 556)), ((1243, 215), (1412, 235), (1580, 248)))

  // 纵轴总标题
  draw.content(P(28, 370), anchor: "center", text(size: 9.5pt, fill: ink, rotate(-90deg, reflow: true)[能量收益（对数刻度）]))

  // 图例（右上角）
  draw.circle(P(1484, 111), radius: 10.5 * u, fill: ink, stroke: none)
  draw.content(P(1512, 111), anchor: "west", text(size: 9pt, fill: ink)[$e_i slash h_i$])
  draw.circle(P(1484, 161), radius: 10.5 * u, fill: white, stroke: 1.4pt + ink)
  draw.content(P(1512, 161), anchor: "west", text(size: 9pt, fill: ink)[$R_i$])
})
