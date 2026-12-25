// 图 2.31 M20-PVL 压力/速度水听器的接收灵敏度曲线（左为传感器外观）
#set page(width: 13.5cm, height: 7.05cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 956
#let H = 499
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)
#let grid = luma(150)
#let red = rgb("#c0392b")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左侧：M20-PVL 传感器（矢量示意） =====
  // 顶部挂环
  draw.circle(P(54, 34), radius: 14 * u, stroke: 3pt + luma(60), fill: none)
  draw.line(P(54, 48), P(54, 68), stroke: 3pt + luma(60))
  // 悬挂螺纹
  draw.rect(P(42, 68), P(66, 86), fill: luma(60), stroke: luma(30))
  for i in range(4) {
    draw.line(P(42, 70 + i * 4), P(66, 70 + i * 4), stroke: 1.2pt + luma(25))
  }
  // 黑色圆柱主体
  draw.rect(P(14, 150), P(96, 440), fill: luma(35), stroke: luma(20))
  // 顶部圆肩
  let ell(cx, cy, rx, ry, fill: white, stroke: 0.8pt + ink) = {
    let pts = range(32).map(i => {
      let a = i * 11.25deg
      P(cx + calc.cos(a) * rx, cy + calc.sin(a) * ry)
    })
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  ell(55, 150, 41, 14, fill: luma(70), stroke: luma(25))
  // 白色标签徽标
  ell(55, 255, 30, 30, stroke: luma(180))
  draw.circle(P(55, 250), radius: 13 * u, stroke: 1pt + luma(60), fill: none)
  draw.content(P(55, 250), anchor: "center", text(size: 5.2pt, weight: "bold", fill: ink)[GTI])
  draw.content(P(55, 284), anchor: "center", text(size: 4.8pt, fill: ink)[GeoTechnologies])
  // 底部小孔
  draw.circle(P(36, 424), radius: 4 * u, fill: luma(150), stroke: none)
  draw.circle(P(48, 426), radius: 4 * u, fill: luma(150), stroke: none)
  // 阴影
  let sh = range(20).map(i => {
    let a = i * 18deg
    P(55 + calc.cos(a) * 45, 455 + calc.sin(a) * 8)
  })
  draw.line(..sh, close: true, fill: luma(225), stroke: none)

  // ===== 右侧：频响曲线 =====
  let x0 = 290
  let x1 = 912
  let yt = 34
  let yb = 402
  // 坐标映射：频率 10..10000 Hz 对数；灵敏度 30..90 dB
  let fx(f) = x0 + (calc.log(f, base: 10) - 1) / 3 * (x1 - x0)
  let fy(db) = yb - (db - 30) / 60 * (yb - yt)
  // 外框
  draw.rect(P(x0, yt), P(x1, yb), fill: white, stroke: 0.9pt + ink)
  // 水平网格（每 10 dB 主线，每 2 dB 细线）
  for db in range(3, 10) {
    let y = fy(db * 10)
    draw.line(P(x0, y), P(x1, y), stroke: 0.6pt + grid)
    draw.content(P(x0 - 8, y), anchor: "east", text(size: 8pt, fill: ink)[#(db * 10)])
  }
  for db in range(29).map(i => 32 + i * 2) {
    draw.line(P(x0, fy(db)), P(x1, fy(db)), stroke: 0.2pt + luma(215))
  }
  // 垂直网格（对数刻度 10, 100, 1000, 10000）
  for f in (10, 100, 1000, 10000) {
    let x = fx(f)
    draw.line(P(x, yt), P(x, yb), stroke: 0.6pt + grid)
    draw.content(P(x, yb + 18), anchor: "center", text(size: 8pt, fill: ink)[#f])
  }
  for f in range(8).map(i => 20 + i * 10) {
    draw.line(P(fx(f), yb - 5), P(fx(f), yb), stroke: 0.5pt + ink)
  }
  for f in range(8).map(i => 200 + i * 100) {
    draw.line(P(fx(f), yb - 5), P(fx(f), yb), stroke: 0.5pt + ink)
  }
  for f in range(8).map(i => 2000 + i * 1000) {
    draw.line(P(fx(f), yb - 5), P(fx(f), yb), stroke: 0.5pt + ink)
  }
  // 轴标题
  draw.content(P((x0 + x1) / 2, 466), anchor: "center", text(size: 12pt, weight: "bold", fill: ink)[频率（Hz）])
  draw.content(P(258, (yt + yb) / 2), anchor: "center", text(size: 11pt, weight: "bold", fill: ink, rotate(-90deg, reflow: true)[接收灵敏度（dBV re 1 m/s）]))
  // 图例
  draw.line(P(360, 180), P(392, 180), stroke: 1.6pt + red)
  draw.content(P(398, 180), anchor: "west", text(size: 10pt, fill: ink)[M20-PVL])

  // 红色频响曲线（逐点按原图趋势）
  let data = ((10, 33.0), (12, 35.4), (14, 37.5), (16, 39.2), (18, 41.0), (20, 42.5), (25, 45.4), (30, 47.8), (35, 49.8), (40, 51.4), (50, 54.0), (60, 55.8), (70, 57.3), (80, 58.6), (100, 60.3), (120, 62.0), (150, 64.0), (180, 65.6), (200, 66.3), (230, 67.2), (250, 67.8), (280, 68.8), (300, 69.4), (330, 70.4), (360, 71.0), (400, 72.2), (450, 73.7), (500, 74.9), (550, 75.6), (600, 76.4), (650, 77.0), (700, 77.5), (750, 77.8), (800, 78.2), (850, 78.6), (900, 78.9), (950, 79.0), (1000, 78.9), (1100, 78.4), (1200, 77.8), (1300, 77.0), (1400, 76.1), (1500, 75.2), (1600, 74.2), (1800, 72.4), (2000, 70.8), (2300, 68.8), (2600, 67.2), (3000, 65.9), (3500, 64.3), (4000, 62.2))
  draw.line(..data.map(((f, db)) => P(fx(f), fy(db))), stroke: 1.6pt + red)
})
