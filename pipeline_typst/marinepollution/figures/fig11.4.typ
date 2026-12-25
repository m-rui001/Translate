// =====================================================================
// 图 11.4 —— 南极大陆为中心三大洋盆的人为 CO2 浓度断面（μmol kg⁻¹）
// 原图：figures/fig11.4.jpg（1361×662 px，书内中文版）
// 中央极地投影地图 + 太平洋、大西洋、印度洋三条倾斜断面（深蓝底、
// 表层红/橙/黄/青高值带、白色陆架/海底掩膜）+ 0–80 色标。
// 断面为观测栅格图，此处用矢量色带与掩膜作定性重绘。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let px-w = 1361
#let px-h = 662
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-deep = rgb("#1b2a6b")
#let c-ink = rgb("#1b1b1b")

// 色标：0（深蓝）→ 80（深红）
#let ramp(t) = {
  if t < 0.15 { rgb("#1b2a6b") }
  else if t < 0.30 { rgb("#2a5fb0") }
  else if t < 0.42 { rgb("#4fb3d9") }
  else if t < 0.55 { rgb("#a8d8c8") }
  else if t < 0.68 { rgb("#f6f0b0") }
  else if t < 0.80 { rgb("#f2b04a") }
  else if t < 0.92 { rgb("#e0552d") }
  else { rgb("#b01f1f") }
}

// 旋转矩形/多边形辅助
#let rotpt(cx, cy, dx, dy, ang) = {
  let a = ang
  (cx + dx * calc.cos(a) - dy * calc.sin(a), cy + dx * calc.sin(a) + dy * calc.cos(a))
}

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ==================== 太平洋断面（左侧水平） ====================
  // 矩形 x 0..458，y 243..412；表层高值带 + 深蓝主体
  draw.rect(P(0, 243), P(458, 412), fill: c-deep, stroke: (paint: rgb("#777777"), thickness: 0.8pt))
  // 顶部高值带（红→橙→青→蓝）
  for i in range(46) {
    let xa = i * 10
    let w = 10
    let h = 14 + 12 * calc.sin(i * 0.55) + 8 * calc.sin(i * 0.21)
    draw.rect(P(xa, 243), P(xa + w, 243 + h), fill: ramp(0.4 + 0.45 * calc.sin(i * 0.33 + 1.0)))
  }
  // 表层白色/浅色区块与海底掩膜
  draw.line(P(0, 243), P(30, 243), P(18, 270), P(0, 285), close: true, fill: rgb("#e8e8e8"), stroke: none)
  draw.line(P(420, 243), P(458, 243), P(458, 300), P(444, 280), close: true, fill: rgb("#e8e8e8"), stroke: none)
  draw.line(P(160, 243), P(230, 243), P(225, 252), P(170, 252), close: true, fill: rgb("#f6b8b0"), stroke: none)
  // 深度与纬度标签
  for (yy, lab) in ((305, "1000"), (350, "2000"), (395, "3000")) {
    draw.content(P(38, yy), anchor: "center", text(size: 8pt, fill: rgb("#dddddd"))[#lab])
  }
  for (xx, lab) in ((70, "40°N"), (150, "20°N"), (235, "0°"), (320, "20°S"), (405, "40°S")) {
    draw.content(P(xx, 435), anchor: "center", text(size: 8.5pt, fill: rgb("#222222"))[#lab])
  }
  draw.content(P(285, 236), anchor: "center", text(size: 9.5pt, fill: c-ink)[太平洋横断面(150°-154°W)])

  // ==================== 中央极地投影地图 ====================
  draw.line(..(0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12).map(i => {
    let a = 2 * calc.pi * i / 12
    P(672 + 218 * calc.cos(a), 247 + 100 * calc.sin(a))
  }), close: true, fill: rgb("#e6e6e6"), stroke: (paint: c-ink, thickness: 1.2pt))
  // 放射状经线
  for i in range(24) {
    let a = 2 * calc.pi * i / 24
    draw.line(P(668, 247), P(668 + 210 * calc.cos(a), 247 + 96 * calc.sin(a)),
      stroke: (paint: rgb("#777777"), thickness: 0.5pt))
  }
  // 南极大陆（灰色块）
  let ant = (
    (597, 195), (642, 165), (690, 168), (722, 190), (752, 214), (760, 240),
    (738, 266), (710, 286), (680, 300), (648, 296), (615, 280), (596, 252),
    (585, 222),
  )
  draw.line(..ant.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#7a7a7a"),
    stroke: (paint: rgb("#444444"), thickness: 1.0pt))
  draw.circle(P(668, 247), radius: L(14), fill: rgb("#3a3a3a"), stroke: none)
  // 外侧大圆（投影边界弧）
  draw.line(..(0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11).map(i => {
    let a = 2 * calc.pi * i / 12
    P(655 + 190 * calc.cos(a), 360 + 130 * calc.sin(a))
  }), close: true, fill: none, stroke: (paint: c-ink, thickness: 1.0pt))

  // ==================== 大西洋断面（右上，倾斜） ====================
  // 倾斜四边形：长约 450，厚约 150，角度 -25°
  let angA = -25deg
  let A(cx, cy) = rotpt(1115, 150, cx, cy, angA)
  let ptsA = (A(-225, -70), A(225, -70), A(225, 80), A(-225, 80))
  draw.line(..ptsA.map(p => P(p.at(0), p.at(1))), close: true, fill: c-deep,
    stroke: (paint: rgb("#777777"), thickness: 0.8pt))
  for i in range(42) {
    let dx = -220 + i * 10.5
    let (x1, y1) = A(dx, -70)
    let (x2, y2) = A(dx + 10, -70)
    let (x3, y3) = A(dx + 10, -70 + 22 + 10 * calc.sin(i * 0.5))
    let (x4, y4) = A(dx, -70 + 22 + 10 * calc.sin(i * 0.5))
    draw.line(P(x1, y1), P(x2, y2), P(x3, y3), P(x4, y4), close: true,
      fill: ramp(0.45 + 0.42 * calc.sin(i * 0.35 + 0.7)), stroke: none)
  }
  // 大西洋断面白色掩膜
  draw.line(P(A(70, -70).at(0), A(70, -70).at(1)), P(A(95, -70).at(0), A(95, -70).at(1)),
    P(A(95, 80).at(0), A(95, 80).at(1)), P(A(70, 80).at(0), A(70, 80).at(1)),
    close: true, fill: white, stroke: none)
  // 深度标签与纬度标签
  for (idx, lab) in ((0, "1000"), (1, "2000"), (2, "3000")) {
    let p = A(200, -45 + idx * 35)
    draw.content(P(p.at(0), p.at(1)), anchor: "center", text(size: 8pt, fill: rgb("#dddddd"))[#lab])
  }
  for (idx, lab) in ((0, "40°N"), (1, "20°N"), (2, "0°"), (3, "20°S"), (4, "40°S")) {
    let p = A(-170 + idx * 80, 96)
    draw.content(P(p.at(0), p.at(1)), anchor: "center", text(size: 8pt, fill: rgb("#222222"))[#lab])
  }
  draw.content(P(1040, 112), anchor: "center", text(size: 9.5pt, fill: c-ink)[大西洋横断面(20°-36W)])

  // ==================== 印度洋断面（右下，倾斜） ====================
  let angI = 38deg
  let B(cx, cy) = rotpt(1040, 480, cx, cy, angI)
  let ptsB = (B(-145, -75), B(145, -75), B(145, 70), B(-145, 70))
  draw.line(..ptsB.map(p => P(p.at(0), p.at(1))), close: true, fill: c-deep,
    stroke: (paint: rgb("#777777"), thickness: 0.8pt))
  for i in range(28) {
    let dx = -142 + i * 10.4
    let (x1, y1) = B(dx, -75)
    let (x2, y2) = B(dx + 10, -75)
    let (x3, y3) = B(dx + 10, -75 + 20 + 9 * calc.sin(i * 0.55))
    let (x4, y4) = B(dx, -75 + 20 + 9 * calc.sin(i * 0.55))
    draw.line(P(x1, y1), P(x2, y2), P(x3, y3), P(x4, y4), close: true,
      fill: ramp(0.42 + 0.38 * calc.sin(i * 0.4 + 2.0)), stroke: none)
  }
  for (idx, lab) in ((0, "1000"), (1, "2000"), (2, "3000")) {
    let p = B(115, -40 + idx * 35)
    draw.content(P(p.at(0), p.at(1)), anchor: "center", text(size: 8pt, fill: rgb("#dddddd"))[#lab])
  }
  for (idx, lab) in ((0, "40°S"), (1, "20°S"), (2, "0°"), (3, "20°N")) {
    let p = B(-100 + idx * 70, 84)
    draw.content(P(p.at(0), p.at(1)), anchor: "center", text(size: 8pt, fill: rgb("#222222"))[#lab])
  }
  draw.content(P(1000, 392), anchor: "center", text(size: 9.5pt, fill: c-ink)[印度横断面(82°-95°E)])

  // ==================== 色标 ====================
  for i in range(61) {
    let t = 1 - i / 60
    let ya = 392 + i * 2.5
    draw.rect(P(521, ya), P(547, ya + 2.6), fill: ramp(t), stroke: none)
  }
  for i in range(9) {
    let v = i * 10
    let yy = 545 - v / 80 * 148
    draw.line(P(514, yy), P(521, yy), stroke: (paint: c-ink, thickness: 0.9pt))
    draw.content(P(508, yy), anchor: "east", text(size: 7pt, fill: c-ink)[#v])
  }
  draw.content(P(610, 406), anchor: "center", text(size: 9pt, fill: c-ink)[人为二氧化碳])
  draw.content(P(610, 430), anchor: "center", text(size: 9pt, fill: c-ink)[(μmol kg⁻¹)])
})
