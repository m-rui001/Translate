// 图 1.10：两组极坐标散点图（左：分散分布；右：局部聚集 + 离群点）
#set page(width: 14cm, height: 6.2cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 880
#let H = 390
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)
#let blue = rgb("#3f5a78")

// 单个极坐标面板：cx, cy 为原点
#let panel(cx, cy) = {
  draw.rect(P(cx - 195, 8), P(cx + 195, 370), stroke: 1.6pt + luma(140))
  // 十字轴与刻度
  draw.line(P(cx - 185, cy), P(cx + 185, cy), stroke: 1.4pt + ink)
  draw.line(P(cx, cy - 180), P(cx, cy + 180), stroke: 1.4pt + ink)
  // 同心圆 r = 50,100,150（像素尺度 1 单位 ≈ 1 px）
  for r in (50, 100, 150) {
    draw.circle(P(cx, cy), radius: r * u, stroke: 3pt + blue)
    draw.content(P(cx, cy - r - 10), anchor: "center", text(size: 15pt, fill: ink)[#r])
    draw.content(P(cx - r - 12, cy), anchor: "east", text(size: 15pt, fill: ink)[#r])
    draw.content(P(cx, cy + r + 4), anchor: "center", text(size: 15pt, fill: ink)[#(-r)])
  }
  draw.content(P(cx - 8, cy), anchor: "east", text(size: 15pt, fill: ink)[0])
}

#let dot(x, y) = {
  draw.circle(P(x, y), radius: 4.2 * u, fill: rgb("#d24a3a"), stroke: 1.4pt + luma(50))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左面板 =====
  panel(200, 190)
  for (x, y) in ((150, 22), (253, 75), (245, 48), (148, 162), (233, 138), (100, 190),
    (200, 150), (267, 170), (100, 215), (140, 302), (276, 282), (236, 262), (236, 285), (105, 285)) {
    dot(x, y)
  }
  // ===== 右面板 =====
  panel(660, 190)
  for (x, y) in ((735, 145), (740, 155), (745, 140), (730, 158), (738, 165), (748, 152),
    (752, 148), (756, 160), (742, 148), (732, 148), (745, 158), (755, 155), (735, 170)) {
    dot(x, y)
  }
})
