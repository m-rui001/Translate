// 图 8.27 不同海豚种群“ABW”与“Spot”叫声类型的二维声学特征散点分布
#set page(width: 13cm, height: 7.54cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 876
#let H = 508
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let black = luma(30)
#let blue = rgb("#2a3fa0")
#let red = rgb("#d02020")
#let magenta = rgb("#a02a9a")
#let cyan = rgb("#2a9ac9")
#let yellow = rgb("#e0c02a")
#let green = rgb("#2a8a3a")

// 一组簇状散点：中心 (cx,cy)，椭圆分布，n 个点
#let cluster(cx, cy, rx, ry, n, col, seed) = {
  for i in range(n) {
    let a = calc.abs(calc.sin(i * 12.9898 + seed) * 437)
    let b = calc.abs(calc.sin(i * 78.233 + seed * 2) * 437)
    let x = cx + (a - 0.5) * 2 * rx
    let y = cy + (b - 0.5) * 2 * ry
    draw.circle(P(x, y), radius: 3.4 * u, fill: col, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框
  let x0 = 10
  let x1 = 860
  let y0 = 8
  let y1 = 430
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.9pt + ink)
  // 刻度（无数字或仅短刻度）
  for i in range(0, 9) {
    draw.line(P(x0 + i / 8 * (x1 - x0), y1), P(x0 + i / 8 * (x1 - x0), y1 - 6), stroke: 0.6pt + ink)
  }
  for i in range(0, 7) {
    draw.line(P(x0, y0 + i / 6 * (y1 - y0)), P(x0 + 6, y0 + i / 6 * (y1 - y0)), stroke: 0.6pt + ink)
  }
  // 虚线回归线（从左上到右下）
  draw.line(P(10, 80), P(850, 372), stroke: (paint: luma(100), thickness: 1.4pt, dash: (8pt, 6pt)))

  // 黑色点：ABW, Cape Leeuwin & others —— 沿回归线分布（顶端到右端）
  for i in range(0, 150) {
    let a = calc.abs(calc.sin(i * 12.9898) * 437)
    let t = a
    let bx = 20 + t * 820
    let by = 82 + t * 288 + (calc.sin(i * 78.233) - 0.5) * 26
    draw.circle(P(bx, by), radius: 3.4 * u, fill: black, stroke: none)
  }
  // 蓝色点：Spot calls, Cape Leeuwin —— 左下区域 + 一簇在 0.25,0.91
  cluster(160, 390, 62, 45, 42, blue, 1.2)
  cluster(316, 148, 22, 22, 12, blue, 2.4)
  // 红色点：Spot calls, Perth Canyon
  cluster(670, 176, 26, 34, 22, red, 3.1)
  cluster(800, 300, 22, 32, 20, red, 3.8)
  // 洋红：Spot calls, Portland
  cluster(506, 240, 20, 28, 18, magenta, 4.2)
  cluster(838, 248, 18, 30, 14, magenta, 4.9)
  // 青色：Spot calls, GAB
  cluster(560, 360, 26, 26, 22, cyan, 5.3)
  // 黄色：Spot calls, Bremer Bay
  cluster(690, 378, 14, 22, 12, yellow, 6.1)
  // 绿色：Spot calls, Kangaroo Island
  cluster(770, 300, 16, 26, 14, green, 6.9)
  cluster(835, 340, 16, 22, 12, green, 7.4)

  // 图例（右上）
  let leg = (
    (black, "ABW，Cape Leeuwin 等"),
    (blue, "点鸣，Cape Leeuwin"),
    (red, "点鸣，Perth Canyon"),
    (magenta, "点鸣，Portland"),
    (cyan, "点鸣，GAB"),
    (yellow, "点鸣，Bremer Bay"),
    (green, "点鸣，Kangaroo Island"),
  )
  for (i, (col, txt)) in leg.enumerate() {
    let y = 30 + i * 24
    draw.circle(P(690, y), radius: 3.6 * u, fill: col, stroke: none)
    draw.content(P(700, y), anchor: "west", text(size: 11pt, fill: ink)[#txt])
  }
  // 轴标题（底部与左侧）
  draw.content(P((x0 + x1) / 2, 470), anchor: "center", text(size: 13pt, fill: ink)[声学特征 1])
  draw.content(P(34, (y0 + y1) / 2), anchor: "center", text(size: 13pt, fill: ink, rotate(-90deg, reflow: true)[声学特征 2]))
})
