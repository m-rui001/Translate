// 图 23.3：Davisson–Germer 电子衍射实验（(a) 合影，(b) 极坐标角分布，(c) 装置剖面，(d) 方位角扫描曲线）
// 原图 1457×934 px；照片与装置图为灰阶/线条示意近似，极坐标图与曲线按原图标注重现。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1457
#let H = 934
#let w-cm = 15
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let g1 = rgb("#dedede")
#let g2 = rgb("#b6b6b6")
#let g3 = rgb("#8a8a8a")
#let g4 = rgb("#5a5a5a")
#let g5 = rgb("#2a2a2a")
#let red = rgb("#d62728")

#context canvas({
  // 椭圆辅助（CeTZ 0.5.3 无 draw.ellipse；以 48 边折线逼近，坐标均为 Canvas 单位）
  let ell(c, rx, ry, fill: none, stroke: none) = {
    let pts = ()
    for k in range(0, 49) {
      let t = 2 * calc.pi * k / 48
      pts.push((c.at(0) + rx * calc.cos(t), c.at(1) + ry * calc.sin(t)))
    }
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) Davisson & Germer 合影（灰阶示意） ============
  let ax0 = 44
  let ay0 = 36
  let aw = 510
  let ah = 448
  draw.rect(P(ax0 + 8, ay0 + 8), P(ax0 + aw + 8, ay0 + ah + 8), fill: rgb("#e8e8e8"), stroke: none)
  draw.rect(P(ax0, ay0), P(ax0 + aw, ay0 + ah), fill: g1, stroke: 2.5pt + rgb("#555555"))
  // 背景暗角
  ell(P(ax0 + 255, ay0 + 180), 250 * u, 180 * u, fill: g2, stroke: none)
  // 两个坐姿人物（简化西装人形）
  for (dx, hy, suit) in ((150, 135, g4), (330, 128, g4)) {
    // 西装身体
    ell(P(ax0 + dx, ay0 + 330), 105 * u, 150 * u, fill: suit, stroke: none)
    // 白衬衣与领带
    draw.line(P(ax0 + dx - 14, ay0 + 208), P(ax0 + dx + 6, ay0 + 330), stroke: 22pt + g1)
    draw.line(P(ax0 + dx + 4, ay0 + 220), P(ax0 + dx + 16, ay0 + 330), stroke: 9pt + g5)
    // 头部
    ell(P(ax0 + dx, ay0 + hy + 20), 46 * u, 58 * u, fill: g2, stroke: none)
    // 头发
    ell(P(ax0 + dx, ay0 + hy - 30), 50 * u, 24 * u, fill: g3, stroke: none)
    // 眼镜与五官
    draw.circle(P(ax0 + dx - 18, ay0 + hy + 12), radius: 11 * u, stroke: 1.4pt + g5, fill: none)
    draw.circle(P(ax0 + dx + 18, ay0 + hy + 12), radius: 11 * u, stroke: 1.4pt + g5, fill: none)
    draw.line(P(ax0 + dx - 7, ay0 + hy + 12), P(ax0 + dx + 7, ay0 + hy + 12), stroke: 1.2pt + g5)
    draw.line(P(ax0 + dx - 10, ay0 + hy + 46), P(ax0 + dx + 10, ay0 + hy + 46), stroke: 2.2pt + g5)
  }
  // 两人手持的玻璃管（斜向）
  draw.line(P(ax0 + 185, ay0 + 292), P(ax0 + 360, ay0 + 250), stroke: 26pt + g1)
  draw.line(P(ax0 + 195, ay0 + 286), P(ax0 + 350, ay0 + 246), stroke: 12pt + rgb("#e9e9e9"))
  // 手
  draw.circle(P(ax0 + 205, ay0 + 296), radius: 20 * u, fill: g2, stroke: none)
  draw.circle(P(ax0 + 340, ay0 + 262), radius: 20 * u, fill: g2, stroke: none)
  draw.content(P(ax0 + 250, ay0 + 488), text(size: 15pt)[Davisson and Germer])
  draw.content(P(ax0 + 530, ay0 + 300), text(size: 15pt)[(a)])

  // ============ (c) 装置剖面图 ============
  let cx0 = 50
  let cy0 = 570
  let cw = 520
  let ch = 320
  // 底座
  draw.line(P(cx0 + 10, cy0 + 290), P(cx0 + cw - 20, cy0 + 290), stroke: 2.2pt + black)
  draw.line(P(cx0 + 10, cy0 + 270), P(cx0 + cw - 20, cy0 + 270), stroke: 1.6pt + black)
  // 主真空室（横向长腔）
  draw.rect(P(cx0 + 70, cy0 + 100), P(cx0 + 400, cy0 + 175), stroke: 1.6pt + black, fill: none)
  // 左端电子枪 F/G
  draw.rect(P(cx0 + 10, cy0 + 110), P(cx0 + 70, cy0 + 165), stroke: 1.4pt + black, fill: none)
  draw.circle(P(cx0 + 46, cy0 + 136), radius: 10 * u, fill: g4, stroke: none)
  draw.content(P(cx0 + 64, cy0 + 96), text(size: 10pt)[G])
  draw.content(P(cx0 + 22, cy0 + 150), text(size: 10pt)[F])
  // 中央靶 T
  draw.circle(P(cx0 + 210, cy0 + 140), radius: 22 * u, fill: g3, stroke: 1.2pt + black)
  draw.content(P(cx0 + 236, cy0 + 128), text(size: 10pt)[T])
  // 下方收集器 C（大弧/扇形）
  draw.line(P(cx0 + 120, cy0 + 175), P(cx0 + 300, cy0 + 175), stroke: 1.4pt + black)
  draw.line(P(cx0 + 120, cy0 + 175), P(cx0 + 160, cy0 + 252), stroke: 1.6pt + black)
  draw.line(P(cx0 + 300, cy0 + 175), P(cx0 + 260, cy0 + 252), stroke: 1.6pt + black)
  draw.circle(P(cx0 + 210, cy0 + 218), radius: 30 * u, stroke: 1.3pt + black, fill: none)
  draw.line(P(cx0 + 210, cy0 + 175), P(cx0 + 210, cy0 + 250), stroke: 1.3pt + black)
  draw.content(P(cx0 + 222, cy0 + 206), text(size: 10pt)[C])
  // 弧形支架
  draw.line(P(cx0 + 120, cy0 + 175), P(cx0 + 100, cy0 + 240), P(cx0 + 320, cy0 + 240), P(cx0 + 300, cy0 + 175), stroke: 1.0pt + black)
  // 右侧可转动臂与探测器
  draw.line(P(cx0 + 210, cy0 + 140), P(cx0 + 450, cy0 + 190), stroke: 1.2pt + black)
  draw.line(P(cx0 + 400, cy0 + 125), P(cx0 + 470, cy0 + 125), stroke: 1.6pt + black)
  draw.rect(P(cx0 + 430, cy0 + 140), P(cx0 + 480, cy0 + 230), stroke: 1.4pt + black, fill: none)
  draw.line(P(cx0 + 450, cy0 + 175), P(cx0 + 470, cy0 + 220), stroke: 1.0pt + black)
  draw.line(P(cx0 + 470, cy0 + 150), P(cx0 + 400, cy0 + 150), stroke: 1.0pt + black)
  draw.content(P(cx0 + 340, cy0 + 150), text(size: 10pt)[S])
  draw.content(P(cx0 + 430, cy0 + 168), text(size: 10pt)[P])
  // 上方管道
  draw.line(P(cx0 + 150, cy0 + 100), P(cx0 + 150, cy0 + 40), P(cx0 + 420, cy0 + 40), stroke: 1.6pt + black)
  draw.line(P(cx0 + 160, cy0 + 100), P(cx0 + 160, cy0 + 50), P(cx0 + 420, cy0 + 50), stroke: 1.2pt + black)
  draw.line(P(cx0 + 430, cy0 + 45), P(cx0 + 460, cy0 + 45), stroke: 1.4pt + black)
  draw.line(P(cx0 + 460, cy0 + 45), P(cx0 + 460, cy0 + 36), stroke: 1.4pt + black)
  // 支柱
  draw.line(P(cx0 + 90, cy0 + 240), P(cx0 + 90, cy0 + 290), stroke: 1.6pt + black)
  draw.line(P(cx0 + 380, cy0 + 175), P(cx0 + 380, cy0 + 290), stroke: 1.6pt + black)
  // 右侧小室
  draw.rect(P(cx0 + 400, cy0 + 105), P(cx0 + 470, cy0 + 175), stroke: 1.2pt + black, fill: none)
  draw.circle(P(cx0 + 452, cy0 + 160), radius: 15 * u, stroke: 1.2pt + black, fill: none)
  draw.line(P(cx0 + 470, cy0 + 150), P(cx0 + 500, cy0 + 150), stroke: 1.2pt + black)
  draw.content(P(cx0 + 470, cy0 + 358), text(size: 15pt)[(c)])

  // ============ (b) 极坐标角分布图 ============
  let bx0 = 700
  let bx1 = 1400
  let by0 = 220
  let by1 = 570
  // 半圆极坐标（圆心在底部中央）
  let pcx = 1050
  let pcy = 500
  let pr = 245
  // 扇形区半透明边框
  draw.line(P(pcx - pr, pcy), P(pcx + pr, pcy), stroke: 1.2pt + black)
  // 外半圆弧（用折线手工逼近，避免 draw.arc 弧度方向歧义）
  let arc_pts(r, a0, a1, n) = {
    let out = ()
    for k in range(0, n + 1) {
      let a = (a0 + (a1 - a0) * k / n) * 1deg
      out.push(P(pcx + r * calc.cos(a), pcy - r * calc.sin(a)))
    }
    out
  }
  draw.line(..arc_pts(pr, 0, 180, 48), stroke: 1.3pt + black)
  // 角度射线（每 15°）
  for k in range(0, 13) {
    let ang = 180 - k * 15
    let a = ang * 1deg
    draw.line(P(pcx, pcy), P(pcx + pr * calc.cos(a), pcy - pr * calc.sin(a)), stroke: 0.7pt + black)
    draw.content(P(pcx + (pr + 26) * calc.cos(a) - 8, pcy - (pr + 26) * calc.sin(a) - 6), text(size: 7.5pt)[#calc.abs(90 - ang)])
  }
  // 同心圆弧（每 1 个 10° 刻度）
  for k in range(1, 7) {
    draw.line(..arc_pts(pr * k / 7, 0, 180, 40), stroke: 0.6pt + black)
  }
  // 45° 弧标注 CO-LATITUDE ANGLE
  draw.content(P(pcx - 170, pcy - 250), text(size: 7.5pt, rotate(38deg, reflow: true)[CO-LATITUDE ANGLE]))
  // PRIMARY BEAM 红色箭头（90°竖直）
  draw.line(P(pcx, 50), P(pcx, pcy - 18), stroke: 5pt + red)
  draw.line(P(pcx - 12, pcy - 46), P(pcx, pcy - 14), stroke: 5pt + red)
  draw.line(P(pcx + 12, pcy - 46), P(pcx, pcy - 14), stroke: 5pt + red)
  draw.content(P(pcx + 16, 150), text(size: 7.5pt, rotate(-90deg, reflow: true)[PRIMARY BEAM]))
  // 左侧衍射瓣（约 60°–75° 方位）
  let lobesL = (
    (72, 95, 260, 0.0), (92, 70, 250, 0.0),
  )
  // 用极坐标折线近似原始数据曲线
  let polar_curve = (cx, cy, pts) => {
    let out = ()
    for (ang, r) in pts {
      let a = ang * 1deg
      out.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
    }
    out
  }
  // 左瓣（小）
  let leftCurve = (
    (75, 150), (72, 205), (69, 180), (66, 150), (63, 178), (60, 120), (57, 150), (54, 100), (48, 120), (42, 80),
  )
  let leftCurve2 = leftCurve.map(p => (180 - p.at(0), p.at(1)))
  draw.line(..polar_curve(pcx, pcy, leftCurve2), stroke: 1.6pt + black)
  // 左瓣数据点与小数字
  for (ang, r, lab) in ((72, 205, "67"), (68, 180, "66"), (63, 178, "64"), (59, 150, "60"), (55, 128, "62")) {
    let a = (180 - ang) * 1deg
    draw.circle(P(pcx + r * calc.cos(a), pcy - r * calc.sin(a)), radius: 4 * u, fill: black, stroke: none)
    draw.content(P(pcx + (r + 18) * calc.cos(a) - 6, pcy - (r + 18) * calc.sin(a) - 5), text(size: 6.5pt)[#lab])
  }
  // 右瓣（大，带尖峰）
  let rightCurve = (
    (18, 100), (22, 140), (26, 180), (30, 210), (34, 150), (38, 110), (42, 175), (46, 235), (49, 170),
    (52, 120), (56, 145), (60, 95), (64, 70), (70, 60),
  )
  draw.line(..polar_curve(pcx, pcy, rightCurve), stroke: 1.6pt + black)
  for (ang, r, lab) in ((27, 180, "50"), (34, 150, "54"), (42, 190, "58"), (46, 235, "44"), (48, 210, "45"), (52, 160, "48"), (56, 130, "60")) {
    let a = ang * 1deg
    draw.circle(P(pcx + r * calc.cos(a), pcy - r * calc.sin(a)), radius: 4 * u, fill: black, stroke: none)
    draw.content(P(pcx + (r + 16) * calc.cos(a) - 6, pcy - (r + 16) * calc.sin(a) - 5), text(size: 6.5pt)[#lab])
  }
  // 底部方位标注
  draw.content(P(pcx - 235, pcy + 36), text(size: 7.5pt)[[100]  AZIMUTH])
  draw.content(P(pcx + 115, pcy + 36), text(size: 7.5pt)[[111]  AZIMUTH])
  draw.content(P(pcx - 32, pcy + 62), text(size: 7pt)[TARGET])
  draw.content(P(bx1 - 18, pcy - 28), text(size: 9.5pt)[(b)])

  // ============ (d) 方位角扫描曲线 ============
  let dx0 = 790
  let dx1 = 1380
  let dy0 = 600
  let dy1 = 840
  draw.rect(P(dx0, dy0), P(dx1, dy1), stroke: 1.8pt + black)
  // y 轴 0..8
  for v in range(0, 10, step: 2) {
    let yy = dy1 - v / 9.0 * (dy1 - dy0)
    draw.line(P(dx0, yy), P(dx1, yy), stroke: 0.5pt + rgb("#cccccc"))
    if v <= 8 {
      draw.content(P(dx0 - 22, yy - 6), text(size: 9pt)[#v])
    }
  }
  draw.content(P(dx0 - 62, (dy0 + dy1) / 2), text(size: 10pt, rotate(-90deg, reflow: true)[GALVANOMETER DEFLECTION]))
  // x 轴每 30° 一个峰
  for k in range(0, 13) {
    let xx = dx0 + k / 12 * (dx1 - dx0)
    draw.line(P(xx, dy1), P(xx, dy0), stroke: 0.5pt + rgb("#cccccc"))
    draw.content(P(xx - 8, dy1 + 16), text(size: 8.5pt)[#(k * 30)°])
  }
  // 曲线：周期多峰（30°,90°,120°,150°,210°,240°,270°,330°）
  let curve = ()
  let peaksAt = ((30, 3.6), (90, 8.2), (120, 3.2), (150, 3.8), (210, 7.0), (240, 3.8), (270, 3.9), (330, 8.1))
  for k in range(0, 360) {
    let ang = k
    let v = 0.8
    for (pa, ph) in peaksAt {
      let d = calc.min(calc.abs(ang - pa), 360 - calc.abs(ang - pa))
      v += ph * calc.exp(-calc.pow(d / 6.0, 2))
    }
    v += 0.15 * calc.sin(ang * 0.7)
    curve.push(P(dx0 + ang / 360 * (dx1 - dx0), dy1 - v / 9.0 * (dy1 - dy0)))
  }
  draw.line(..curve, stroke: 1.4pt + black)
  // 数据点
  for k in range(0, 45) {
    let ang = k * 8
    let v = 0.8
    for (pa, ph) in peaksAt {
      let d = calc.min(calc.abs(ang - pa), 360 - calc.abs(ang - pa))
      v += ph * calc.exp(-calc.pow(d / 6.0, 2))
    }
    draw.circle(P(dx0 + ang / 360 * (dx1 - dx0), dy1 - (v + 0.12 * calc.sin(k)) / 9.0 * (dy1 - dy0)), radius: 3.2 * u, fill: black, stroke: none)
  }
  draw.content(P(dx0 + 250, dy0 + 42), text(size: 11pt)[θ = 50°])
  draw.content(P(dx0 + 190, dy0 + 70), text(size: 11pt)[V̄ = 54 Volts])
  // 晶面指数标签（竖排于横轴上方）
  let labels = ("[100]", "[110]", "[111]", "[100]", "[110]", "[111]", "[100]", "[110]", "[111]", "[100]", "[110]", "[111]")
  for (k, lab) in labels.enumerate() {
    draw.content(P(dx0 + 26 + k * 46, dy1 - 78), text(size: 9pt, rotate(-90deg, reflow: true)[#lab]))
  }
  draw.content(P((dx0 + dx1) / 2, dy1 + 58), text(size: 11pt)[AZIMUTH  ANGLE])
  draw.content(P(dx1 - 30, dy1 - 20), text(size: 15pt)[(d)])
})
