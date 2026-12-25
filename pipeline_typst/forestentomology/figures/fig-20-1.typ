// 图 20.1 三类林分直径结构示意（A 异龄郁闭林、B 同龄复层林、C 疏开异龄林）
// 原图 1376×1091 px；左侧树形断面示意，右侧每公顷株数–直径曲线
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1376
#let PH = 1091
#let W = 14.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 12pt, lang: "zh", region: "cn")

// 单株针叶树（简化：树干 + 锯齿树冠）
#let fir(cx, base, h, w) = {
  let col = rgb("#111111")
  let tr = w * 0.08
  // 树干
  draw.line(P(cx - tr, base), P(cx - tr * 0.8, base - h * 0.45),
    P(cx + tr * 0.8, base - h * 0.45), P(cx + tr, base), close: true,
    fill: white, stroke: 1.2pt + col)
  // 树冠：多层锯齿三角
  let layers = 6
  for k in range(layers) {
    let yb = base - h * 0.35 - h * 0.62 * k / layers
    let yt = yb - h * 0.22
    let ww = w * (1 - 0.62 * k / layers)
    let zig = ()
    // 左半锯齿向下
    for j in range(5) {
      let t = j / 4
      zig.push((cx - ww / 2 * t + (if j == 0 { 0 } else { -ww * 0.1 }),
        yb - (yb - yt) * t * 0.8))
    }
    zig.push((cx, yt))
    for j in range(5) {
      let t = 1 - j / 4
      zig.push((cx + ww / 2 * t - (if j == 0 { 0 } else { -ww * 0.1 }),
        yb - (yb - yt) * t * 0.8))
    }
    draw.line(..zig.map(p => P(p.at(0), p.at(1))), close: true,
      fill: white, stroke: 1.2pt + col)
  }
}

// 矮灌木/幼树
#let shrub(cx, base, h, w) = {
  let pts = ()
  let n = 10
  for k in range(n + 1) {
    let x = cx - w / 2 + w * k / n
    let y = base - h * (0.5 + 0.5 * calc.sin(k * 1.7) * calc.sin(k * 0.9))
    pts.push((x, y))
  }
  pts.push((cx + w / 2, base))
  pts.push((cx - w / 2, base))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true,
    fill: white, stroke: 1.2pt + rgb("#111111"))
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 三段地面线（A/B/C）
  let bands = (0, 365, 730, 1091)
  for i in range(3) {
    let yBase = bands.at(i + 1) - 16
    draw.line(P(6, yBase), P(790, yBase), stroke: 1.6pt + rgb("#111111"))
  }

  // ===== A：异龄郁闭林（上部 0–350）=====
  draw.content(P(8, 14), anchor: "north", text(size: 22pt, weight: "bold")[A])
  let A = (
    (70, 330, 300, 130), (125, 330, 260, 110), (175, 330, 315, 140), (235, 330, 230, 100),
    (285, 330, 320, 140), (345, 330, 270, 120), (390, 330, 200, 90), (425, 330, 300, 130),
    (480, 330, 260, 115), (525, 330, 210, 95), (565, 330, 290, 125), (620, 330, 240, 105),
    (660, 330, 200, 90), (700, 330, 320, 140), (755, 330, 255, 112),
  )
  for (x, b, h, w) in A { fir(x, b, h * 0.9, w * 0.55) }
  // 林下小树苗（细短树冠）
  for x in (250, 265, 455, 470, 540, 555, 675, 690) {
    fir(x, 330, 90, 26)
  }
  // A 右侧曲线（钟形）
  let x0 = 890
  draw.line(P(x0, 40), P(x0, 320), stroke: 1.5pt + rgb("#111111"))
  draw.line(P(x0, 320), P(1340, 320), stroke: 1.5pt + rgb("#111111"))
  let cA = ()
  for k in range(61) {
    let t = k / 60
    let xx = x0 + 20 + 400 * t
    let yy = 320 - 250 * calc.exp(-((t - 0.5) * 2.6) * ((t - 0.5) * 2.6))
    cA.push(P(xx, yy))
  }
  draw.line(..cA, stroke: 2.4pt + rgb("#111111"))

  // ===== B：同龄复层林（350–730）=====
  draw.content(P(8, 380), anchor: "north", text(size: 22pt, weight: "bold")[B])
  let B = (
    (70, 700, 260, 115), (175, 700, 300, 130), (290, 700, 265, 115),
    (420, 700, 320, 140), (520, 700, 245, 105), (610, 700, 285, 125), (710, 700, 250, 110),
  )
  for (x, b, h, w) in B { fir(x, b, h * 0.8, w * 0.55) }
  // 林下密集幼树群
  for (x, h) in ((55, 55), (95, 45), (125, 60), (145, 40), (160, 70), (195, 50),
    (225, 60), (245, 45), (270, 65), (310, 50), (330, 55), (345, 70), (375, 50),
    (395, 60), (430, 45), (450, 70), (465, 65), (490, 45), (510, 60), (540, 50),
    (560, 65), (580, 45), (600, 60), (635, 55), (665, 60), (690, 50), (730, 65), (760, 50)) {
    fir(x, 700, h, 24)
  }
  // B 曲线（双峰：左侧尖峰 + 右侧低宽峰）
  draw.line(P(x0, 380), P(x0, 700), stroke: 1.5pt + rgb("#111111"))
  draw.line(P(x0, 700), P(1340, 700), stroke: 1.5pt + rgb("#111111"))
  let cB = ()
  for k in range(81) {
    let t = k / 80
    let xx = x0 + 10 + 430 * t
    let p1 = 0.92 * calc.exp(-((t - 0.10) * 7.5) * ((t - 0.10) * 7.5))
    let p2 = 0.28 * calc.exp(-((t - 0.72) * 3.0) * ((t - 0.72) * 3.0))
    let yy = 700 - 290 * calc.max(p1, p2, 0.02)
    cB.push(P(xx, yy))
  }
  draw.line(..cB, stroke: 2.4pt + rgb("#111111"))

  // ===== C：疏开异龄林（730–1091）=====
  draw.content(P(8, 745), anchor: "north", text(size: 22pt, weight: "bold")[C])
  let C = (
    (90, 1065, 390, 170), (180, 1065, 280, 120), (300, 1065, 360, 155),
    (390, 1065, 260, 115), (490, 1065, 300, 130), (600, 1065, 250, 110),
    (690, 1065, 400, 175), (750, 1065, 210, 95),
  )
  for (x, b, h, w) in C { fir(x, b, h * 0.9, w * 0.55) }
  // 灌木
  for (x, w, h) in ((40, 65, 60), (140, 75, 70), (230, 60, 55), (335, 70, 60),
    (440, 85, 75), (545, 70, 60), (640, 65, 55), (720, 60, 50)) {
    shrub(x, 1065, h, w)
  }
  // C 曲线（指数衰减）
  draw.line(P(x0, 750), P(x0, 1066), stroke: 1.5pt + rgb("#111111"))
  draw.line(P(x0, 1066), P(1340, 1066), stroke: 1.5pt + rgb("#111111"))
  let cC = ()
  for k in range(80) {
    let t = k / 79
    let xx = x0 + 8 + 430 * t
    let yy = 1066 - 290 * (calc.exp(-t * 6.0) * 0.95 + 0.03)
    cC.push(P(xx, yy))
  }
  draw.line(..cC, stroke: 2.4pt + rgb("#111111"))

  // 轴标题
  draw.content(P(868, 560), anchor: "center",
    text(size: 21pt)[#rotate(-90deg, reflow: true)[每公顷株数]])
  draw.content(P(867, 960), anchor: "center",
    text(size: 21pt)[#rotate(-90deg, reflow: true)[数量]])
  draw.content(P(1125, 1084), anchor: "south", text(size: 21pt)[直径])
})
