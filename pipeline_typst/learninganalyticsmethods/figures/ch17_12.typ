// 原图：figures/ch17_12.png（748×369px）。时间密度图（t = 14 到 60）：
// base R 单面板折线图，纵轴 Series 1（0.09–0.15），横轴 Time（20–60，含次刻度）。
// 曲线形态按原图像素逐段量取（自 0.08 上升至 0.16 峰值后回落）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 748
#let H = 369
#let u = 13.5 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 13.5cm, height: 13.5 * 369 / 748 * 1cm, margin: 0pt, fill: white)

// 数据（时间, Series 1），由原图曲线采样
#let data = (
  (14.0, 0.0798), (14.4, 0.0816), (14.8, 0.0834), (15.6, 0.0851), (16.4, 0.0844),
  (17.2, 0.0818), (18.0, 0.0806), (18.8, 0.0883), (19.6, 0.0946), (20.4, 0.0996),
  (21.2, 0.1028), (22.0, 0.1023), (23.2, 0.0994), (24.0, 0.1000), (25.2, 0.1104),
  (26.0, 0.1104), (27.2, 0.1150), (28.0, 0.1194), (29.2, 0.1188), (30.0, 0.1179),
  (31.2, 0.1130), (32.0, 0.1154), (33.2, 0.1147), (34.4, 0.1150), (35.6, 0.1168),
  (36.8, 0.1215), (38.0, 0.1280), (39.2, 0.1400), (40.4, 0.1485), (42.4, 0.1502),
  (43.6, 0.1530), (44.4, 0.1588), (45.2, 0.1585), (46.4, 0.1570), (48.0, 0.1568),
  (49.2, 0.1520), (50.4, 0.1450), (51.2, 0.1310), (52.8, 0.1270), (54.4, 0.1200),
  (55.6, 0.1160), (57.2, 0.1120), (58.4, 0.1100), (59.2, 0.1040), (60.0, 0.0970),
)

// 坐标换算：绘图区 x=117..740px 对应 12.1..62.0；y=7..250px 对应 0.151..0.077
#let px(t) = 117 + (t - 12.1) / 49.9 * 623
#let py(v) = 7 + (0.151 - v) / 0.074 * 243

#context canvas({
  BG(P, W, H)
  // 绘图区边框
  draw.rect(P(117, 250), P(740, 7), fill: none, stroke: 1.1pt + rgb("#222222"))
  // 横轴主刻度（20,30,40,50,60）与次刻度（每 5）
  for t in (15, 20, 25, 30, 35, 40, 45, 50, 55, 60) {
    let tx = px(t)
    let major = calc.rem(t, 10) == 0
    draw.line(P(tx, 250), P(tx, 250 + if major { 10 } else { 5 }), stroke: 0.9pt + rgb("#222222"))
    if major {
      draw.content(P(tx, 285), text(font: "Arial", size: 13pt, fill: rgb("#222222"))[#t], padding: 0pt)
    }
  }
  // 横轴标题
  draw.content(P(435, 345), text(font: "Arial", size: 14pt, fill: rgb("#222222"))[时间], padding: 0pt)
  // 纵轴刻度：0.08–0.16 每 0.01，仅 0.09/0.12/0.15 标数字
  for k in range(8, 17) {
    let v = k / 100
    let ty = py(v)
    let major = k == 9 or k == 12 or k == 15
    draw.line(P(117, ty), P(117 - if major { 10 } else { 5 }, ty), stroke: 0.9pt + rgb("#222222"))
    if major {
      draw.content(P(90, ty), text(size: 13pt, fill: rgb("#222222"), rotate(-90deg)[#calc.round(v, digits: 2)]), padding: 0pt)
    }
  }
  // 纵轴标题（旋转）
  draw.content(P(22, 130), text(font: "Arial", size: 14pt, fill: rgb("#222222"), rotate(-90deg)[Series 1]), padding: 0pt)
  // 数据折线
  let pts = data.map(p => (px(p.at(0)), py(p.at(1))))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + rgb("#111111"))
})
