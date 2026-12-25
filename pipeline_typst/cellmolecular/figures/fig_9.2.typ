// =====================================================================
// 图 9.2 -- Cairns 对放射自显影的解读(Cairns' Interpretation)
// 原图:figures/fig_9.2.jpeg(934×588)
// 5 个复制中间体示意:θ 形环逐步扩大,展示环状染色体双向复制过程。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 588
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)
#let bluec = rgb("#1a1a9a")
#let redc = rgb("#c22a00")

#canvas({
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 用点线画椭圆环
  let dotted-oval(cx, cy, rx, ry, col, thick: 4pt) = {
    let n = int(rx / 5) + 8
    for i in range(n) {
      let a = i * 360deg / n
      let x = cx + rx * calc.cos(a)
      let y = cy + ry * calc.sin(a)
      draw.circle(P(x, y), radius: thick / 2, fill: col, stroke: none)
    }
  }

  // 单个 θ 形复制中间体:y 轴方向基线 + 两个向外鼓出的复制环
  let theta(cx, cy, w, h, col) = {
    // 左半环
    for i in range(1, 24) {
      let t = i / 24
      let a = 180deg * t
      let x = cx - w / 2 * t + w / 2 * 0.5 * calc.sin(a) * 0
      let y = cy - h * calc.sin(a)
      draw.circle(P(x, y + h * 0.0), radius: 2.5pt, fill: col, stroke: none)
    }
    // 右半环
    for i in range(1, 24) {
      let t = i / 24
      let a = 180deg * t
      let x = cx + w / 2 * t
      let y = cy - h * calc.sin(a)
      draw.circle(P(x, y), radius: 2.5pt, fill: col, stroke: none)
    }
  }

  // 五个阶段的环逐步扩大:采用带左右两峰的拱形点线
  let stage(cx, cy, w, h, col: bluec) = {
    // 下缘直线段
    for x in range(int(w / 7)) {
      draw.circle(P(cx - w / 2 + x * 7, cy), radius: 2.2pt, fill: col, stroke: none)
    }
    // 上拱曲线(左右半)
    let n = int(w / 4)
    for i in range(n + 1) {
      let t = i / n
      let x = cx - w / 2 + w * t
      let y = cy - h * calc.sin(calc.pi * t)
      draw.circle(P(x, y), radius: 2.2pt, fill: col, stroke: none)
    }
  }

  // 顶部标题(原文: "凯恩斯对放射自显影的解释")
  draw.content(P(30, 35), anchor: "north-west", text(size: 18.56pt, weight: "bold", fill: black)[
    Cairns' interpretation of the autoradiograph
  ])

  // 第一阶段到第三阶段(上排)
  stage(140, 250, 110, 60, col: bluec)
  stage(300, 250, 150, 115, col: bluec)
  stage(490, 250, 195, 150, col: bluec)
  // 下排第四、五阶段
  stage(690, 470, 220, 165, col: bluec)
  stage(850, 420, 150, 120, col: bluec)

  // 阶段间的黑色箭头
  let arrow(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
    stroke: (paint: black, thickness: 3pt), mark: (end: "straight", scale: 0.8))
  arrow((210, 215), (240, 205))
  arrow((390, 200), (425, 195))
  arrow((590, 260), (640, 330))
  arrow((800, 400), (790, 440))

  // 新生链的红色点线(叠在部分环上)
  let red-dots(pts) = {
    for p in pts {
      draw.circle(P(p.at(0), p.at(1)), radius: 2.4pt, fill: redc, stroke: none)
    }
  }
  red-dots((range(35).map(i => (300 - 75 + 150 * i / 34, 250 - 115 * calc.sin(calc.pi * i / 34)))))
  red-dots((range(40).map(i => (490 - 98 + 196 * i / 39, 250 - 150 * calc.sin(calc.pi * i / 39)))))
})
