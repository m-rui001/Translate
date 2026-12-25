// =====================================================================
// 图 4.57 —— 不同体系下气泡直径的累积体积分布 Q3（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_57.png（613×415 px）
// 内容：半对数坐标图（横轴气泡直径 d，对数刻度 100–10000 μm；
//       纵轴累积体积分布 Q3，0–1），三条带圆点标记的累积分布曲线：
//       water T=86 °C（蓝）、MES T=84 °C（绿）、MES T=90 °C（橙）。
// 坐标：沿用原图像素坐标（左上原点，y 向下），P(x, y) 换算到画布 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 12 / 613
#set page(width: 12cm, height: 415 * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 5.22pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板（PIL 取色） -------------------------
#let c-bg     = rgb("#FFFFFF")
#let c-ink    = rgb("#221F20")     // 轴线与文字
#let c-grid   = rgb("#CCD0D3")     // 浅灰网格线
#let c-green  = rgb("#88C763")     // MES T = 84 °C
#let c-orange = rgb("#FDBD29")     // MES T = 90 °C
#let c-blue   = rgb("#14ADE4")     // water T = 86 °C

// ------------------------- 绘图区几何（原图像素） -------------------------
#let px0 = 134       // 纵轴（d = 100 μm）
#let px1 = 495       // 右边框（d = 10000 μm）
#let py0 = 20        // 顶边（Q3 = 1）
#let py1 = 329       // 底边（Q3 = 0）
#let dec = (px1 - px0) / 2   // 每十倍频程宽度（≈180.5 px）

// Q3 数值 → 像素 y
#let qy(q) = py1 - q * (py1 - py0)

// ------------------------- 曲线数据（原图像素坐标，按 y 自上而下） -------------------------
// 每条曲线由若干 (x, y) 采样点构成（按原图逐行提取的中轴线位置）。
// 绘图时折线连接 + 等间隔圆点标记，ALT 为圆点标记半径（px）。
#let green-pts = (
  (364, 29), (362, 42), (360, 55), (358, 68), (354, 81), (354, 94),
  (349, 107), (344, 120), (343, 133), (338, 146), (335, 159), (332, 172),
  (327, 185), (322, 198), (318, 211), (316, 224), (306, 237), (295, 250),
  (285, 263), (273, 276), (261, 289), (249, 302), (229, 315), (205, 325),
  (180, 328.5), (134, 329),
)
#let orange-pts = (
  (427, 29), (410, 42), (399, 55), (398, 68), (390, 81), (382, 94),
  (377, 107), (374, 120), (370, 133), (366, 146), (362, 159), (358, 172),
  (353, 185), (350, 198), (342, 211), (339, 224), (333, 237), (332, 250),
  (325, 263), (321, 276), (315, 289), (300, 302), (275, 315), (260, 323),
  (230, 327), (134, 329),
)
#let blue-pts = (
  (459, 29), (448, 42), (438, 55), (434, 68), (428, 81), (424, 94),
  (418, 107), (415, 120), (409, 133), (399, 146), (394, 159), (390, 172),
  (383, 185), (380, 198), (358, 211), (356, 224), (350, 237), (348, 250),
  (346, 263), (342, 276), (331, 289), (316, 302), (294, 315), (250, 324),
  (200, 328), (134, 329),
)

// 绘制一条曲线（折线 + 圆点标记）；mark-radius 为圆点半径（原图像素）
#let curve(pts, col, mark-radius: 7.0) = {
  // 折线
  for i in range(1, pts.len()) {
    let (x0, y0) = pts.at(i - 1)
    let (x1, y1) = pts.at(i)
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: 1.5pt), line-cap: "round")
  }
  // 圆点标记：每隔一个采样点放置，使间距与原图一致
  for i in range(0, pts.len()) {
    let (x, y) = pts.at(i)
    draw.circle(P(x, y), radius: mark-radius * u, fill: col, stroke: none)
  }
}

// ------------------------- 对数横轴刻度位置 -------------------------
// 一个十倍频程内 x = 10^m 的刻度位置：m ∈ [0, 1]
#let log-pos(x0, m) = x0 + m * dec

#canvas({
  // 固定画布边界
  draw.rect(P(0, 0), P(613, 415), fill: c-bg, stroke: none)

  // ---------------- 被裁切的上方相邻子图残影 ----------------
  // 左上角圆圈标签的底部圆弧（原图上边缘裁切，仅保留可见的下半弧）
  draw.arc(P(43, 1), start: 180deg, stop: 360deg, radius: 17 * u,
    stroke: (paint: c-ink, thickness: 1.2pt), fill: none)
  draw.content(P(43, -2), anchor: "north", text(size: 5.22pt, fill: c-ink)[(d)])
  // 上方圆角说明框的底边残影（只画下边直线与两个下圆角，全部位于页内）
  draw.line(P(160, 4), P(426, 4), stroke: (paint: c-ink, thickness: 1.2pt))
  draw.arc(P(160, 12), start: 270deg, stop: 180deg, radius: 8 * u,
    stroke: (paint: c-ink, thickness: 1.2pt), mode: "OPEN")
  draw.arc(P(426, 12), start: 360deg, stop: 270deg, radius: 8 * u,
    stroke: (paint: c-ink, thickness: 1.2pt), mode: "OPEN")

  // ---------------- 网格线 ----------------
  // 纵向灰色主网格（d = 1000 μm，即 x = 10^3）
  draw.line(P(log-pos(px0, 1), py0), P(log-pos(px0, 1), py1), stroke: (paint: c-grid, thickness: 0.9pt))
  // 横向灰色网格 Q3 = 0.2, 0.4, 0.6, 0.8
  for q in (0.2, 0.4, 0.6, 0.8) {
    draw.line(P(px0, qy(q)), P(px1, qy(q)), stroke: (paint: c-grid, thickness: 0.9pt))
  }

  // ---------------- 坐标轴框与刻度 ----------------
  let axis = stroke(paint: c-ink, thickness: 1.1pt)
  draw.rect(P(px0, py0), P(px1, py1), stroke: axis, fill: none)

  // 纵轴：主刻度 0, 0.2, …, 1；次刻度步长 0.05（向图内伸出）
  for i in range(0, 21) {
    let q = i / 20
    let y = qy(q)
    let major = calc.rem(i, 4) == 0
    let len = if major { 8 } else { 4 }
    draw.line(P(px0, y), P(px0 + len, y), stroke: (paint: c-ink, thickness: 1.0pt))
    if major {
      let lab = if q == 0 { "0" } else if q == 1 { "1" } else { str(calc.round(q, digits: 1)) }
      draw.content(P(px0 - 10, y), anchor: "east", text(size: 6.26pt, fill: c-ink, lab))
    }
  }

  // 横轴：十年主刻度及 2–9 次刻度（对数分布），刻度向图内伸出
  for d in range(0, 2) {
    let x0 = log-pos(px0, d)
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let x = x0 + calc.log(m, base: 10) * dec
      draw.line(P(x, py1), P(x, py1 - 5), stroke: (paint: c-ink, thickness: 0.9pt))
    }
  }
  for (d, lab) in ((0, "100"), (1, "1000"), (2, "10000")) {
    let x = log-pos(px0, d)
    draw.line(P(x, py1), P(x, py1 - 9), stroke: (paint: c-ink, thickness: 1.1pt))
    draw.content(P(x, py1 + 10), anchor: "north", text(size: 6.26pt, fill: c-ink, lab))
  }

  // ---------------- 三条累积分布曲线 ----------------
  curve(green-pts, c-green)
  curve(orange-pts, c-orange)
  curve(blue-pts, c-blue)

  // ---------------- 图例（白底圆角框，遮挡其后的曲线） ----------------
  let lg-x0 = 356
  let lg-y0 = 211
  let lg-x1 = 597
  let lg-y1 = 312
  draw.rect(
    P(lg-x0, lg-y0), P(lg-x1, lg-y1),
    radius: 8 * u, fill: c-bg, stroke: (paint: c-ink, thickness: 1.0pt),
  )
  let rows = (
    (yc: 233, col: c-blue,   lab: "水"),
    (yc: 260, col: c-green,  lab: "MES"),
    (yc: 287, col: c-orange, lab: "MES"),
  )
  let temps = ("T = 86 °C", "T = 84 °C", "T = 90 °C")
  for (i, r) in rows.enumerate() {
    let yc = r.yc
    // 图例中的示意线（两端短竖帽）+ 实心圆点
    draw.line(P(374, yc), P(417, yc), stroke: (paint: r.col, thickness: 1.6pt))
    draw.circle(P(395.5, yc), radius: 7.0 * u, fill: r.col, stroke: none)
    draw.content(P(432, yc), anchor: "west", text(size: 6.26pt, fill: c-ink, r.lab))
    draw.content(P(508, yc), anchor: "west", text(size: 6.26pt, fill: c-ink, temps.at(i)))
  }

  // ---------------- 坐标轴标题 ----------------
  // 纵轴标题：两行竖排文字（旋转 -90°）
  draw.content(P(42, (py0 + py1) / 2), anchor: "center", {
    set text(size: 8.87pt, fill: c-ink)
    rotate(-90deg, reflow: true, {
      set align(center)
      [Cumulative volume \ distribution Q#sub[3] [μm]]
    })
  })
  // 横轴标题
  draw.content(P((px0 + px1) / 2, py1 + 54), anchor: "north",
    text(size: 8.87pt, fill: c-ink)[Bubble diameter d [μm]])
})
