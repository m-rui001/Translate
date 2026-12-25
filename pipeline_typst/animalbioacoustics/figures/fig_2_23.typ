// 图 2.23 1/2 英寸自由场麦克风（B&K 4191）的外观、指向性极坐标图与频率响应
#set page(width: 13.5cm, height: 10.03cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 998
#let H = 703
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let grey = luma(140)

// 极坐标网格与多条指向性曲线
#let polarplot(cx, cy, R) = {
  // 背景外圆
  draw.circle(P(cx, cy), radius: R * u, fill: luma(248), stroke: 0.8pt + ink)
  // 同心圆（10 dB/div，共 6 圈 + 细 2 dB 圈）
  for i in range(1, 20) {
    let r = R * i / 20
    draw.circle(P(cx, cy), radius: r * u, stroke: 0.22pt + luma(165), fill: none)
  }
  for i in range(1, 7) {
    let r = R * i / 6
    draw.circle(P(cx, cy), radius: r * u, stroke: 0.45pt + luma(120), fill: none)
  }
  // 密集辐条（每 5°，每 30° 加深）
  for i in range(72) {
    let a = i * 5deg
    let major = calc.rem(i, 6) == 0
    draw.line(P(cx + calc.sin(a) * R * 0.12, cy - calc.cos(a) * R * 0.12), P(cx + calc.sin(a) * R, cy - calc.cos(a) * R), stroke: (if major { 0.35pt } else { 0.2pt }) + luma(135))
  }
  // 角度数字
  for (a, s) in ((0, "0"), (30, "30"), (60, "60"), (90, "90"), (120, "120"), (150, "150"), (180, "180"), (210, "210"), (240, "240"), (270, "270"), (300, "300"), (330, "330")) {
    let ar = a * 1deg
    draw.content(P(cx + calc.sin(ar) * (R + 14), cy - calc.cos(ar) * (R + 14)), anchor: "center", text(size: 6.4pt, fill: ink)[#s])
  }
  // 水平 0° 轴上的 dB 刻度
  for (db, s) in ((0, "0"), (-5, "-5"), (-10, "-10"), (-15, "-15"), (-20, "-20")) {
    let rr = R * (1 + db / 30)
    draw.content(P(cx + rr, cy + 10), anchor: "center", text(size: 6.2pt, fill: ink)[#s])
    draw.content(P(cx - rr, cy + 10), anchor: "center", text(size: 6.2pt, fill: ink)[#s])
  }

  // 各频率曲线：向下（180°）为主方向，频率越低波束越宽
  let freqs = ((40, 0.98, 0.12), (31.5, 0.91, 0.16), (25, 0.82, 0.19), (20, 0.72, 0.22), (16, 0.62, 0.25))
  for (fac, a-k, b-k) in freqs {
    let pts = ()
    for i in range(361) {
      let a = i * 1deg
      // 以 180° 为主瓣方向：cos 半角
      let half = (a - 180deg) / 2deg
      let r0 = calc.pow(calc.max(0, calc.cos(half * 1deg)), fac * 3.0)
      // 旁瓣/后瓣纹波
      let ripple = 0.045 * calc.sin(a * 9) * (1 - r0)
      let r = R * calc.max(0.08, r0 + ripple)
      pts.push(P(cx + calc.sin(a) * r, cy - calc.cos(a) * r))
    }
    draw.line(..pts, stroke: 0.85pt + ink)
  }
  // 曲线标签与引线
  let tag(x, y, label) = draw.content(P(x, y), anchor: "west", text(size: 7.2pt, fill: ink)[#label])
  tag(cx + R * 0.55, cy + R * 0.34, [31.5 kHz])
  tag(cx + R * 0.50, cy + R * 0.53, [25 kHz])
  tag(cx + R * 0.44, cy + R * 0.70, [20 kHz])
  tag(cx + R * 0.18, cy + R * 0.96, [16 kHz])
  draw.content(P(cx - 5, cy - 4), anchor: "center", text(size: 7.2pt, fill: ink)[40 kHz])
  // 中心小箭头
  draw.circle(P(cx, cy + 10), radius: 5 * u, stroke: 0.7pt + ink, fill: white)
  draw.line(P(cx, cy + 15), P(cx + 6, cy + 40), stroke: 0.7pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(435, 100), anchor: "west", text(size: 18pt, fill: ink)[b.])

  // ===== 左上：麦克风外观（矢量示意） =====
  // 顶部格栅
  let ell(cx, cy, rx, ry, fill: white, stroke: 0.8pt + ink) = {
    let pts = range(32).map(i => {
      let a = i * 11.25deg
      P(cx + calc.cos(a) * rx, cy + calc.sin(a) * ry)
    })
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  // 圆柱本体
  draw.rect(P(108, 185), P(232, 300), fill: rgb("#d8d2c0"), stroke: 0.7pt + rgb("#8a8474"))
  ell(170, 185, 62, 26, fill: rgb("#cfc9b8"), stroke: 0.7pt + rgb("#8a8474"))
  // 顶部格栅盘
  ell(170, 170, 62, 34, fill: rgb("#8c8574"), stroke: 0.8pt + rgb("#5a5448"))
  // 辐射状槽孔
  for i in range(16) {
    let a = i * 22.5deg
    let x = 170 + calc.cos(a) * 44
    let y = 170 + calc.sin(a) * 24
    draw.line(P(x, y), P(x + calc.cos(a) * 14, y + calc.sin(a) * 8), stroke: 1.8pt + luma(38))
  }
  ell(170, 170, 18, 10, fill: rgb("#77705f"), stroke: 0.5pt + luma(50))
  // 下段金属环与印字
  draw.rect(P(110, 252), P(230, 296), fill: rgb("#c9c3b2"), stroke: 0.5pt + luma(110))
  draw.content(P(168, 274), anchor: "center", text(size: 10pt, fill: luma(50))[4191])
  draw.content(P(204, 274), anchor: "center", text(size: 9pt, fill: luma(50))[20])

  // ===== 右上：指向性极坐标图 =====
  polarplot(740, 228, 220)
  // 麦克风朝向示意（极坐标图左下方）
  draw.line(..(P(500, 356), P(544, 356), P(544, 398), P(530, 398), P(530, 452), P(514, 452), P(514, 398), P(500, 398)), close: true, fill: white, stroke: 1.2pt + ink)
  for i in range(7) {
    draw.line(P(506 + i * 5, 362), P(506 + i * 5, 388), stroke: 1.2pt + ink)
  }
  draw.line(P(520, 400), P(520, 430), stroke: 0.5pt + ink)
  // 0° 箭头弧
  draw.line(P(470, 372), P(512, 356), stroke: 0.8pt + ink)
  draw.content(P(462, 356), anchor: "east", text(size: 8pt, fill: ink)[0°])
  // 右下角编号
  draw.content(P(925, 455), anchor: "east", text(size: 6pt, style: "italic", fill: ink)[940793e])

  // ===== 底部：频率响应图 =====
  let gx0 = 30
  let gx1 = 995
  let gy0 = 520
  let gy1 = 692
  draw.rect(P(gx0, gy0), P(gx1, gy1), fill: white, stroke: 0.9pt + ink)
  // 网格线
  for i in range(1, 10) {
    let x = gx0 + (gx1 - gx0) * i / 10
    draw.line(P(x, gy0), P(x, gy1), stroke: 0.35pt + luma(175))
  }
  for i in range(1, 7) {
    let y = gy0 + (gy1 - gy0) * i / 7
    draw.line(P(gx0, y), P(gx1, y), stroke: 0.35pt + luma(175))
  }
  // 频响曲线：低频衰减，中频平坦，约 40 kHz 略抬升后延伸至 100 kHz
  let fr = ((30, 605), (60, 580), (100, 566), (200, 558), (400, 555), (600, 556), (800, 552), (1000, 550), (1400, 548), (2000, 548), (4000, 547), (8000, 547), (15000, 546), (25000, 545), (40000, 543), (50000, 546), (70000, 549), (100000, 550))
  // 对数横坐标 20 Hz..100 kHz
  let fx(f) = gx0 + (calc.log(f, base: 10) - calc.log(20, base: 10)) / (calc.log(100000, base: 10) - calc.log(20, base: 10)) * (gx1 - gx0)
  draw.line(..fr.map(((f, y)) => P(fx(f), y)), stroke: 0.9pt + ink)
})
