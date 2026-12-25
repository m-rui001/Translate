// 图 5.4：左：PEM 燃料电池流道中与碳纸 GDL 相邻的不同两相流型（照片矢量示意）：
// （a）液滴流，（b）环状膜流，（c）段塞流。右：80 °C 下电池电压 V_cell 随电流密度 j
// 及平均空气流速（1.43 与 7.15 m/s）的变化。原图 1825 × 932 px
#set page(width: 16cm, height: 16 * 932 / 1825 * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans", "Noto Sans SC"), size: 18pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1825
#let H = 932
#let CW = 16
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-light = rgb("#bcd6ed")
#let c-dark = rgb("#6ea5cd")

// 正小数部分（0 ≤ frac < 1）
#let _frac(x) = x - calc.floor(x)

// 照片示意：灰色流道背景 + 碳纸纤维纹理（确定性伪随机细线）
#let _photo(x0, y0, x1, y1, seed) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#c4c4c4"), stroke: none)
  // 流道上下壁（较浅灰条带）
  draw.rect(P(x0, y0), P(x1, y0 + 28), fill: rgb("#d8d8d8"), stroke: none)
  draw.rect(P(x0, y1 - 26), P(x1, y1), fill: rgb("#d8d8d8"), stroke: none)
  // 碳纸纤维：密集斜向细线
  for i in range(46) {
    let t = _frac(calc.sin(seed * 1.7 + i * 2.3) * 43758.5)
    let sx = x0 + t * (x1 - x0)
    let sy = y0 + 20 + _frac(t * 7.3 + i * 1.1) * (y1 - y0 - 40)
    let ang = -0.9 + 1.8 * _frac(t * 3.1 + i * 0.7)
    let l = 30 + 70 * _frac(t * 5.7)
    let col = if calc.rem(i, 2) == 0 { rgb("#e4e4e4") } else { rgb("#8c8c8c") }
    draw.line(P(sx, sy), P(sx + l * calc.cos(ang), sy + l * calc.sin(ang)),
      stroke: 0.7pt + col)
  }
}

// 照片 (a) 中的液滴（白亮椭圆 + 深色轮廓）
#let _droplet(cx, cy, rx, ry) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: rgb("#f4f4f4"), stroke: 1.5pt + rgb("#333333"))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左：三幅流型照片（矢量示意近似） ====================
  // (a) 液滴流：流道内若干孤立液滴
  _photo(36, 42, 560, 305, 1.0)
  _droplet(140, 135, 26, 20)
  _droplet(275, 150, 24, 26)
  _droplet(438, 160, 30, 24)
  draw.content(P(522, 286), text(size: 17pt)[(a)], anchor: "center")

  // (b) 环状膜流：沿流道壁的液膜（弧形轮廓）
  _photo(36, 335, 560, 600, 2.0)
  draw.line(..((80, 500), (110, 450), (170, 420), (240, 410), (310, 415), (370, 435),
    (420, 470), (450, 520), (430, 550), (380, 530), (330, 500), (270, 485),
    (200, 485), (140, 505), (95, 535)).map(((x, y)) => P(x, y)),
    stroke: 3pt + rgb("#555555"))
  draw.line(..((95, 470), (150, 430), (220, 405), (290, 400), (360, 415), (420, 445))
    .map(((x, y)) => P(x, y)), stroke: 2pt + rgb("#777777"))
  draw.content(P(522, 578), text(size: 17pt)[(b)], anchor: "center")

  // (c) 段塞流：占据流道截面的大气泡（弧形界面）
  _photo(36, 600, 560, 908, 3.0)
  draw.line(..((150, 640), (175, 690), (190, 750), (195, 810), (210, 870), (250, 895))
    .map(((x, y)) => P(x, y)), stroke: 4pt + rgb("#444444"))
  draw.line(..((150, 640), (220, 630), (310, 635), (400, 650), (470, 670), (520, 700))
    .map(((x, y)) => P(x, y)), stroke: 4pt + rgb("#444444"))
  draw.line(..((505, 660), (510, 720), (500, 790), (480, 850), (450, 890))
    .map(((x, y)) => P(x, y)), stroke: 3pt + rgb("#666666"))
  draw.content(P(522, 892), text(size: 17pt)[(c)], anchor: "center")

  // ==================== 右：极化曲线 ====================
  // 坐标轴框：j ∈ [0, 1.4] A/cm²，V ∈ [0, 1] V
  let x0 = 793
  let x1 = 1723
  let y0 = 740
  let y1 = 86
  draw.rect(P(x0, y1), P(x1, y0), fill: none, stroke: 1.0pt + c-ink)

  // 横轴刻度（每 0.1 次刻度，0/0.5/1 标注）
  for k in range(0, 15) {
    let x = x0 + (x1 - x0) * k / 14
    let len = if k == 0 or k == 5 or k == 10 { 16 } else { 8 }
    draw.line(P(x, y0), P(x, y0 - len), stroke: 1.0pt + c-ink)
  }
  for (k, s) in ((0, "0"), (5, "0.5"), (10, "1")) {
    let x = x0 + (x1 - x0) * k / 14
    draw.content(P(x, y0 + 38), text(size: 18pt)[#s], anchor: "center")
  }
  // 纵轴刻度（每 0.1 次刻度，0/0.2/.../1 标注）
  for k in range(0, 11) {
    let y = y0 - (y0 - y1) * k / 10
    let len = if calc.rem(k, 2) == 0 { 16 } else { 8 }
    draw.line(P(x0, y), P(x0 + len, y), stroke: 1.0pt + c-ink)
  }
  for (v, s) in ((1.0, "1"), (0.8, "0.8"), (0.6, "0.6"), (0.4, "0.4"), (0.2, "0.2"), (0.0, "0")) {
    draw.content(P(x0 - 25, y0 - (y0 - y1) * v), text(size: 18pt)[#s], anchor: "east")
  }
  // 轴标题
  draw.content(P(602, 285), rotate(-90deg, reflow: true, text(size: 20pt)[$V_"cell"$ [V]]), anchor: "center")
  draw.content(P(1135, 870), text(size: 18pt)[$j$ [A/cm#super[2]]], anchor: "center")

  // 数据曲线：浅蓝方块 7.15 m/s（衰减较慢）；深蓝圆点 1.43 m/s（高电流下迅速跌落）
  let fast = ((690, 105), (720, 135), (760, 150), (800, 165), (850, 180), (900, 195),
    (950, 207), (1000, 220), (1050, 233), (1100, 247), (1150, 262), (1200, 278),
    (1250, 295), (1300, 315), (1340, 335), (1370, 360), (1395, 395), (1415, 440),
    (1428, 490), (1435, 540), (1439, 595), (1441, 645))
  draw.line(..fast.map(((x, y)) => P(x, y)), stroke: 2.5pt + c-dark)
  for (x, y) in fast {
    draw.circle(P(x, y), radius: 11 * u, fill: c-dark, stroke: none)
  }
  let slow = ((690, 105), (720, 140), (760, 165), (800, 180), (850, 190), (900, 200),
    (950, 210), (1000, 222), (1050, 233), (1100, 243), (1150, 252), (1200, 263),
    (1250, 273), (1300, 285), (1350, 298), (1400, 313), (1450, 328), (1500, 346),
    (1550, 368), (1600, 392), (1640, 425), (1670, 470), (1695, 530), (1705, 575), (1710, 622))
  draw.line(..slow.map(((x, y)) => P(x, y)), stroke: 2.5pt + c-light)
  for (x, y) in slow {
    draw.rect(P(x - 8, y - 8), P(x + 8, y + 8), fill: c-light, stroke: none)
  }

  // 图例
  draw.rect(P(980 - 9, 465 - 9), P(980 + 9, 465 + 9), fill: c-light, stroke: none)
  draw.content(P(1010, 465), text(size: 18pt)[7.15 m/s], anchor: "west")
  draw.circle(P(980, 575), radius: 11 * u, fill: c-dark, stroke: none)
  draw.content(P(1010, 575), text(size: 18pt)[1.43 m/s], anchor: "west")
})
