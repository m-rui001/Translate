// 图 2.11 高通滤波器与不同直径声球（120/60/30 cm）的增益-频率响应
#set page(width: 13.5cm, height: 6.2cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 822
#let H = 378
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(35)
#let grid = luma(190)
#let blue = rgb("#1f4fc4")
#let red = rgb("#d02030")

// 坐标映射：x 像素范围 60..790，y 像素范围 50..320（+30..-30 dB）
#let x0 = 62
#let x1 = 790
#let ytop = 42
#let ybot = 322
#let db2y(db) = (ytop + ybot) / 2 - db / 30 * (ybot - ytop) / 2
// 频率到像素（对数坐标 20..20000 Hz）
#let f2x(f) = x0 + (calc.log(f, base: 10) - calc.log(20, base: 10)) / (calc.log(20000, base: 10) - calc.log(20, base: 10)) * (x1 - x0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 绘图区背景与主网格
  draw.rect(P(x0, ytop), P(x1, ybot), fill: white, stroke: 0.8pt + ink)
  // 水平网格：每 2 dB 细线、每 10 dB 粗线
  for db in range(-15, 16).map(i => i * 2) {
    let y = db2y(db)
    draw.line(P(x0, y), P(x1, y), stroke: (if calc.rem(db, 10) == 0 { 0.5pt } else { 0.25pt }) + grid)
  }
  // 垂直网格：对数刻度
  for f in (20, 30, 40, 50, 60, 70, 80, 90, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 20000) {
    let x = f2x(f)
    let major = f in (20, 100, 1000, 10000, 20000)
    draw.line(P(x, ytop), P(x, ybot), stroke: (if major { 0.55pt } else { 0.25pt }) + grid)
  }
  // 纵轴标题与刻度
  draw.content(P(8, 12), anchor: "west", text(size: 8pt, fill: ink)[dB 增益])
  for db in range(-3, 4).map(i => i * 10) {
    let y = db2y(db)
    draw.line(P(x0 - 5, y), P(x0, y), stroke: 0.7pt + ink)
    draw.content(P(x0 - 8, y), anchor: "east", text(size: 7pt, fill: ink)[#db])
  }
  // 横轴刻度标签
  draw.content(P(f2x(20), ybot + 16), anchor: "center", text(size: 7pt, fill: ink)[20 Hz])
  draw.content(P(f2x(100), ybot + 16), anchor: "center", text(size: 7pt, fill: ink)[100])
  draw.content(P(f2x(1000), ybot + 16), anchor: "center", text(size: 7pt, fill: ink)[1000])
  draw.content(P(f2x(10000), ybot + 16), anchor: "center", text(size: 7pt, fill: ink)[10 000])
  draw.content(P(f2x(20000) + 6, ybot + 16), anchor: "center", text(size: 7pt, fill: ink)[20 000])

  // 三条蓝色斜线（声球增益，直径 120/60/30 cm）
  // 1) 120 cm：约 130 Hz 起，至约 5 kHz 达 30 dB
  draw.line(P(f2x(125), db2y(0)), P(f2x(5000), db2y(30)), stroke: 1.5pt + blue)
  // 2) 60 cm：约 260 Hz 起，至 10 kHz 达 30 dB
  draw.line(P(f2x(260), db2y(0)), P(f2x(10000), db2y(30)), stroke: 1.5pt + blue)
  // 3) 30 cm：约 520 Hz 起，至 20 kHz 达 30 dB
  draw.line(P(f2x(520), db2y(0)), P(f2x(20000), db2y(30)), stroke: 1.5pt + blue)
  // 顶部标记
  draw.content(P(f2x(5000) - 10, ytop - 12), anchor: "east", text(size: 7.2pt, fill: ink)[Ø 120 cm])
  draw.content(P(f2x(10000) - 10, ytop - 12), anchor: "east", text(size: 7.2pt, fill: ink)[60 cm])
  draw.content(P(f2x(20000) - 10, ytop - 12), anchor: "east", text(size: 7.2pt, fill: ink)[30 cm])

  // 红色高通滤波曲线
  let hp = ((20, -3.2), (25, -2.0), (30, -1.0), (40, -0.1), (50, 0.2), (70, 0.2), (100, 0.0), (300, 0.0), (1000, 0.0), (3000, 0.1), (5000, 0.2), (7000, 0.8), (10000, 1.8), (12000, 1.2), (15000, 0.0), (20000, -3.5))
  draw.line(..hp.map(((f, db)) => P(f2x(f), db2y(db))), stroke: 1.4pt + red)
  // 箭头指向 20 Hz 处
  draw.line(P(f2x(23), db2y(-8)), P(f2x(24), db2y(-3.8)), stroke: 0.7pt + ink)
  draw.content(P(f2x(31), db2y(-9)), anchor: "west", text(size: 7pt, fill: ink)[高通滤波])
})
