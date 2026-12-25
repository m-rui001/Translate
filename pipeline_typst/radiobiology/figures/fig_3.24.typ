// =====================================================================
// 图 3.24 —— 照射后 DNA 损伤焦点（γH2AX）随时间修复的动力学
// 原图：pipeline_typst/radiobiology/figures/fig_3.24.png（1249×656 px）
// (a) 1 Gy 与 2 Gy 照射后不同时间点的焦点数（含误差棒）及拟合曲线；
// (b) 1 Gy / 2 Gy 照射后 1 h 与 2 h 的细胞核荧光图像（3 行 × 2 列）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1249
#set page(width: W * 1cm, height: 656 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 坐标轴映射：0..30 h → 150..620 px；0..45 foci → 558..160 px
#let gx(t) = 150 + t / 30 * 470
#let gy(v) = 558 - v / 45 * 398

// 数据点：(时间h, 焦点数, 误差)
#let d2gy = ((0, 40, 3), (0.5, 36, 2.5), (1, 37, 2), (1.5, 33, 2), (2, 28, 2), (3, 23, 2.5), (4, 19, 1.5), (6, 14, 2), (24, 7, 5.5), (26, 5, 1))
#let d1gy = ((0, 35, 3), (0.5, 21, 2.5), (1, 22, 2), (1.5, 18, 2), (2, 17, 2), (3, 14, 2.5), (4, 11, 1.5), (5, 8, 2.5), (6.5, 6, 3), (24, 3, 2), (26, 2, 1))

// 拟合曲线：指数衰减 α + β·exp(-t/τ)
#let fit(alpha, beta, tau, col) = {
  let pts = ()
  for i in range(81) {
    let t = i / 80 * 27
    let v = alpha + beta * calc.exp(-t / tau)
    pts.push(P(gx(t), gy(v)))
  }
  draw.line(..pts, stroke: 1.6pt + col)
}

#context canvas({
  draw.rect(P(0, 0), P(1249, 656), fill: white, stroke: none)

  // ---------- 分图标记 ----------
  draw.content(P(30, 38), text(size: 13pt, weight: "bold")[a], anchor: "center")
  draw.content(P(780, 20), text(size: 13pt, weight: "bold")[b], anchor: "center")

  // ---------- 坐标轴与刻度 ----------
  draw.line(P(150, 160), P(150, 558), P(620, 558), stroke: 1pt + black)
  for k in range(10) {
    let v = k * 5
    let y = gy(v)
    draw.line(P(143, y), P(150, y), stroke: 1pt + black)
    draw.content(P(135, y), text(size: 8pt)[#v], anchor: "mid-east")
  }
  for k2 in range(7) {
    let t = k2 * 5
    let x = gx(t)
    draw.line(P(x, 558), P(x, 551), stroke: 1pt + black)
    draw.content(P(x, 575), text(size: 8pt)[#t], anchor: "center")
  }
  draw.content(P(95, 360), rotate(-90deg, reflow: true, text(size: 9pt)[焦点数]), anchor: "center")
  draw.content(P(385, 612), text(size: 9pt)[照射后时间 (h)], anchor: "center")

  // ---------- 拟合曲线（2 Gy 上曲线，1 Gy 下曲线） ----------
  fit(3.0, 36.5, 5.5, black)
  fit(1.2, 34.0, 3.2, black)

  // ---------- 数据点 + 误差棒 ----------
  // 2 Gy：空心圆
  for (t, v, e) in d2gy {
    let x = gx(t)
    let y = gy(v)
    draw.line(P(x, gy(v + e)), P(x, gy(v - e)), stroke: 0.8pt + black)
    draw.line(P(x - 5, gy(v + e)), P(x + 5, gy(v + e)), stroke: 0.8pt + black)
    draw.line(P(x - 5, gy(v - e)), P(x + 5, gy(v - e)), stroke: 0.8pt + black)
    draw.circle(P(x, y), radius: 4.2 * u, fill: white, stroke: 1.2pt + black)
  }
  // 1 Gy：实心圆
  for (t, v, e) in d1gy {
    let x = gx(t)
    let y = gy(v)
    draw.line(P(x, gy(v + e)), P(x, gy(v - e)), stroke: 0.8pt + black)
    draw.line(P(x - 5, gy(v + e)), P(x + 5, gy(v + e)), stroke: 0.8pt + black)
    draw.line(P(x - 5, gy(v - e)), P(x + 5, gy(v - e)), stroke: 0.8pt + black)
    draw.circle(P(x, y), radius: 4.2 * u, fill: black, stroke: none)
  }

  // ---------- 图例 ----------
  draw.content(P(470, 152), text(size: 9pt)[2 Gy], anchor: "mid-west")
  draw.line(P(505, 152), P(600, 152), stroke: 1pt + black)
  draw.line(P(505, 145), P(505, 159), stroke: 1pt + black)
  draw.line(P(600, 145), P(600, 159), stroke: 1pt + black)
  draw.circle(P(552, 152), radius: 4.2 * u, fill: white, stroke: 1.2pt + black)
  draw.content(P(470, 222), text(size: 9pt)[1 Gy], anchor: "mid-west")
  draw.line(P(505, 222), P(600, 222), stroke: 1pt + black)
  draw.line(P(505, 215), P(505, 229), stroke: 1pt + black)
  draw.line(P(600, 215), P(600, 229), stroke: 1pt + black)
  draw.circle(P(552, 222), radius: 4.2 * u, fill: black, stroke: none)

  // ================= 右侧荧光显微图面板 =================
  draw.content(P(885, 20), text(size: 9pt)[1 小时], anchor: "center")
  draw.content(P(1075, 20), text(size: 9pt)[2 小时], anchor: "center")
  draw.content(P(755, 170), text(size: 9pt)[1 Gy], anchor: "center")
  draw.content(P(755, 370), text(size: 9pt)[1 Gy], anchor: "center")
  draw.content(P(755, 570), text(size: 9pt)[2 Gy], anchor: "center")

  // 6 个面板：(x0,y0,x1,y1, 背景灰度, 焦点数, 焦点亮度, 是否暗背景)
  let panels = (
    (795, 35, 980, 205, 70, 6, 210),
    (1000, 35, 1185, 205, 55, 5, 200),
    (795, 225, 980, 400, 75, 9, 220),
    (1000, 225, 1185, 400, 10, 6, 130),
    (795, 420, 980, 600, 80, 24, 230),
    (1000, 420, 1185, 600, 75, 16, 220),
  )
  for (x0, y0, x1, y1, bg, n, bright) in panels {
    draw.rect(P(x0, y0), P(x1, y1), fill: rgb(bg, bg, bg), stroke: none)
    // 一个细胞核轮廓的柔光
    draw.circle(P((x0 + x1) / 2, (y0 + y1) / 2 + 10), radius: (60 * u, 55 * u), fill: rgb(bg + 18, bg + 18, bg + 18), stroke: none, angle: -15deg)
    // 焦点：按伪随机分布
    for i in range(n) {
      let a = i * 137.5deg
      let r = 8 + 4.5 * calc.sqrt(i)
      let cx = (x0 + x1) / 2 + r * calc.cos(a) * 1.0
      let cy = (y0 + y1) / 2 + 10 + r * calc.sin(a) * 0.8
      if cx > x0 + 8 and cx < x1 - 8 and cy > y0 + 8 and cy < y1 - 8 {
        draw.circle(P(cx, cy), radius: 5.5 * u, fill: rgb(bright - 30, bright - 30, bright - 30), stroke: none)
        draw.circle(P(cx, cy), radius: 3 * u, fill: rgb(bright, bright, bright), stroke: none)
      }
    }
  }
  // 面板内标尺（第一行右图与第二行左图）
  draw.line(P(1065, 200), P(1118, 200), stroke: 1.5pt + rgb(200, 200, 200))
  draw.content(P(1092, 190), text(size: 6pt, fill: rgb(200, 200, 200))[10 μm], anchor: "center")
})
