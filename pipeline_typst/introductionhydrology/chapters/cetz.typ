// CeTZ 重绘示意图（中文标注）
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1f2a33")
#let blue = rgb("#2f6f9e")
#let sky = rgb("#dcebf4")
#let land = rgb("#8fb36b")
#let sand = rgb("#d8c49a")
#let gray = rgb("#8b98a3")

// 图 3.2 水的相变
#let fig-phase() = canvas({
  import draw: *
  let box(w, h, x, y, t) = {
    rect((x - w/2, y - h/2), (x + w/2, y + h/2), fill: rgb("#eaf1f5"), stroke: 1pt + blue, radius: 3pt)
    content((x, y), [#text(size: 9pt, fill: ink)[#t]])
  }
  box(2.0, 0.9, -2.7, 0.0, [冰])
  box(2.0, 0.9, 0.0, 0.0, [液态水])
  box(2.0, 0.9, 2.7, 0.0, [水汽])
  // 冰 ↔ 液态水
  line((-1.65, 0.28), (-1.05, 0.28), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((-1.05, -0.28), (-1.65, -0.28), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((-1.35, 0.56), [#text(size: 7.5pt)[凝固]])
  content((-1.35, -0.58), [#text(size: 7.5pt)[融化]])
  // 液态水 ↔ 水汽
  line((1.05, 0.28), (1.65, 0.28), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((1.65, -0.28), (1.05, -0.28), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((1.35, 0.56), [#text(size: 7.5pt)[蒸发]])
  content((1.35, -0.58), [#text(size: 7.5pt)[凝结]])
  // 冰 ↔ 水汽（上方弧线箭头）
  line((-2.7, 0.5), (-2.7, 1.05), (-1.9, 1.25), (-0.8, 1.05), (0.0, 1.05), (1.1, 1.05), (2.2, 1.25), (2.7, 1.05), (2.7, 0.5),
       stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((2.7, -0.5), (2.7, -1.05), (1.9, -1.25), (0.9, -1.05), (0.0, -1.05), (-1.1, -1.05), (-2.2, -1.25), (-2.7, -1.05), (-2.7, -0.5),
       stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((-1.45, 1.52), [#text(size: 7.5pt)[升华]])
  content((-1.45, -1.52), [#text(size: 7.5pt)[凝华（凝霜）]])
  rect((-3.6, -1.85), (3.6, 1.80), stroke: none)
}, length: 1cm)

// 图 3.12 浅水波与深水波
#let fig-waves() = canvas({
  import draw: *
  let wave(x0, x1, y0, amp, k, phase) = {
    let n = 40
    let pts = range(0, n + 1).map(i => {
      let x = x0 + (x1 - x0) * i / n
      (x, y0 + amp * calc.sin(k * i + phase))
    })
    line(..pts, stroke: 1.1pt + ink)
  }
  // 左：浅水波
  line((0.0, -0.2), (4.7, -0.2), (4.7, 2.15), (0.0, 2.15), close: true, stroke: none)
  line((0.0, -0.55), (4.7, -0.55), stroke: 2.4pt + gray)
  line((0.0, 1.55), (4.7, 1.55), stroke: 0.5pt + luma(170))
  wave(0.0, 4.7, 1.90, 0.16, 1.85, 0.0)
  // 轨道椭圆（随深度变扁）
  for (cx, ry, rx) in ((0.95, 0.30, 0.26), (2.35, 0.30, 0.26), (3.75, 0.30, 0.26)) {
    circle((cx, 1.38), radius: (rx, ry), stroke: 0.7pt + blue)
    circle((cx, 0.90), radius: (rx, 0.14), stroke: 0.7pt + blue)
    circle((cx, 0.42), radius: (rx, 0.06), stroke: 0.7pt + blue)
  }
  for cx in (0.95, 2.35, 3.75) {
    line((cx - 0.42, 1.38), (cx + 0.42, 1.38), stroke: 0.55pt + ink, mark: (end: (symbol: ">", fill: ink)))
    line((cx, 0.05), (cx, -0.35), stroke: 0.55pt + ink, mark: (end: (symbol: ">", fill: ink)))
  }
  content((2.35, 2.42), [#text(size: 8.5pt, weight: "bold")[浅水波（长波）]])
  // 右：深水波
  line((5.3, -0.55), (9.8, -0.55), (9.8, 2.15), (5.3, 2.15), close: true, stroke: none)
  wave(5.3, 9.8, 1.90, 0.16, 1.85, 0.0)
  for (cx, yy) in ((6.1, 1.40), (7.35, 1.40), (8.6, 1.40)) {
    for (dy, r) in ((0.0, 0.24), (-0.48, 0.19), (-0.86, 0.12), (-1.15, 0.07)) {
      circle((cx, yy + dy), radius: r, stroke: 0.6pt + blue)
    }
    line((cx - 0.36, yy), (cx + 0.36, yy), stroke: 0.5pt + ink, mark: (end: (symbol: ">", fill: ink)))
  }
  content((7.55, -0.28), [#text(size: 8pt)[向更深水层]])
  content((7.55, 2.42), [#text(size: 8.5pt, weight: "bold")[深水波（短波）]])
  // 波传播方向
  line((0.1, 2.88), (0.95, 2.88), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((1.05, 2.88), [#text(size: 8pt)[波传播方向]], anchor: "west")
  rect((-0.15, -0.8), (9.9, 3.15), stroke: none)
}, length: 1cm)

// 图 5.6 湖泊垂向热量输送
#let fig-heat() = canvas({
  import draw: *
  rect((0.0, 0.0), (8.6, 7.6), stroke: none)
  // 湖面与水柱
  line((0.6, 6.2), (5.6, 6.2), stroke: 1.1pt + blue)
  content((5.75, 6.2), [#text(size: 8pt)[湖面]], anchor: "west")
  // 温度轴
  line((0.9, 0.6), (0.9, 6.2), stroke: 0.9pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((0.65, 0.55), [#text(size: 8pt)[深度]], anchor: "north-east")
  line((0.9, 6.2), (5.4, 6.2), stroke: 0.9pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((1.65, 6.38), [#text(size: 8pt)[温度]], anchor: "south")
  // 温度剖面
  let prof = ((4.6, 6.05), (4.35, 5.55), (4.05, 4.95), (3.6, 4.35), (3.0, 3.75), (2.25, 3.1), (1.55, 2.3), (1.25, 1.4), (1.2, 0.75))
  line(..prof, stroke: 1.15pt + ink)
  content((2.55, 2.15), [#text(size: 7.5pt)[温度剖面]], anchor: "east")
  // 太阳与辐射
  circle((7.6, 7.05), radius: 0.28, fill: rgb("#f4a340"), stroke: none)
  line((7.35, 6.75), (5.35, 6.05), stroke: 0.75pt + rgb("#e08a2e"), mark: (end: (symbol: ">", fill: rgb("#e08a2e"))))
  content((6.5, 6.75), [#text(size: 7.5pt, fill: rgb("#b96a14"))[太阳辐射]])
  // 湖气热交换
  line((2.0, 7.15), (2.0, 6.45), stroke: 2.2pt + rgb("#5b94bd"), mark: (end: (symbol: ">", fill: rgb("#5b94bd"))))
  line((2.0, 6.45), (2.0, 7.1), stroke: 2.2pt + rgb("#5b94bd"), mark: (end: (symbol: ">", fill: rgb("#5b94bd"))))
  content((2.25, 7.08), [#text(size: 7.5pt)[湖—气热交换]], anchor: "west")
  // 混合循环
  circle((2.35, 5.65), radius: 0.30, stroke: 1.6pt + rgb("#5b94bd"))
  line((2.15, 5.48), (2.25, 5.78), stroke: 0.8pt + rgb("#5b94bd"), mark: (end: (symbol: ">", fill: rgb("#5b94bd"))))
  line((2.55, 5.82), (2.45, 5.52), stroke: 0.8pt + rgb("#5b94bd"), mark: (end: (symbol: ">", fill: rgb("#5b94bd"))))
  content((2.35, 5.1), [#text(size: 7.5pt)[混合]], anchor: "north")
  // 分层标注
  line((5.9, 6.2), (5.9, 5.25), stroke: 0.7pt + blue, mark: (both: (symbol: ">", fill: blue)))
  content((6.05, 5.72), [#text(size: 8pt)[表层（上层）]], anchor: "west")
  line((5.9, 5.15), (5.9, 4.15), stroke: 0.7pt + blue, mark: (both: (symbol: ">", fill: blue)))
  content((6.05, 4.65), [#text(size: 8pt)[温跃层]], anchor: "west")
  line((5.9, 4.05), (5.9, 0.9), stroke: 0.7pt + blue, mark: (both: (symbol: ">", fill: blue)))
  content((6.05, 2.45), [#text(size: 8pt)[下层（滞水层）]], anchor: "west")
}, length: 1cm)

// 图 5.15 水面光的反射、折射、散射与吸收
#let fig-light() = canvas({
  import draw: *
  rect((0.0, 0.0), (6.2, 2.2), fill: rgb("#dcecf5"), stroke: none)
  line((0.0, 2.2), (6.2, 2.2), stroke: 1pt + blue)
  content((5.7, 2.45), [#text(size: 8pt)[水面]])
  line((0.0, 0.0), (6.2, 0.0), stroke: 0.6pt + luma(150))
  // 法线
  line((3.0, 0.4), (3.0, 4.0), stroke: 0.5pt + luma(140), dash: "dashed")
  content((3.15, 3.85), [#text(size: 7.5pt)[法线]], anchor: "west")
  // 入射
  line((1.2, 3.8), (3.0, 2.2), stroke: 1pt + rgb("#e08a2e"), mark: (end: (symbol: ">", fill: rgb("#e08a2e"))))
  content((1.9, 3.25), [#text(size: 8pt)[入射光]], anchor: "east")
  // 反射
  line((3.0, 2.2), (4.8, 3.8), stroke: 1pt + rgb("#e08a2e"), mark: (end: (symbol: ">", fill: rgb("#e08a2e"))))
  content((4.0, 3.3), [#text(size: 8pt)[反射]], anchor: "west")
  // 折射
  line((3.0, 2.2), (2.1, 0.3), stroke: 1pt + rgb("#e08a2e"), mark: (end: (symbol: ">", fill: rgb("#e08a2e"))))
  content((1.55, 1.1), [#text(size: 8pt)[折射]], anchor: "east")
  // 散射
  for (x, y) in ((3.9, 1.7), (4.5, 0.85), (3.45, 0.55), (5.1, 1.45)) {
    circle((x, y), radius: 0.06, fill: rgb("#7a6a4f"), stroke: none)
  }
  for (x, y, dx, dy) in ((3.9, 1.7, 0.55, 0.15), (4.5, 0.85, 0.45, -0.22), (3.45, 0.55, -0.35, -0.15), (5.1, 1.45, 0.35, 0.20)) {
    line((x, y), (x + dx, y + dy), stroke: 0.6pt + rgb("#7a6a4f"), mark: (end: (symbol: ">", fill: rgb("#7a6a4f"))))
  }
  content((4.95, 0.55), [#text(size: 8pt)[散射]])
  // 吸收
  line((2.35, 0.85), (2.6, 0.55), stroke: 0.6pt + rgb("#e08a2e"), mark: (end: (symbol: ">", fill: rgb("#e08a2e"))))
  content((2.75, 0.35), [#text(size: 8pt)[吸收]], anchor: "west")
  content((0.35, 1.45), [#text(size: 8pt)[水体]], anchor: "west")
  rect((0.0, 0.0), (6.3, 4.05), stroke: none)
}, length: 1cm)

// 图 7.2 土壤水带与含水量剖面
#let fig-soilzones() = canvas({
  import draw: *
  // 左侧土壤柱
  rect((0.0, 0.0), (3.2, 6.0), fill: rgb("#eadfc8"), stroke: 0.8pt + ink)
  rect((0.0, 4.1), (3.2, 6.0), fill: rgb("#c9b28f"), stroke: none)
  rect((0.0, 2.5), (3.2, 4.1), fill: rgb("#dfd0b2"), stroke: none)
  rect((0.0, 1.35), (3.2, 2.5), fill: rgb("#b9cfe0"), stroke: none)
  rect((0.0, 0.0), (3.2, 1.35), fill: rgb("#8fbfe0"), stroke: none)
  line((0.0, 1.35), (3.2, 1.35), stroke: 0.8pt + blue, dash: "dashed")
  for i in range(0, 14) {
    let x = 0.25 + i * 0.21
    line((x, 0.55), (x + 0.12, 0.75), stroke: 0.45pt + blue)
  }
  content((1.6, 5.35), [#text(size: 8pt)[根带]])
  content((1.6, 3.55), [#text(size: 8pt)[中间带]])
  content((1.6, 1.95), [#text(size: 8pt)[毛细带]])
  content((1.6, 0.68), [#text(size: 8pt)[地下水带]])
  content((3.25, 1.35), [#text(size: 7.5pt)[地下水面]], anchor: "west")
  // 右侧含水量剖面
  line((4.2, 0.0), (4.2, 6.0), stroke: 0.9pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((4.2, 6.0), (7.2, 6.0), stroke: 0.9pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((4.2, 6.35), [#text(size: 7.5pt)[含水量]], anchor: "center")
  content((4.05, 0.25), [#text(size: 7.5pt)[深度]], anchor: "east")
  line((4.9, 5.9), (4.9, 4.1), (5.15, 4.1), (5.15, 2.5), (5.6, 2.5), (5.72, 1.35), (6.55, 1.35), (6.55, 0.05),
       stroke: 1.1pt + blue)
  content((7.35, 3.0), [#text(size: 8pt)[土壤含水量剖面]], rotate: -90deg)
}, length: 1cm)

// 图 7.7 无压与承压含水层
#let fig-aquifers() = canvas({
  import draw: *
  let layers(x0, w, confined) = {
    rect((x0, 4.9), (x0 + w, 5.8), fill: rgb("#bcd7a3"), stroke: 0.6pt + ink)
    rect((x0, 1.3), (x0 + w, 4.9), fill: rgb("#eadfc8"), stroke: 0.6pt + ink)
    if confined {
      rect((x0, 3.75), (x0 + w, 4.25), fill: rgb("#9c9c9c"), stroke: 0.6pt + ink)
      rect((x0, 2.0), (x0 + w, 3.75), fill: rgb("#8fbfe0"), stroke: 0.6pt + ink)
    } else {
      rect((x0, 1.6), (x0 + w, 3.65), fill: rgb("#8fbfe0"), stroke: 0.6pt + ink)
    }
    rect((x0, 0.5), (x0 + w, 1.3), fill: rgb("#b7a98c"), stroke: 0.6pt + ink)
  }
  // 无压
  layers(0.0, 4.3, false)
  let surf = ((0.0, 4.3), (0.8, 4.05), (1.6, 3.65), (2.3, 3.1), (3.1, 2.6), (3.8, 2.25), (4.3, 2.05))
  line(..surf, stroke: 1pt + blue)
  for x in (0.5, 1.2, 1.9, 2.6, 3.3, 4.0) {
    line((x, 5.45), (x, 4.55), stroke: 0.55pt + blue, mark: (end: (symbol: ">", fill: blue)))
  }
  content((2.15, 6.25), [#text(size: 8.5pt, weight: "bold")[无压含水层]])
  content((3.75, 5.35), [#text(size: 7.5pt)[土壤]])
  content((2.15, 2.55), [#text(size: 7.5pt, fill: rgb("#1f4e6b"))[地下水]])
  // 承压
  layers(5.2, 4.3, true)
  content((7.35, 6.25), [#text(size: 8.5pt, weight: "bold")[承压含水层]])
  content((8.0, 5.35), [#text(size: 7.5pt)[土壤]])
  content((7.35, 4.0), [#text(size: 7pt)[隔水层]])
  content((7.35, 2.85), [#text(size: 7.5pt, fill: rgb("#1f4e6b"))[承压水]])
  rect((0.0, 0.3), (9.5, 6.55), stroke: none)
  // 测压管
  line((8.6, 3.4), (8.6, 6.4), stroke: 0.9pt + ink)
  line((8.6, 3.4), (8.6, 6.4), stroke: 0.9pt + ink)
  content((8.75, 6.25), [#text(size: 7.5pt)[测压水位]], anchor: "west")
  for x in (5.7, 6.4, 7.1, 7.8) {
    line((x, 5.45), (x, 4.55), stroke: 0.55pt + blue, mark: (end: (symbol: ">", fill: blue)))
  }
}, length: 1cm)

// 图 8.4 水文过程线组成
#let fig-hydrograph() = canvas({
  import draw: *
  // 外框
  line((0.0, 0.0), (6.4, 0.0), (6.4, 7.2), (0.0, 7.2), close: true, stroke: 1pt + ink)
  line((0.0, 4.85), (6.4, 4.85), stroke: 0.7pt + ink)
  // 降雨柱状图（左上）
  let bars = ((0.35, 1.55), (0.8, 1.15), (1.25, 0.95), (1.7, 0.55), (2.15, 0.35))
  for (bx, bh) in bars {
    rect((bx, 6.95 - bh), (bx + 0.38, 6.95), fill: rgb("#c9c9c9"), stroke: 0.5pt + ink)
  }
  for bx in (0.35, 0.8, 1.25, 1.7, 2.15) {
    line((bx, 6.95), (bx, 5.9), stroke: 0.35pt + ink, dash: "loosely-dashed")
  }
  line((0.25, 5.75), (0.25, 6.95), stroke: 0.7pt + ink)
  content((0.12, 6.0), [#text(size: 7.5pt)[降水]], anchor: "east", rotate: -90deg)
  content((0.12, 5.4), [#text(size: 6.5pt)[mm h⁻¹]], anchor: "east", rotate: -90deg)
  // 有效降水斜线区域示意
  line((0.55, 6.6), (1.0, 6.45), (1.4, 6.3), (1.75, 6.15), (1.95, 6.05), stroke: 0.6pt + ink, dash: "dashed")
  content((2.45, 5.95), [#text(size: 7.5pt)[有效降水]], anchor: "west")
  content((2.45, 5.25), [#text(size: 7.5pt)[滞留曲线]], anchor: "west")
  // 过程线
  let hydro = ((0.25, 0.75), (0.55, 0.72), (0.85, 0.65), (1.1, 0.85), (1.35, 1.45), (1.65, 2.55), (1.95, 3.55), (2.25, 4.05), (2.5, 4.15), (2.8, 3.85), (3.15, 3.25), (3.55, 2.55), (4.0, 1.9), (4.5, 1.45), (5.1, 1.15), (5.8, 0.98), (6.2, 0.95))
  line(..hydro, stroke: 1.2pt + ink)
  // 基流虚线
  line((0.55, 0.78), (1.5, 0.85), (2.6, 0.88), (3.8, 0.88), (4.9, 0.85), (5.5, 0.8), stroke: 0.8pt + ink, dash: "dashed")
  line((3.2, 1.98), (3.55, 1.70), (4.0, 1.35), (4.5, 1.12), (5.1, 0.95), stroke: 0.6pt + ink, dash: "dashed")
  // 坐标轴
  line((0.25, 0.55), (0.25, 4.35), stroke: 0.7pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((0.25, 0.55), (6.1, 0.55), stroke: 0.7pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((0.12, 2.2), [#text(size: 7.5pt)[流量 [m³ s⁻¹]]], anchor: "east", rotate: -90deg)
  // 标注
  content((1.05, 2.75), [#text(size: 7.5pt)[涨水段]], anchor: "east")
  line((1.25, 2.7), (1.5, 2.55), stroke: 0.5pt + ink)
  content((2.95, 4.5), [#text(size: 7.5pt)[洪峰]]
  )
  line((2.75, 4.38), (2.5, 4.2), stroke: 0.5pt + ink)
  content((3.55, 3.45), [#text(size: 7.5pt)[转折点]])
  line((3.45, 3.4), (3.28, 3.28), stroke: 0.5pt + ink)
  content((4.35, 2.7), [#text(size: 7.5pt)[退水曲线]])
  line((4.25, 2.62), (3.95, 2.35), stroke: 0.5pt + ink)
  content((4.65, 1.55), [#text(size: 7.5pt)[基流退水曲线外推]])
  line((4.5, 1.6), (4.1, 1.45), stroke: 0.5pt + ink)
  content((3.05, 0.72), [#text(size: 7.5pt)[基流]])
  rect((-1.05, -0.15), (6.55, 7.25), stroke: none)
}, length: 1cm)

// 图 8.8 WSFS 模型核心结构
#let fig-wsfs() = canvas({
  import draw: *
  let box(x, y, w, h, t) = {
    rect((x - w/2, y - h/2), (x + w/2, y + h/2), fill: rgb("#f2f6f8"), stroke: 1pt + ink)
    content((x, y), [#text(size: 8pt)[#t]])
  }
  let oval(x, y, w, h, t) = {
    rect((x - w/2, y - h/2), (x + w/2, y + h/2), fill: rgb("#f2f6f8"), stroke: 1pt + ink, radius: (x: w/2, y: h/2))
    content((x, y), [#text(size: 8pt)[#t]])
  }
  let ar(pts, label: none, side: "east") = {
    line(..pts, stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
    if label != none {
      let last = pts.last()
      content(last, [#text(size: 7pt)[#label]], anchor: side)
    }
  }
  rect((0.0, 0.35), (9.0, 11.35), stroke: none)
  oval(3.4, 10.6, 2.4, 0.9, [蒸发])
  oval(6.3, 10.6, 2.4, 0.9, [降水])
  box(3.4, 8.9, 2.8, 0.95, [雪])
  // 菱形
  line((6.6, 9.85), (7.75, 8.95), (6.6, 8.05), (5.45, 8.95), close: true, fill: rgb("#f2f6f8"), stroke: 1pt + ink)
  content((6.6, 8.95), [#text(size: 8pt)[有雪？]])
  box(3.4, 7.25, 2.9, 0.95, [土壤水储库])
  box(3.4, 5.7, 2.9, 0.95, [中间储库])
  box(3.4, 4.15, 2.9, 0.95, [地下水储库])
  box(3.4, 2.6, 2.9, 0.95, [湖盆])
  box(7.3, 2.6, 2.2, 0.95, [河网])
  oval(7.3, 0.9, 2.2, 0.85, [干流])
  // 降水到雪与菱形
  ar(((6.3, 10.15), (6.3, 9.85)))
  line((5.9, 9.85), (6.6, 9.85), stroke: 0.8pt + ink)
  line((4.8, 8.9), (5.45, 8.9), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  // 雪到土壤水
  ar(((3.4, 8.43), (3.4, 7.73)))
  // 菱形分支
  ar(((6.6, 8.05), (6.6, 7.55), (4.85, 7.55)), label: none)
  content((6.7, 7.75), [#text(size: 7pt)[是]], anchor: "west")
  ar(((5.45, 8.95), (4.85, 8.95)), label: none)
  content((5.2, 9.15), [#text(size: 7pt)[否]], anchor: "south")
  // 主链
  ar(((3.4, 6.78), (3.4, 6.18)))
  ar(((3.4, 5.23), (3.4, 4.63)))
  ar(((3.4, 3.68), (3.4, 3.08)))
  ar(((4.85, 2.6), (6.2, 2.6)))
  ar(((7.3, 2.13), (7.3, 1.33)))
  // 地下水旁路到河网
  ar(((4.85, 4.15), (8.8, 4.15), (8.8, 2.6), (8.4, 2.6)))
  // 蒸发旁路
  ar(((4.85, 7.25), (5.55, 7.25))); content((5.2, 7.02), [#text(size: 7pt)[蒸散]], anchor: "north")
  ar(((2.0, 7.25), (1.0, 7.25), (1.0, 10.6), (2.2, 10.6)))
  ar(((2.0, 2.6), (1.0, 2.6), (1.0, 10.2)))
  content((1.0, 5.0), [#text(size: 7.5pt)[蒸发]], anchor: "east")
}, length: 1cm)

// 图 3.13 水循环示意
#let fig-cycle() = canvas({
  import draw: *
  rect((0.0, 0.0), (16.0, 8.4), stroke: none)
  // 天空
  rect((0.0, 4.3), (16.0, 8.4), fill: rgb("#eaf4fb"), stroke: none)
  // 海洋
  rect((11.6, 0.0), (16.0, 4.3), fill: rgb("#b9d9ec"), stroke: none)
  // 山地与雪
  line((0.0, 4.3), (2.3, 6.8), (4.4, 4.3), fill: rgb("#c8d6c2"), stroke: none)
  line((1.35, 5.55), (2.3, 6.8), (3.25, 5.55), fill: white, stroke: none)
  // 陆地与土壤层
  rect((0.0, 0.0), (11.6, 4.3), fill: rgb("#d9e6cf"), stroke: none)
  rect((0.0, 1.15), (11.6, 2.15), fill: rgb("#e8dcc0"), stroke: none)
  rect((0.0, 0.55), (11.6, 1.15), fill: rgb("#c9c2b3"), stroke: none)
  // 湖泊
  circle((5.1, 3.55), radius: 0.62, fill: rgb("#b9d9ec"), stroke: none)
  // 河流到海
  line((5.1, 3.05), (6.4, 2.75), (8.2, 2.65), (10.2, 2.9), (11.6, 3.2), stroke: 2.0pt + rgb("#7fb2d4"))
  // 城市
  rect((8.3, 3.1), (8.9, 4.35), fill: rgb("#cfd6dc"), stroke: 0.5pt + rgb("#8a97a1"))
  rect((9.0, 3.1), (9.7, 4.9), fill: rgb("#dde3e8"), stroke: 0.5pt + rgb("#8a97a1"))
  rect((9.8, 3.1), (10.4, 4.2), fill: rgb("#cfd6dc"), stroke: 0.5pt + rgb("#8a97a1"))
  // 云
  circle((7.0, 6.6), radius: 0.55, fill: white, stroke: rgb("#b7c7d3"))
  circle((7.75, 6.75), radius: 0.5, fill: white, stroke: rgb("#b7c7d3"))
  circle((6.35, 6.72), radius: 0.42, fill: white, stroke: rgb("#b7c7d3"))
  // 箭头样式
  let ar(pts, col: rgb("#2f6f9e")) = line(..pts, stroke: 0.85pt + col, mark: (end: (symbol: ">", fill: col)))
  // 蒸发与蒸腾
  ar(((5.0, 4.35), (5.3, 5.55)), col: rgb("#2f86b8")); content((5.0, 5.15), [#text(size: 7.5pt, fill: rgb("#1d6b96"))[蒸发]], anchor: "east")
  ar(((3.6, 4.55), (3.8, 5.6)), col: rgb("#2f86b8")); content((3.5, 5.55), [#text(size: 7.5pt, fill: rgb("#1d6b96"))[蒸腾]], anchor: "east")
  ar(((13.6, 4.4), (13.4, 5.55)), col: rgb("#2f86b8")); content((13.75, 4.55), [#text(size: 7.5pt, fill: rgb("#1d6b96"))[蒸发]], anchor: "west")
  // 水汽输送
  ar(((8.6, 6.95), (10.6, 6.95)), col: rgb("#5c7fa6")); content((9.6, 7.15), [#text(size: 7.5pt, fill: rgb("#3d5f84"))[水汽输送]], anchor: "south")
  // 降水
  ar(((6.4, 6.15), (6.0, 5.2)), col: rgb("#2f6f9e")); content((5.75, 5.75), [#text(size: 7.5pt, fill: rgb("#1d5e8c"))[降水]], anchor: "east")
  ar(((7.7, 6.15), (7.9, 5.35)), col: rgb("#2f6f9e"))
  ar(((13.8, 6.0), (14.2, 5.0)), col: rgb("#2f6f9e")); content((14.35, 5.85), [#text(size: 7.5pt)[降水]], anchor: "west")
  // 冰雪与融雪
  content((1.9, 6.95), [#text(size: 7.5pt)[冰雪]], anchor: "south")
  ar(((2.5, 5.3), (3.2, 4.3)), col: rgb("#2f6f9e")); content((2.55, 4.45), [#text(size: 7.5pt)[融雪]], anchor: "east")
  // 地表径流
  content((9.0, 3.0), [#text(size: 7.5pt, fill: rgb("#1d5e8c"))[地表径流]], anchor: "north")
  // 下渗与地下水流
  ar(((4.6, 2.9), (4.6, 2.3)), col: rgb("#6b7f5a")); content((4.75, 2.55), [#text(size: 7.5pt, fill: rgb("#4f6340"))[下渗]], anchor: "west")
  ar(((5.5, 1.5), (8.0, 1.5), (10.6, 1.75), (12.4, 2.55)), col: rgb("#6b7f5a")); content((8.5, 1.55), [#text(size: 7.5pt, fill: rgb("#4f6340"))[地下水流]], anchor: "south")
  ar(((11.8, 3.85), (12.6, 3.2)), col: rgb("#2f6f9e"))
  // 注记
  content((6.5, 2.25), [#text(size: 7.5pt)[河流]], anchor: "south")
  content((5.1, 3.55), [#text(size: 8pt, fill: rgb("#1d5e8c"))[湖泊]])
  content((14.4, 3.85), [#text(size: 8pt, fill: rgb("#1d5e8c"))[海洋]])
  content((9.35, 3.35), [#text(size: 7pt)[城市]], anchor: "south")
}, length: 1cm)

// 图 8.2 径流分量随时间的演变
#let fig-runoff() = canvas({
  import draw: *
  rect((-0.6, -0.6), (8.8, 6.6), stroke: none)
  // 坐标框
  line((0.4, 0.4), (0.4, 5.8), (8.2, 5.8), stroke: 1.0pt + ink)
  content((8.3, 5.8), [#text(size: 8pt)[时间]], anchor: "west")
  content((0.15, 6.25), [#text(size: 8pt)[降水比例]], anchor: "north-west")
  content((4.3, 0.05), [#text(size: 8pt)[自降水开始的时间]], anchor: "north")
  // 曲线
  line((0.5, 5.55), (8.05, 5.55), stroke: 1.5pt + rgb("#2f6f9e"))
  content((5.8, 5.35), [#text(size: 7.5pt, fill: rgb("#1d5e8c"))[直接降落到水面的降水]], anchor: "south")
  line((0.5, 5.5), (0.9, 4.4), (1.7, 3.2), (2.9, 2.45), (4.8, 1.95), (7.2, 1.75), (8.0, 1.7), stroke: 1.3pt + rgb("#2f6f9e"))
  content((6.2, 2.25), [#text(size: 7.5pt)[地表径流]], anchor: "south")
  line((0.5, 5.4), (0.75, 3.7), (1.25, 2.4), (2.1, 1.55), (3.4, 1.15), (5.5, 0.95), (8.0, 0.9), stroke: 1.3pt + rgb("#6b7f5a"))
  content((2.3, 1.0), [#text(size: 7.5pt, fill: rgb("#4f6340"))[下渗]], anchor: "north")
  line((0.5, 5.2), (1.2, 3.0), (2.4, 1.85), (4.0, 1.25), (6.0, 1.0), (8.0, 0.95), stroke: 1.2pt + rgb("#5b94bd"))
  content((4.4, 1.5), [#text(size: 7.5pt, fill: rgb("#25678f"))[壤中流]], anchor: "north")
  line((0.5, 5.0), (1.1, 2.4), (2.2, 1.25), (3.8, 0.85), (6.0, 0.7), (8.0, 0.66), stroke: 1.1pt + rgb("#8a6f4d"))
  content((3.4, 0.75), [#text(size: 7.2pt, fill: rgb("#5f4a30"))[洼地截留]], anchor: "north")
  line((0.5, 4.6), (1.3, 2.1), (2.6, 1.1), (4.3, 0.62), (6.2, 0.45), (8.0, 0.4), stroke: 1.0pt + rgb("#555555"))
  content((6.4, 0.62), [#text(size: 7.2pt)[最终进入地下水]], anchor: "north")
}, length: 1cm)
