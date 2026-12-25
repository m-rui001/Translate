// 图 2.6 枪式电容传声器：(左) 外观示意；(右上) 极坐标指向性图（125–16000 Hz）；(右下) 0°/90° 频率响应曲线
#set page(width: 14cm, height: 8.70cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1140
#let H = 708
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：话筒外观示意 =====
  // 机身（倾斜圆柱）
  let ang = 22deg
  let cx = 150
  let cy = 360
  // 用多边形近似旋转矩形
  let rot(x, y) = (cx + x * calc.cos(ang) - y * calc.sin(ang), cy + x * calc.sin(ang) + y * calc.cos(ang))
  let body = ()
  for (x, y) in ((-400, -22), (180, -22), (180, 22), (-400, 22)) {
    let (rx, ry) = rot(x, y)
    body.push(P(rx, ry))
  }
  draw.line(..body, close: true, fill: rgb("#3a3a3a"), stroke: 1.2pt + ink)
  // 拾音头（顶部网状）
  let head = ()
  for (x, y) in ((180, -26), (245, -26), (245, 26), (180, 26)) {
    let (rx, ry) = rot(x, y)
    head.push(P(rx, ry))
  }
  draw.line(..head, close: true, fill: rgb("#4a4a4a"), stroke: 1.2pt + ink)
  // 网纹
  for k in range(0, 12) {
    let (x1, y1) = rot(190 + k * 4.5, -24)
    let (x2, y2) = rot(190 + k * 4.5, 24)
    draw.line(P(x1, y1), P(x2, y2), stroke: 0.5pt + luma(110))
  }
  // 机身上的开关/标识块
  for k in range(0, 3) {
    let (rx, ry) = rot(-90 + k * 34, -14)
    draw.rect(P(rx - 8, ry - 5), P(rx + 8, ry + 5), fill: rgb("#b0b0b0"), stroke: 0.5pt + ink)
  }
  // 尾部电缆
  let (bx, by) = rot(-400, 0)
  draw.line(..(P(bx, by), P(bx - 26, by + 44), P(bx - 12, by + 92)), stroke: 4pt + rgb("#2a2a2a"))

  // ===== 右上：极坐标指向性 =====
  let px = 690
  let py = 210
  let R = 170
  // 半圆网格（左右两半分开画：左边 0-180，右边 0-180）
  for side in (-1, 1) {
    // 同心圆
    for db in (5, 10, 15, 20, 25) {
      let r = R * db / 25
      let pts = ()
      for i in range(0, 73) {
        let a = (-90 + i * 2.5) * 1deg
        pts.push(P(px + side * r * calc.cos(a), py - r * calc.sin(a)))
      }
      draw.line(..pts, stroke: 0.3pt + luma(190))
    }
    // 角度线
    for deg in (0, 30, 60, 90, 120, 150, 180) {
      let a = deg * 1deg
      let x = px + side * R * calc.sin(a)
      let y = py - R * calc.cos(a)
      draw.line(P(px, py), P(x, y), stroke: 0.3pt + luma(200))
      if calc.rem(deg, 30) == 0 {
        draw.content(P(px + side * (R + 22) * calc.sin(a), py - (R + 12) * calc.cos(a) - 4), anchor: "center", text(size: 6.6pt, fill: luma(80))[#deg°])
      }
    }
    // 外框
    let outer = ()
    for i in range(0, 73) {
      let a = (-90 + i * 2.5) * 1deg
      outer.push(P(px + side * R * calc.cos(a), py - R * calc.sin(a)))
    }
    draw.line(..outer, stroke: 0.7pt + ink)
  }
  // 中心 dB 文字
  draw.content(P(px, py - 4), anchor: "center", text(size: 7pt, fill: ink)[dB])
  // 指向性曲线：用极坐标 r(θ) 表示衰减 dB（0 dB = 外圈, 25 dB = 圆心）
  // 左半：低频近似全向（宽）；右半：高频窄（超心形+后瓣）
  let dircurve(side, freq, col, dash) = {
    // rdb(θ): 0 dB 在正前方，后向衰减随频率增大
    let pts = ()
    for i in range(0, 181) {
      let deg = i
      let a = deg * 1deg
      // 主瓣宽度随 freq 提高变窄；后瓣约 -10~-18 dB
      let f = freq
      let w = 90 - 55 * calc.min(1.0, calc.log(f, base: 10) / 4)
      let db = 25 * calc.exp(-calc.pow(calc.abs(deg) / w, 1.8))
      let back = 8 * calc.exp(-((deg - 180) / 33) * ((deg - 180) / 33))
      let v = calc.min(25, db + back * (if f > 2000 { 1.0 } else { 0.4 }))
      let r = R * (1 - v / 25)
      pts.push(P(px + side * r * calc.sin(a), py - r * calc.cos(a)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 1.1pt, dash: dash))
  }
  // 左半频率 125/250/500/1000
  dircurve(-1, 125, luma(60), (1.5pt, 1.5pt))
  dircurve(-1, 250, luma(60), (4pt, 2pt))
  dircurve(-1, 500, luma(60), (5pt, 1.5pt, 1.5pt, 1.5pt))
  dircurve(-1, 1000, luma(60), none)
  // 右半频率 2000/4000/8000/16000
  dircurve(1, 2000, luma(60), none)
  dircurve(1, 4000, luma(60), (5pt, 1.5pt, 1.5pt, 1.5pt))
  dircurve(1, 8000, luma(60), (4pt, 2pt))
  dircurve(1, 16000, luma(60), (1.5pt, 1.5pt))
  // 图例（极图下方左右）
  let leg = ((480, 490, "125 Hz", (1.5pt, 1.5pt)), (480, 508, "250 Hz", (4pt, 2pt)), (480, 526, "500 Hz", (5pt, 1.5pt, 1.5pt, 1.5pt)), (480, 544, "1000 Hz", none), (950, 490, "2000 Hz", none), (950, 508, "4000 Hz", (5pt, 1.5pt, 1.5pt, 1.5pt)), (950, 526, "8000 Hz", (4pt, 2pt)), (950, 544, "16000 Hz", (1.5pt, 1.5pt)))
  for (lx, ly, lab, dash) in leg {
    draw.line(P(lx, ly), P(lx + 30, ly), stroke: (paint: luma(50), thickness: 1.0pt, dash: dash))
    draw.content(P(lx + 36, ly), anchor: "west", text(size: 7pt, fill: ink)[#lab])
  }

  // ===== 右下：频率响应 =====
  let fx0 = 430
  let fx1 = 1080
  let fy0 = 390
  let fy1 = 650
  // x 20–20000 Hz 对数；y -60..-10 dBV
  let fxx(f) = fx0 + (calc.log(f, base: 10) - calc.log(20, base: 10)) / (calc.log(20000, base: 10) - calc.log(20, base: 10)) * (fx1 - fx0)
  let fyy(v) = fy1 - (v + 60) / 50 * (fy1 - fy0)
  for v in range(0, 6).map(i => -60 + i * 10) {
    draw.line(P(fx0, fyy(v)), P(fx1, fyy(v)), stroke: 0.28pt + luma(215))
    draw.content(P(fx0 - 6, fyy(v)), anchor: "east", text(size: 7pt, fill: ink)[#v])
  }
  for f in (20, 50, 100, 200, 500, 1000, 2000, 5000, 10000, 20000) {
    draw.line(P(fxx(f), fy0), P(fxx(f), fy1), stroke: 0.28pt + luma(215))
    draw.content(P(fxx(f), fy1 + 12), anchor: "center", text(size: 6.6pt, fill: ink)[#f])
  }
  draw.line(P(fx0, fy0), P(fx0, fy1), stroke: 0.8pt + ink)
  draw.line(P(fx0, fy1), P(fx1, fy1), stroke: 0.8pt + ink)
  draw.content(P(fx0 - 40, fy0 + 14), anchor: "center", text(size: 7.6pt, fill: ink)[dBV])
  // 0° 曲线（实线）
  let c0 = ((40, -36), (80, -33), (150, -30), (300, -27.5), (600, -26.5), (1200, -26.5), (2500, -26.5), (5000, -25), (8000, -23), (12000, -26), (18000, -34), (20000, -38))
  // 90° 曲线（虚线）
  let c9 = ((40, -49), (80, -46), (150, -43), (300, -40), (600, -38), (1200, -37), (2500, -38), (4000, -44), (6000, -45), (8000, -43), (12000, -50), (18000, -55), (20000, -57))
  let toR(pts) = pts.map(((f, v)) => P(fxx(f), fyy(v)))
  draw.line(..toR(c0), stroke: 1.3pt + ink)
  draw.line(..toR(c9), stroke: (paint: ink, thickness: 1.1pt, dash: (5pt, 3pt)))
  // 图例
  draw.line(P(940, 336), P(986, 336), stroke: 1.3pt + ink)
  draw.content(P(992, 336), anchor: "west", text(size: 7.2pt, fill: ink)[0°])
  draw.line(P(1040, 336), P(1086, 336), stroke: (paint: ink, thickness: 1.1pt, dash: (5pt, 3pt)))
  draw.content(P(1092, 336), anchor: "west", text(size: 7.2pt, fill: ink)[90°])
})
