// 图 4.2 两段动物发声的声谱图：(a) 低频谐波结构 (b) 高频调制音节
#set page(width: 13.5cm, height: 6.64cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 830
#let H = 408
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(130)

// 声谱图面板：随机感灰度能量斑块（用确定性伪随机生成点/短横线）
#let spec-panel(x0, y0, x1, y1, fmax, bands, patches) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: luma(250), stroke: 0.9pt + ink)
  // 水平谐波带
  for b in bands {
    let (f0, f1, amp, xa, xb) = b
    let yy = y1 - f0 / fmax * (y1 - y0)
    let yn = y1 - f1 / fmax * (y1 - y0)
    for i in range(110) {
      let t = i / 109
      let x = xa + t * (xb - xa)
      let jitter = calc.sin(i * 1.7 + f0) * 4
      let h = 1.6 + amp * 2.2 * (0.5 + 0.5 * calc.sin(i * 0.33 + f0 * 0.1))
      draw.line(P(x, yy + jitter), P(x, yn + jitter + h), stroke: 1.3pt + luma(45 + calc.floor(calc.abs(calc.sin(i * 2.3)) * 60)))
    }
  }
  // 云状噪声斑块
  for p in patches {
    let (cx, cy, r, n) = p
    for i in range(n) {
      let a = i * 137.5deg
      let rr = r * calc.sqrt(i / n)
      let x = cx + calc.cos(a) * rr
      let y = cy + calc.sin(a) * rr * 0.6
      let s = 1.5 + calc.abs(calc.sin(i * 1.9)) * 2.4
      draw.line(P(x - s, y), P(x + s, y + calc.sin(i) * 1.2), stroke: 0.9pt + luma(80 + calc.floor(calc.abs(calc.cos(i * 1.3)) * 90)))
    }
  }
  // 底部极低频噪声带
  for i in range(160) {
    let x = x0 + 3 + (x1 - x0 - 6) * i / 160
    let h = 1.5 + calc.abs(calc.sin(i * 0.7)) * 5
    draw.line(P(x, y1 - 2), P(x, y1 - 2 - h), stroke: 1.1pt + luma(35))
  }
  // 背景细点
  for i in range(240) {
    let x = x0 + 4 + calc.abs(calc.sin(i * 12.9898)) * (x1 - x0 - 8)
    let y = y1 - 4 - calc.abs(calc.sin(i * 78.233)) * (y1 - y0 - 8)
    draw.line(P(x, y), P(x + 1.5, y + 0.8), stroke: 0.35pt + luma(185))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 面板 a =====
  draw.content(P(14, 22), anchor: "west", text(size: 13pt, fill: ink)[a)])
  let ax0 = 118
  let ax1 = 410
  let ay0 = 14
  let ay1 = 332
  spec-panel(ax0, ay0, ax1, ay1, 3000,
    ((350, 300, 1.0, ax0 + 10, ax1 - 4), (520, 480, 0.8, ax0 + 30, ax1 - 8), (760, 700, 0.9, ax0 + 44, ax1 - 10), (980, 900, 0.6, ax0 + 70, ax1 - 12), (1250, 1130, 0.5, ax0 + 80, ax1 - 20), (1500, 1380, 0.4, ax0 + 100, ax1 - 40), (1750, 1620, 0.35, ax0 + 110, ax1 - 70)),
    ((240, 220, 65, 160), (255, 170, 55, 120), (300, 130, 42, 80), (290, 260, 28, 60)))
  // 二维坐标轴与刻度
  draw.line(P(ax0 - 2, ay0), P(ax0 - 2, ay1), stroke: 1.0pt + ink)
  for i in range(7) {
    let y = ay1 - i / 6 * (ay1 - ay0)
    draw.line(P(ax0 - 8, y), P(ax0 - 2, y), stroke: 0.7pt + ink)
    draw.content(P(ax0 - 12, y), anchor: "east", text(size: 8.4pt, fill: ink)[#(i * 500)])
  }
  draw.content(P(12, (ay0 + ay1) / 2), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[频率（Hz）]))
  for i in range(5) {
    let x = ax0 + i / 4 * (ax1 - ax0)
    draw.line(P(x, ay1), P(x, ay1 + 6), stroke: 0.7pt + ink)
    draw.content(P(x, ay1 + 20), anchor: "center", text(size: 8.4pt, fill: ink)[#i])
  }
  draw.content(P((ax0 + ax1) / 2, ay1 + 42), anchor: "center", text(size: 11pt, fill: ink)[时间（s）])

  // ===== 面板 b =====
  draw.content(P(432, 22), anchor: "west", text(size: 13pt, fill: ink)[b)])
  let bx0 = 520
  let bx1 = 812
  let by0 = 14
  let by1 = 332
  spec-panel(bx0, by0, bx1, by1, 8000,
    ((1850, 1650, 1.0, bx0 + 150, bx1 - 60), (2750, 2450, 0.9, bx0 + 160, bx1 - 140), (3700, 3400, 0.8, bx0 + 120, bx1 - 160), (4150, 3950, 0.7, bx0 + 190, bx1 - 80), (5800, 5400, 0.5, bx0 + 110, bx1 - 120)),
    ((160, 175, 35, 100), (185, 90, 38, 90), (200, 210, 16, 50), (140, 240, 22, 60)))
  // 高频调制音节（斜向短带）
  for k in range(7) {
    let ox = bx0 + 95 + k * 24
    let oy = by1 - 110 - k * 18
    draw.line(P(ox, oy), P(ox + 16, oy - 30), stroke: 2.6pt + luma(45))
    draw.line(P(ox + 3, oy - 4), P(ox + 19, oy - 34), stroke: 1.2pt + luma(100))
  }
  // U 形主带
  draw.line(P(bx0 + 150, by1 - 110), P(bx0 + 165, by1 - 145), P(bx0 + 195, by1 - 120), P(bx0 + 205, by1 - 70), P(bx0 + 225, by1 - 85), P(bx0 + 240, by1 - 120), P(bx0 + 260, by1 - 95), stroke: 2.2pt + luma(40))
  // 底部低频带
  draw.line(P(bx0 + 20, by1 - 28), P(bx1 - 10, by1 - 24), stroke: 4pt + luma(70))
  // 坐标轴
  draw.line(P(bx0 - 2, by0), P(bx0 - 2, by1), stroke: 1.0pt + ink)
  for (i, s) in ((0, "0"), (1, "2000"), (2, "4000"), (3, "6000"), (4, "8000")) {
    let y = by1 - i / 4 * (by1 - by0)
    draw.line(P(bx0 - 8, y), P(bx0 - 2, y), stroke: 0.7pt + ink)
    draw.content(P(bx0 - 12, y), anchor: "east", text(size: 8.4pt, fill: ink)[#s])
  }
  for (i, s) in ((0, "0"), (1, "0.5"), (2, "1")) {
    let x = bx0 + i / 2 * (bx1 - bx0)
    draw.line(P(x, by1), P(x, by1 + 6), stroke: 0.7pt + ink)
    draw.content(P(x, by1 + 20), anchor: "center", text(size: 8.4pt, fill: ink)[#s])
  }
  draw.content(P((bx0 + bx1) / 2, by1 + 42), anchor: "center", text(size: 11pt, fill: ink)[时间（s）])
})
