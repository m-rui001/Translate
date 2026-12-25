// =====================================================================
// 图 4.8 —— GISP2 冰芯 δ18O 与花粉百分比（Quercus / Poaceae）随时间变化
// 原图：figures/fig_4.8.jpg（843×382）
// 说明：上半部色带标示 LGM、PLEISTOCENE、BØLLING–ALLERØD、YOUNGER DRYAS、
//       HOLOCENE；左轴 GISP2 δ18O（‰，0 在底、-8 在顶），右轴 % pollen；
//       黑色实线为 δ18O，长虚线为 quercus，点线为 poaceae。
//       数据点按原图曲线走势逐段量取近似，y 轴向下翻转。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 843
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

// 坐标系：x 由年代（BP）线性映射；左轴 δ18O、右轴 % 分别映射到同一绘图区
#let X(yr) = 54 + (20000 - yr) * 0.047
#let Yd(d) = 325 + d * 36.9       // d 为负值，越负越靠上
#let Yp(p) = 325 - p * 4.7        // 花粉百分比
#let x0 = 54
#let x1 = 758
#let ytop = 22
#let ybot = 325

// 折线（由数据点列表转换为屏幕坐标）
#let curve(pts, xmap, ymap, stroke) = {
  let arr = ()
  for (yr, v) in pts {
    arr.push(P(xmap(yr), ymap(v)))
  }
  draw.line(..arr, stroke: stroke)
}

// GISP2 δ18O 曲线（约每 150–250 年取样，近似原图抖动）
#let d18o = (
  (20000, -2.5), (19850, -2.8), (19700, -3.0), (19550, -2.7), (19400, -3.2),
  (19250, -2.5), (19100, -3.0), (18950, -3.4), (18800, -2.4), (18650, -3.1),
  (18500, -2.8), (18350, -3.3), (18200, -2.6), (18050, -3.0), (17900, -2.4),
  (17750, -2.9), (17600, -2.2), (17450, -3.2), (17300, -2.8), (17150, -3.5),
  (17000, -2.6), (16850, -2.1), (16700, -3.0), (16550, -2.5), (16400, -3.4),
  (16250, -2.0), (16100, -2.7), (15950, -1.9), (15800, -3.2), (15650, -2.4),
  (15500, -3.5), (15350, -2.1), (15200, -2.8), (15050, -2.3), (14900, -3.1),
  (14750, -2.6), (14600, -5.8), (14450, -6.2), (14300, -3.8), (14150, -4.3),
  (14000, -3.4), (13850, -4.1), (13700, -3.7), (13550, -4.6), (13400, -3.9),
  (13250, -4.4), (13100, -3.8), (12950, -4.2), (12800, -3.5), (12650, -2.9),
  (12500, -1.2), (12350, -1.9), (12200, -1.4), (12050, -2.0), (11900, -1.5),
  (11750, -2.2), (11600, -1.3), (11450, -2.5), (11300, -5.1), (11150, -4.7),
  (11000, -5.4), (10850, -5.0), (10700, -5.7), (10550, -5.3), (10400, -6.0),
  (10250, -5.5), (10100, -6.2), (9950, -5.8), (9800, -6.4), (9650, -5.9),
  (9500, -6.6), (9350, -6.0), (9200, -6.5), (9050, -6.1), (8900, -6.8),
  (8750, -6.2), (8600, -6.6), (8450, -6.0), (8300, -6.5), (8150, -6.2),
  (8000, -6.7), (7850, -6.3), (7700, -6.8), (7550, -6.4), (7400, -6.2),
  (7250, -6.7), (7100, -6.3), (6950, -6.9), (6800, -6.4), (6650, -6.6),
  (6500, -6.1), (6350, -6.7), (6200, -6.2), (6050, -6.6), (5900, -6.3),
  (5750, -6.7), (5600, -6.2), (5450, -6.5), (5300, -6.4),
)

// quercus（长虚线，右轴 %）
#let quercus = (
  (20000, 7.0), (19500, 7.5), (19000, 8.5), (18500, 8.0), (18000, 9.0),
  (17500, 8.5), (17000, 9.5), (16500, 10.0), (16000, 9.0), (15500, 10.0),
  (15000, 11.0), (14500, 8.0), (14000, 11.0), (13500, 13.0), (13000, 12.0),
  (12700, 14.0), (12400, 20.0), (12100, 30.0), (11800, 38.0), (11500, 42.0),
  (11200, 46.0), (11000, 48.0), (10700, 46.0), (10500, 42.0), (10200, 38.0),
  (10000, 36.0), (9700, 38.0), (9400, 34.0), (9100, 33.0), (8800, 35.0),
  (8500, 36.0), (8200, 40.0), (8000, 44.0), (7800, 48.0), (7600, 50.0),
  (7400, 49.0), (7200, 42.0), (7000, 36.0), (6800, 45.0), (6600, 50.0),
  (6400, 34.0), (6200, 22.0), (6000, 18.0), (5600, 15.0), (5300, 14.0),
)

// poaceae（点线，右轴 %）
#let poaceae = (
  (20000, 1.0), (19500, 1.5), (19000, 1.0), (18500, 1.0), (18000, 1.5),
  (17500, 1.0), (17000, 1.5), (16500, 1.0), (16000, 0.8), (15500, 1.0),
  (15000, 1.2), (14500, 1.0), (14000, 1.5), (13500, 1.8), (13000, 2.2),
  (12800, 2.5), (12500, 3.0), (12200, 3.2), (11900, 3.0), (11600, 3.0),
  (11400, 2.8), (11100, 2.8), (10800, 2.5), (10500, 2.8), (10200, 2.5),
  (9900, 3.0), (9600, 3.5), (9300, 4.0), (9000, 5.0), (8700, 6.0),
  (8400, 7.0), (8100, 8.0), (7800, 10.0), (7500, 12.0), (7200, 17.0),
  (7000, 20.0), (6800, 30.0), (6600, 25.0), (6400, 14.0), (6200, 11.0),
  (6000, 12.0), (5600, 14.0), (5300, 16.0),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 年代色带 ----------------
  // LGM：20000–19000 BP（青蓝）
  draw.rect(P(X(20000), ytop), P(X(19000), ybot), fill: rgb("#8fd4ea"), stroke: none)
  // Pleistocene：19000–14500 BP（淡蓝灰）
  draw.rect(P(X(19000), ytop), P(X(14500), ybot), fill: rgb("#dfe8f5"), stroke: none)
  // Bølling–Allerød：14500–12900 BP（灰青）
  draw.rect(P(X(14500), ytop), P(X(12900), ybot), fill: rgb("#a9c4cf"), stroke: none)
  // Younger Dryas：12900–11600 BP（青蓝）
  draw.rect(P(X(12900), ytop), P(X(11600), ybot), fill: rgb("#8fd4ea"), stroke: none)
  // Holocene：11600–（淡绿）
  draw.rect(P(X(11600), ytop), P(x1, ybot), fill: rgb("#dff2e8"), stroke: none)

  // ---------------- 坐标框 ----------------
  draw.line(P(x0, ytop), P(x1, ytop), stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(x0, ybot), P(x1, ybot), stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(x0, ytop), P(x0, ybot), stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(x1, ytop), P(x1, ybot), stroke: (paint: black, thickness: 0.7pt))

  // ---------------- 左轴：δ18O 刻度 ----------------
  for (d, lab) in ((-8, "−8"), (-6, "−6"), (-4, "−4"), (-2, "−2")) {
    draw.line(P(x0 - 5, Yd(d)), P(x0, Yd(d)), stroke: (paint: black, thickness: 0.5pt))
    draw.content(P(16, Yd(d)), text(size: 6.4pt)[#lab], anchor: "center")
  }
  draw.content(P(36, Yd(0)), text(size: 6.4pt)[0], anchor: "center")
  // 左轴标题（旋转）
  draw.content(P(10, 170), text(size: 7.0pt, rotate(-90deg, reflow: true)[GISP2 δ#super[18]O (‰)]), anchor: "center")

  // ---------------- 右轴：% pollen 刻度 ----------------
  for k in range(0, 51, step: 10) {
    draw.line(P(x1, Yp(k)), P(x1 + 4, Yp(k)), stroke: (paint: black, thickness: 0.5pt))
    draw.content(P(x1 + 9, Yp(k)), text(size: 6.2pt)[#k], anchor: "west")
  }
  draw.content(P(795, 200), text(size: 7.0pt, rotate(-90deg, reflow: true)[% 花粉]), anchor: "center")

  // ---------------- 底轴：年代刻度 ----------------
  for yr in range(20000, 5999, step: -1000) {
    let major = yr == 20000 or yr == 18000 or yr == 16000 or yr == 14000 or yr == 12000 or yr == 10000 or yr == 8000 or yr == 6000
    if major {
      draw.line(P(X(yr), ybot), P(X(yr), ybot + 8), stroke: (paint: black, thickness: 0.5pt))
      let lab = if yr == 20000 { "20,000" } else if yr == 18000 { "18,000" } else if yr == 16000 { "16,000" } else if yr == 14000 { "14,000" } else if yr == 12000 { "12,000" } else if yr == 10000 { "10,000" } else if yr == 8000 { "8,000" } else { "6,000" }
      draw.content(P(X(yr), ybot + 18), text(size: 6.4pt)[#lab], anchor: "center")
    }
  }
  // x 轴次刻度
  for yr in range(20000, 5999, step: -500) {
    if calc.rem(yr, 1000) != 0 and yr < 20000 {
      draw.line(P(X(yr), ybot), P(X(yr), ybot + 3), stroke: (paint: black, thickness: 0.4pt))
    }
  }
  draw.content(P(X(13000), ybot + 40), text(size: 7.0pt)[距今年], anchor: "center")

  // ---------------- 曲线 ----------------
  curve(poaceae, X, Yp, (paint: rgb("#555555"), thickness: 0.55pt, dash: (1.2pt, 2pt)))
  curve(quercus, X, Yp, (paint: rgb("#555555"), thickness: 0.6pt, dash: (4pt, 2.5pt)))
  curve(d18o, X, Yd, (paint: black, thickness: 0.65pt))

  // ---------------- 顶部阶段标注 ----------------
  draw.content(P(X(19500), 35), text(size: 6.8pt)[末次盛冰期], anchor: "center")
  draw.content(P(X(16700), 35), text(size: 6.8pt)[更新世], anchor: "center")
  draw.content(P(X(13700), 26), text(size: 6.2pt)[博令期—], anchor: "center")
  draw.content(P(X(13700), 42), text(size: 6.2pt)[阿勒罗德期], anchor: "center")
  draw.content(P(X(12250), 26), text(size: 6.0pt)[YOUNGER], anchor: "center")
  draw.content(P(X(12250), 42), text(size: 6.0pt)[仙女木期], anchor: "center")
  draw.content(P(X(8500), 35), text(size: 6.8pt)[全新世], anchor: "center")

  // ---------------- 右缘曲线名（旋转） ----------------
  draw.content(P(825, 90), text(size: 7.0pt, style: "italic", rotate(-90deg, reflow: true)[quercus]), anchor: "center")
  draw.content(P(825, 230), text(size: 7.0pt, style: "italic", rotate(-90deg, reflow: true)[禾本科]), anchor: "center")
})