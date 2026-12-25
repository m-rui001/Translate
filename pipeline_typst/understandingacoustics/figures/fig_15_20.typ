// 图 15.20：三幅经典声学示意图（Fig. 54 b/c/a：圆环振动、驻波与波动射线）
#set page(width: 14cm, height: 4.84cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 952
#let H = 329
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：Fig. 54 b（两圆环上下排列，竖直轴两端箭头）=====
  draw.content(P(2, 16), anchor: "west", text(size: 16pt, fill: ink)[图 54 b])
  draw.circle(P(38, 105), radius: 33 * u, stroke: 2pt + ink)
  draw.circle(P(38, 240), radius: 33 * u, stroke: 2pt + ink)
  draw.line(P(38, 20), P(38, 68), stroke: (paint: ink, thickness: 1.2pt, dash: (5pt, 4pt)))
  draw.line(P(38, 170), P(38, 272), stroke: (paint: ink, thickness: 1.2pt, dash: (5pt, 4pt)))
  // 上下箭头
  draw.line(P(38, 25), P(38, 4), stroke: 2pt + ink)
  draw.line(P(38, 4), P(32, 14), stroke: 2pt + ink)
  draw.line(P(38, 4), P(44, 14), stroke: 2pt + ink)
  draw.line(P(38, 308), P(38, 325), stroke: 2pt + ink)
  draw.line(P(38, 325), P(32, 315), stroke: 2pt + ink)
  draw.line(P(38, 325), P(44, 315), stroke: 2pt + ink)

  // ===== 中：Fig. 54 c（两圆圈夹一条竖直双箭头）=====
  draw.content(P(278, 16), anchor: "west", text(size: 16pt, fill: ink)[图 54 c])
  draw.circle(P(272, 190), radius: 30 * u, stroke: 2pt + ink)
  draw.circle(P(420, 190), radius: 30 * u, stroke: 2pt + ink)
  draw.line(P(346, 75), P(346, 318), stroke: 2pt + ink)
  draw.line(P(346, 75), P(339, 90), stroke: 2pt + ink)
  draw.line(P(346, 75), P(353, 90), stroke: 2pt + ink)
  draw.line(P(346, 318), P(339, 303), stroke: 2pt + ink)
  draw.line(P(346, 318), P(353, 303), stroke: 2pt + ink)

  // ===== 右：Fig. 54 a（斜线 CS 与若干垂直箭头、右侧平板）=====
  draw.content(P(636, 16), anchor: "west", text(size: 16pt, fill: ink)[图 54 a])
  draw.line(P(686, 318), P(850, 48), stroke: 2.2pt + ink)
  draw.content(P(674, 322), anchor: "center", text(size: 16pt, style: "italic", fill: ink)[C])
  draw.content(P(738, 262), anchor: "center", text(size: 16pt, style: "italic", fill: ink)[Q])
  draw.content(P(782, 198), anchor: "center", text(size: 16pt, style: "italic", fill: ink)[A])
  draw.content(P(804, 106), anchor: "center", text(size: 16pt, style: "italic", fill: ink)[P])
  draw.content(P(856, 42), anchor: "center", text(size: 16pt, style: "italic", fill: ink)[S])
  // 垂直/斜向箭头
  draw.line(P(722, 214), P(676, 262), stroke: 1.8pt + ink)
  draw.line(P(676, 262), P(680, 244), stroke: 1.8pt + ink)
  draw.line(P(676, 262), P(692, 254), stroke: 1.8pt + ink)
  draw.line(P(840, 118), P(812, 158), stroke: 1.8pt + ink)
  draw.line(P(812, 158), P(814, 140), stroke: 1.8pt + ink)
  draw.line(P(812, 158), P(826, 154), stroke: 1.8pt + ink)
  draw.line(P(640, 222), P(582, 222), stroke: 2pt + ink)
  draw.line(P(582, 222), P(594, 214), stroke: 2pt + ink)
  draw.line(P(582, 222), P(594, 230), stroke: 2pt + ink)
  // 右侧平板
  draw.line(P(905, 100), P(905, 310), stroke: 3pt + ink)
  draw.line(P(940, 115), P(905, 115), stroke: 2.4pt + ink)
  draw.line(P(905, 115), P(918, 108), stroke: 2.4pt + ink)
  draw.line(P(905, 115), P(918, 122), stroke: 2.4pt + ink)
  draw.line(P(905, 290), P(940, 290), stroke: 2.4pt + ink)
})
