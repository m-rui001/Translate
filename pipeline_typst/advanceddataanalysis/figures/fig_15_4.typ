// 图 15.4：州数据主成分双标图（左）与 state.pca 碎石图（右）
#set page(width: 11cm, height: (11 * 387 / 765) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 765
#let H = 387
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// 左图坐标映射：x -0.2..0.6，y -0.2..0.6（刻度由原图量取）
#let XL(x) = 56.0 + (x + 0.2) * (298.0 / 0.8)
#let YL(y) = 330.0 - (y + 0.25) * (315.0 / 0.9)
// 右图 scree
#let XR(i) = 465.0 + (i - 1) * 36.5
#let YR(v) = 300.0 - v * 72.0
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // ===== 左：州双标图 =====
  draw.rect(P(56, 20), P(354, 330), stroke: 0.8pt + ink)
  xaxis(P, 330, ((89, [-0.2]), (147.5, [0.0]), (206, [0.2]), (264, [0.4]), (323, [0.6])), len: 5, size: 6.5pt)
  yaxis(P, 56, ((331, [-0.2]), (295, [0.0]), (260, [0.2]), (225, [0.4]), (190, [0.6])), len: 5, size: 6.5pt)
  draw.content(P(205, 362), text(size: 8pt)[PC1], anchor: "center")
  draw.content(P(24, 190), text(size: 8pt, rotate(-90deg, reflow: true)[PC2]), anchor: "center")
  // 红色变量箭头
  for (lab, ax, ay, lx, ly) in (
    ([收入], -0.065, 0.075, -0.075, 0.095), ([面积], -0.13, 0.055, -0.14, 0.072),
    ([人口], -0.085, 0.028, -0.095, 0.04), ([人口密度], -0.015, 0.045, -0.02, 0.062),
    ([文盲率], -0.075, 0.028, -0.085, 0.018), ([预期寿命], 0.055, 0.035, 0.07, 0.05),
    ([谋杀率], 0.15, 0.02, 0.16, 0.032), ([霜冻天数], -0.155, -0.06, -0.165, -0.075),
    ([高中毕业率], 0.045, 0.012, 0.055, 0.002)
  ) {
    draw.line(P(XL(0), YL(0)), P(XL(ax), YL(ay)), stroke: 0.7pt + red, mark: (end: "stealth", scale: 0.4, fill: red))
    draw.content(P(XL(lx), YL(ly)), text(size: 5pt, fill: red, lab), anchor: "center")
  }
  // 州名标签（离群州按原图位置，其余在原点附近散布）
  for (nm, x, y, anc) in (
    ("Alaska", 0.01, 0.55, "center"), ("California", -0.02, 0.30, "center"), ("Texas", 0.11, 0.125, "center"),
    ("New York", 0.045, 0.095, "center"), ("Florida", -0.085, 0.005, "center"), ("Nevada", -0.05, 0.055, "center"),
    ("Arizona", -0.045, 0.02, "center"), ("New Mexico", 0.035, -0.02, "center"), ("Colorado", -0.01, 0.02, "center"),
    ("Oregon", -0.045, 0.015, "center"), ("Washington", -0.05, 0.01, "center"), ("Hawaii", -0.025, 0.05, "center"),
    ("Illinois", -0.015, 0.015, "center"), ("Michigan", 0.01, 0.005, "center"), ("Ohio", 0.005, 0.0, "center"),
    ("Pennsylvania", 0.01, 0.01, "center"), ("New Jersey", 0.02, 0.005, "center"), ("Massachusetts", 0.04, 0.02, "center"),
    ("Maryland", 0.015, -0.01, "center"), ("Virginia", 0.005, -0.02, "center"), ("North Carolina", 0.01, -0.03, "center"),
    ("Georgia", -0.005, -0.035, "center"), ("Tennessee", -0.01, -0.02, "center"), ("Indiana", 0.0, -0.01, "center"),
    ("Missouri", -0.045, -0.025, "center"), ("Louisiana", -0.035, -0.045, "center"), ("Mississippi", -0.03, -0.04, "center"),
    ("Alabama", -0.015, -0.04, "center"), ("South Carolina", 0.005, -0.045, "center"), ("Wisconsin", -0.02, 0.0, "center"),
    ("Minnesota", -0.04, 0.01, "center"), ("Iowa", -0.03, -0.005, "center"), ("Kansas", -0.03, -0.02, "center"),
    ("Nebraska", -0.04, -0.015, "center"), ("Oklahoma", -0.02, -0.03, "center"), ("Arkansas", -0.02, -0.04, "center"),
    ("Kentucky", 0.0, -0.025, "center"), ("West Virginia", 0.015, -0.03, "center"), ("Utah", -0.04, 0.005, "center"),
    ("Idaho", -0.065, 0.02, "center"), ("Montana", -0.06, 0.01, "center"), ("Wyoming", -0.055, 0.005, "center"),
    ("North Dakota", -0.045, -0.01, "center"), ("South Dakota", -0.055, -0.02, "center"), ("Maine", 0.05, 0.045, "center"),
    ("New Hampshire", 0.04, 0.01, "center"), ("Vermont", 0.03, 0.02, "center"), ("Connecticut", 0.035, 0.0, "center"),
    ("Rhode Island", 0.04, -0.005, "center"), ("Delaware", 0.025, -0.015, "center"), ("Alaska", 0.01, 0.55, "center")
  ) {
    draw.content(P(XL(x), YL(y)), text(size: 4.6pt, fill: ink, nm), anchor: anc)
  }
  // ===== 右：state.pca 碎石图 =====
  draw.content(P(610, 26), text(size: 8.5pt, weight: "bold")[state.pca], anchor: "center")
  draw.line(P(465, 55), P(465, 300), stroke: 0.8pt + ink)
  draw.line(P(465, 300), P(738, 300), stroke: 0.8pt + ink)
  for i in range(1, 9) {
    draw.line(P(XR(i), 300), P(XR(i), 306), stroke: 0.8pt + ink)
    draw.content(P(XR(i), 315), text(size: 6.5pt, fill: ink, str(i)), anchor: "center")
  }
  for (v, lab) in ((0.0, [0.0]), (0.5, [0.5]), (1.0, [1.0]), (1.5, [1.5]), (2.0, [2.0]), (2.5, [2.5]), (3.0, [3.0]), (3.5, [3.5])) {
    draw.line(P(465, YR(v)), P(458, YR(v)), stroke: 0.8pt + ink)
    draw.content(P(450, YR(v)), text(size: 6.5pt, fill: ink, rotate(-90deg, reflow: true, lab)), anchor: "center")
  }
  draw.content(P(425, 180), text(size: 7.5pt, rotate(-90deg, reflow: true)[方差]), anchor: "center")
  let vals = ((1,3.7),(2,1.68),(3,1.1),(4,0.68),(5,0.35),(6,0.25),(7,0.12),(8,0.08))
  let pts2 = vals.map(p => P(XR(p.at(0)), YR(p.at(1))))
  draw.line(..pts2, stroke: 0.6pt + ink)
  for (i, v) in vals {
    draw.circle(P(XR(i), YR(v)), radius: 1.7pt, fill: white, stroke: 0.5pt + ink)
  }
})
