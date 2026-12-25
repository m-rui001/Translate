// ============================================================
// 图 3-11：立方体贴图展开流程与全景渲染（渲染部分为矢量示意近似）
// 顶部：带彩色分区的球面 → 八面体 → 展开后的十字/方形贴图。
// 下半：庭院场景的 Panini/立方体贴图渲染。
// 坐标沿用原图 885×750 像素。
// ============================================================
#set page(width: 885pt, height: 750pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 圆弧采样
#let arc-pts(cx, cy, rx, ry, t0, t1, steps: 40) = {
  let pts = ()
  for i in range(steps + 1) {
    let t = (t0 + (t1 - t0) * i / steps) * calc.pi / 180
    pts += (P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)),)
  }
  pts
}
// 扇形（圆心 + 圆弧）多边形
#let sector(cx, cy, r, t0, t1, col) = {
  let pts = (P(cx, cy),)
  for p in arc-pts(cx, cy, r, r, t0, t1, steps: 24) { pts += (p,) }
  draw.line(..pts, close: true, fill: col, stroke: 1pt + black)
}
// 三次贝塞尔采样
#let bez(p0, p1, p2, p3, n: 32) = {
  let pts = ()
  for i in range(n + 1) {
    let t = i / n
    let u = 1 - t
    let x = u * u * u * p0.at(0) + 3 * u * u * t * p1.at(0) + 3 * u * t * t * p2.at(0) + t * t * t * p3.at(0)
    let y = u * u * u * p0.at(1) + 3 * u * u * t * p1.at(1) + 3 * u * t * t * p2.at(1) + t * t * t * p3.at(1)
    pts += (P(x, y),)
  }
  pts
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(885, 750), fill: white, stroke: none)
  draw.content(P(18, 30), anchor: "west", text(size: 22pt)[properties make it a popular modern choice.])

  // ===== 顶部：球面分区 =====
  let sc = (300, 125)
  let sr = 68
  // 四分区近似
  sector(sc.at(0), sc.at(1), sr, 180, 270, rgb(240, 220, 90))
  sector(sc.at(0), sc.at(1), sr, 270, 360, rgb(210, 70, 65))
  sector(sc.at(0), sc.at(1), sr, 90, 180, rgb(70, 160, 130))
  sector(sc.at(0), sc.at(1), sr, 0, 90, rgb(140, 185, 225))
  draw.circle(P(sc.at(0), sc.at(1)), radius: sr, stroke: 1.6pt + black, fill: none)
  // 经线/纬线（虚线）
  draw.line(..arc-pts(sc.at(0), sc.at(1), 24, sr, 0, 360), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line(P(sc.at(0) - sr, sc.at(1)), P(sc.at(0) + sr, sc.at(1)), stroke: (paint: black, thickness: 1pt, dash: "dashed"))

  // ===== 顶部：八面体 =====
  let dc = (500, 128)
  // 左三角（黄）、右三角（红）、上三角（浅蓝）、下三角（绿/蓝）
  draw.line(..(P(dc.at(0), dc.at(1) - 68), P(dc.at(0) - 58, dc.at(1)), P(dc.at(0), dc.at(1) + 62)), close: true, fill: rgb(70, 160, 130), stroke: 1pt + black)
  draw.line(..(P(dc.at(0), dc.at(1) - 68), P(dc.at(0) + 58, dc.at(1)), P(dc.at(0), dc.at(1) + 62)), close: true, fill: rgb(210, 80, 70), stroke: 1pt + black)
  draw.line(..(P(dc.at(0), dc.at(1) - 68), P(dc.at(0) - 58, dc.at(1)), P(dc.at(0) + 6, dc.at(1) - 8)), close: true, fill: rgb(240, 220, 90), stroke: 1pt + black)
  draw.line(..(P(dc.at(0) + 6, dc.at(1) - 8), P(dc.at(0) + 58, dc.at(1)), P(dc.at(0), dc.at(1) + 62)), close: true, fill: rgb(140, 185, 225), stroke: 1pt + black)
  draw.line(P(dc.at(0), dc.at(1) - 68), P(dc.at(0), dc.at(1) + 62), stroke: 1pt + black)

  // ===== 顶部：展开的贴图方块 =====
  let bx = 648; let by = 62; let bw = 152; let bh = 124
  draw.rect(P(bx, by), P(bx + bw, by + bh), fill: white, stroke: 1.4pt + black)
  let cx0 = bx + bw / 2
  let cy0 = by + bh / 2
  // 四角三角色块
  draw.line(..(P(bx, by), P(cx0, by), P(bx, cy0)), close: true, fill: rgb(185, 185, 225), stroke: 1pt + black)
  draw.line(..(P(cx0, by), P(bx + bw, by), P(bx + bw, cy0)), close: true, fill: rgb(235, 185, 80), stroke: 1pt + black)
  draw.line(..(P(bx, cy0), P(cx0, by + bh), P(bx, by + bh)), close: true, fill: rgb(110, 185, 120), stroke: 1pt + black)
  draw.line(..(P(bx + bw, cy0), P(bx + bw, by + bh), P(cx0, by + bh)), close: true, fill: rgb(150, 185, 220), stroke: 1pt + black)
  // 中央菱形
  draw.line(..(P(cx0, by), P(bx + bw, cy0), P(cx0, by + bh), P(bx, cy0)), close: true, fill: rgb(235, 150, 70), stroke: 1pt + black)
  draw.line(P(cx0, by), P(cx0, by + bh), stroke: 1pt + black)
  draw.line(P(bx, cy0), P(bx + bw, cy0), stroke: 1pt + black)

  // 弯曲箭头：球 → 八面体 → 方块
  draw.line(..bez((345, 82), (405, 45), (460, 55), (520, 82)), stroke: 4pt + black,
    mark: (end: "stealth", scale: 1.1, fill: black))
  draw.line(..bez((552, 75), (620, 75), (700, 75), (725, 128)), stroke: 4pt + black,
    mark: (end: "stealth", scale: 1.1, fill: black))

  // ===== 下半：全景渲染（矢量示意近似） =====
  let rx0 = 235; let rx1 = 685; let ry0 = 208; let ry1 = 704
  // 天空渐变（深蓝紫 → 紫红）
  draw.rect(P(rx0, ry0), P(rx1, ry1), fill: gradient.linear(rgb(36, 32, 74), rgb(110, 70, 110), rgb(180, 130, 140), angle: 90deg), stroke: none)
  // 云层（半透明椭圆）
  let clouds = (
    (290, 255, 90, 24), (370, 240, 70, 20), (470, 270, 95, 26), (560, 245, 80, 22),
    (640, 285, 70, 24), (330, 320, 80, 20), (460, 340, 100, 22), (600, 345, 85, 20),
    (270, 385, 60, 16), (675, 400, 55, 16),
  )
  for c in clouds {
    draw.line(..arc-pts(c.at(0), c.at(1), c.at(2), c.at(3), 0, 360), close: true, fill: rgb(235, 225, 240).transparentize(62%), stroke: none)
  }
  // 新月
  draw.circle(P(520, 245), radius: 22, fill: rgb(245, 240, 220), stroke: none)
  draw.circle(P(530, 236), radius: 21, fill: rgb(54, 42, 86), stroke: none)
  // 地面透视（浅米色大理石）
  draw.line(..(P(rx0, 540), P(rx1, 540), P(rx1, ry1), P(rx0, ry1)), close: true, fill: rgb(232, 196, 158), stroke: none)
  // 地面石材接缝
  for k in range(1, 6) {
    let y = 540 + k * 28
    draw.line(P(rx0, y), P(rx1, y), stroke: 1pt + rgb(205, 165, 130).transparentize(30%))
  }
  draw.line(P(460, 540), P(460, ry1), stroke: 1pt + rgb(205, 165, 130).transparentize(20%))
  // 远景建筑群
  draw.rect(P(rx0, 498), P(rx1, 540), fill: rgb(196, 158, 110), stroke: none)
  // 中央神庙
  draw.line(..(P(430, 500), P(490, 500), P(470, 468), P(450, 468)), close: true, fill: rgb(214, 170, 100), stroke: 1pt + rgb(120, 90, 50))
  draw.rect(P(432, 500), P(488, 548), fill: rgb(190, 150, 95), stroke: 1pt + rgb(120, 90, 50))
  for k in range(5) {
    let x = 438 + k * 10
    draw.rect(P(x, 505), P(x + 5, 540), fill: rgb(235, 205, 150), stroke: none)
  }
  // 两侧柱廊/雕像（简化剪影）
  for (x, h) in ((360, 55), (300, 45), (560, 55), (620, 45)) {
    draw.rect(P(x, 545 - h), P(x + 14, 548), fill: rgb(210, 180, 120), stroke: 0.8pt + rgb(120, 90, 50))
  }
  // 前景圆形平台与阴影
  draw.line(..arc-pts(460, 620, 70, 22, 0, 360), close: true, fill: rgb(214, 178, 138), stroke: 1pt + rgb(150, 115, 80))
  draw.line(..(P(470, 612), P(690, 650), P(690, 672), P(470, 630)), close: true, fill: rgb(70, 60, 55).transparentize(40%), stroke: none)
})
