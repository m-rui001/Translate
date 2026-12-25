// 图 2.19：质量-频率-周期平方数据表与周期平方对质量的线性拟合
#set page(width: 14cm, height: 5.85cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1100
#let H = 460
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 绘图区：x 0 @ 480 → 0.030 @ 1000；y 3.0E-04 @ 430 → 1.1E-03 @ 20
#let fx(m) = 480 + m / 0.030 * 520
#let fy(v) = 430 - (v - 3.0e-4) / 8.0e-4 * 410

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左侧数据表 =====
  draw.content(P(5, 40), anchor: "west", text(size: 18pt, fill: ink)[质量])
  draw.content(P(120, 40), anchor: "west", text(size: 18pt, fill: ink)[频率])
  draw.content(P(190, 40), anchor: "west", text(size: 18pt, fill: ink)[(周期)²])
  draw.content(P(18, 85), anchor: "west", text(size: 18pt, fill: ink)[(kg)])
  draw.content(P(128, 85), anchor: "west", text(size: 18pt, fill: ink)[(Hz)])
  draw.content(P(180, 85), anchor: "west", text(size: 18pt, fill: ink)[(s²)])
  let rows = (("0.000", "54.2", "3.40E-04"), ("0.005", "45.4", "4.85E-04"), ("0.010", "39.7", "6.35E-04"),
    ("0.015", "35.7", "7.85E-04"), ("0.020", "32.7", "9.35E-04"), ("0.025", "30.5", "1.08E-03"),
    ("0.005", "45.3", "4.87E-04"))
  for (i, row) in rows.enumerate() {
    let y = 132 + i * 46
    draw.content(P(5, y), anchor: "west", text(size: 17pt, fill: ink)[#row.at(0)])
    draw.content(P(120, y), anchor: "west", text(size: 17pt, fill: ink)[#row.at(1)])
    draw.content(P(185, y), anchor: "west", text(size: 17pt, fill: ink)[#row.at(2)])
  }

  // ===== 右侧线性拟合图 =====
  draw.line(P(480, 430), P(1000, 430), stroke: 1.8pt + ink)
  draw.line(P(480, 430), P(480, 10), stroke: 1.8pt + ink)
  // y 轴刻度
  for (v, lab) in ((3.0e-4, "3.0E-04"), (5.0e-4, "5.0E-04"), (7.0e-4, "7.0E-04"), (9.0e-4, "9.0E-04"), (1.1e-3, "1.1E-03")) {
    let y = fy(v)
    draw.line(P(470, y), P(480, y), stroke: 1.6pt + ink)
    draw.content(P(460, y), anchor: "east", text(size: 16pt, fill: ink)[#lab])
  }
  draw.content(P(395, 230), anchor: "center", text(size: 18pt, fill: ink, rotate(-90deg, reflow: true)[周期平方（s²）]))
  // x 轴刻度
  for k in range(0, 6) {
    let x = 480 + k * 104
    draw.line(P(x, 430), P(x, 440), stroke: 1.6pt + ink)
  }
  // 拟合直线
  draw.line(P(fx(0.0), fy(3.396e-4)), P(fx(0.029), fy(2.9563e-2 * 0.029 + 3.396e-4)), stroke: 2pt + ink)
  // 数据菱形
  for (m, t2) in ((0.0, 3.40e-4), (0.005, 4.85e-4), (0.010, 6.35e-4), (0.015, 7.85e-4), (0.020, 9.35e-4), (0.025, 1.08e-3), (0.005, 4.87e-4)) {
    let (px, py) = P(fx(m), fy(t2))
    let s = 6 * u
    draw.line((px, py - s), (px + s, py), (px, py + s), (px - s, py), close: true, fill: ink, stroke: none)
  }
  // 拟合公式
  draw.content(P(760, 310), anchor: "west", text(size: 19pt, fill: ink)[$T_i^2 = 2.9563 "E"-02 m_i + 3.3960 "E"-04$])
  draw.content(P(790, 348), anchor: "west", text(size: 18pt, fill: ink)[$R^2 = 9.9990 "E"-01$])
})
