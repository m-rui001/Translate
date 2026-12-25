// 原图 p167_x571.jpeg：AI 驱动应用在演示排练中促进学生肢体语言发展的五步反馈模型（示意重绘）
#set page(width: 16cm, height: 16 * 414 / 680 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 10.2pt, fill: black)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 414
#let u = 16 / W
#let P(x, y) = (x * u, -y * u)
#let green = rgb("#7db54f")
#let green-d = rgb("#4d7a2c")
#let skin = rgb("#f2c7a5")

// 绿色粗箭头（带深色描边感）
#let big-arrow(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 5pt + green-d, mark: (end: "stealth", scale: 1.3, fill: green))
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 3.4pt + green)
}

// 人物简笔画：cx, legs-y，body 颜色
#let person(cx, top, body-fill, head-fill: rgb("#f0b27a")) = {
  draw.circle(P(cx, top + 7), radius: 7 * u, fill: head-fill, stroke: 0.8pt + luma(60))
  // 躯干与裙子
  draw.line(P(cx - 8, top + 17), P(cx + 8, top + 17), P(cx + 11, top + 34), P(cx - 11, top + 34), close: true, fill: body-fill, stroke: none)
  // 手臂
  draw.line(P(cx - 8, top + 19), P(cx - 20, top + 30), stroke: 2pt + body-fill)
  draw.line(P(cx + 8, top + 19), P(cx + 20, top + 30), stroke: 2pt + body-fill)
  // 腿
  draw.line(P(cx - 4, top + 34), P(cx - 4, top + 46), stroke: 1.6pt + luma(60))
  draw.line(P(cx + 4, top + 34), P(cx + 4, top + 46), stroke: 1.6pt + luma(60))
}

// 持手机的手：x0,y0 为手机左上角；screen 中显示人物或反馈界面
#let phone-hand(x0, y0, mode) = {
  // 手掌
  draw.bezier(P(x0 + 30, y0 + 42), P(x0 + 100, y0 + 18), P(x0 + 60, y0 + 20), P(x0 + 88, y0 + 30), stroke: 1pt + luma(120))
  draw.line(P(x0 + 32, y0 + 38), P(x0 + 95, y0 + 20), P(x0 + 99, y0 + 44), P(x0 + 90, y0 + 62), P(x0 + 38, y0 + 70), close: true, fill: skin, stroke: 0.8pt + luma(150))
  // 握持手指
  for i in range(0, 4) {
    draw.line(P(x0 + 5, y0 + 28 + i * 8), P(x0 + 22, y0 + 26 + i * 8), stroke: 4.2pt + skin)
    draw.line(P(x0 + 5, y0 + 28 + i * 8), P(x0 + 22, y0 + 26 + i * 8), stroke: 0.5pt + luma(160))
  }
  // 手机外壳与屏幕
  draw.rect(P(x0, y0), P(x0 + 42, y0 + 84), radius: 4 * u, fill: rgb("#d9d9d9"), stroke: 0.8pt + luma(100))
  draw.rect(P(x0 + 3, y0 + 9), P(x0 + 39, y0 + 73), fill: white, stroke: 0.5pt + luma(140))
  draw.circle(P(x0 + 21, y0 + 81), radius: 1.6 * u, fill: luma(80), stroke: none)
  draw.line(P(x0 + 17, y0 + 4), P(x0 + 25, y0 + 4), stroke: 1pt + luma(90))
  if mode == "video" {
    // 屏幕中录制的演讲者
    draw.circle(P(x0 + 21, y0 + 25), radius: 4 * u, fill: rgb("#f0b27a"), stroke: 0.5pt + luma(90))
    draw.line(P(x0 + 15, y0 + 31), P(x0 + 27, y0 + 31), P(x0 + 30, y0 + 52), P(x0 + 12, y0 + 52), close: true, fill: rgb("#c0392b"), stroke: none)
    draw.line(P(x0 + 15, y0 + 33), P(x0 + 6, y0 + 42), stroke: 1.8pt + rgb("#c0392b"))
    draw.line(P(x0 + 27, y0 + 33), P(x0 + 36, y0 + 42), stroke: 1.8pt + rgb("#c0392b"))
    draw.line(P(x0 + 17, y0 + 52), P(x0 + 17, y0 + 68), stroke: 1.8pt + luma(40))
    draw.line(P(x0 + 25, y0 + 52), P(x0 + 25, y0 + 68), stroke: 1.8pt + luma(40))
  } else {
    // 屏幕中的反馈界面
    draw.rect(P(x0 + 3, y0 + 9), P(x0 + 39, y0 + 28), fill: rgb("#e08a3c"), stroke: none)
    draw.circle(P(x0 + 11, y0 + 18), radius: 4 * u, fill: rgb("#7db54f"), stroke: none)
    draw.circle(P(x0 + 21, y0 + 18), radius: 4 * u, fill: rgb("#d9534f"), stroke: none)
    draw.circle(P(x0 + 31, y0 + 18), radius: 4 * u, fill: rgb("#7db54f"), stroke: none)
    draw.rect(P(x0 + 7, y0 + 31), P(x0 + 35, y0 + 62), fill: rgb("#f6e3a8"), stroke: 0.4pt + luma(160))
    for i in range(0, 6) {
      draw.line(P(x0 + 10, y0 + 36 + i * 4), P(x0 + 31, y0 + 36 + i * 4), stroke: 0.5pt + luma(110))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== (1) 学生演讲 =====
  // 讲台与投影板
  draw.line(P(108, 32), P(102, 95), stroke: 1.6pt + luma(50))
  draw.line(P(158, 32), P(164, 95), stroke: 1.6pt + luma(50))
  draw.line(P(135, 40), P(135, 96), stroke: 1.4pt + luma(50))
  draw.rect(P(100, 22), P(166, 78), fill: white, stroke: 1.6pt + luma(50))
  draw.circle(P(133, 48), radius: 17 * u, fill: rgb("#f0a030"), stroke: none)
  draw.line(P(133, 48), P(133, 31), P(148, 44), close: true, fill: rgb("#2e6da4"), stroke: none)
  draw.circle(P(143, 62), radius: 2.2 * u, fill: rgb("#c0392b"), stroke: none)
  // 演讲者
  draw.circle(P(53, 15), radius: 8 * u, fill: rgb("#f2c7a5"), stroke: none)
  draw.bezier(P(45, 14), P(61, 14), P(44, 27), P(62, 27), stroke: 5pt + rgb("#3a2a20"))
  draw.line(P(43, 26), P(63, 26), P(69, 54), P(37, 54), close: true, fill: rgb("#c2185b"), stroke: none)
  draw.line(P(42, 30), P(24, 53), stroke: 4pt + skin)
  draw.line(P(64, 30), P(82, 53), stroke: 4pt + skin)
  draw.line(P(47, 54), P(47, 88), stroke: 3.2pt + skin)
  draw.line(P(59, 54), P(59, 88), stroke: 3.2pt + skin)
  draw.line(P(40, 60), P(66, 60), P(68, 78), P(38, 78), close: true, fill: rgb("#2b2b3c"), stroke: none)
  draw.content(P(22, 113), text(size: 10.6pt, weight: "bold", fill: black, "(1) 学生正在进行演讲"), anchor: "west")

  big-arrow((95, 152), (95, 203))

  // ===== (2) 智能手机录制 =====
  phone-hand(58, 232, "video")
  draw.content(P(0, 342), text(size: 10.6pt, weight: "bold", fill: black)[(2) 用智能手机录制 \ 演讲视频], anchor: "west")

  big-arrow((192, 318), (258, 270))

  // ===== (3) 神经网络分析视频 =====
  // 图节点与连线
  let pts = ((295, 140), (330, 152), (380, 138), (300, 188), (365, 182), (330, 208), (378, 210))
  let names = ("A", "B", "C", "D", "E", "F", "G")
  let edges = ((0, 1, rgb("#2f6fb0")), (0, 3, rgb("#4a9a3a")), (1, 2, rgb("#9a9a9a")), (1, 3, rgb("#9a9a9a")),
               (1, 4, rgb("#2f6fb0")), (1, 5, rgb("#4a9a3a")), (2, 4, rgb("#9a9a9a")), (2, 6, rgb("#9a9a9a")),
               (3, 4, rgb("#9a9a9a")), (3, 5, rgb("#4a9a3a")), (4, 6, rgb("#2f6fb0")), (5, 4, rgb("#2f6fb0")))
  for (a, b, col) in edges {
    draw.line(P(pts.at(a).at(0), pts.at(a).at(1)), P(pts.at(b).at(0), pts.at(b).at(1)), stroke: 1.1pt + col)
  }
  for (i, pt) in pts.enumerate() {
    draw.circle(P(pt.at(0), pt.at(1)), radius: 3 * u, fill: rgb("#2c7a2c"), stroke: none)
    draw.content(P(pt.at(0) - 5, pt.at(1) - 6), text(size: 5.5pt, fill: luma(30), names.at(i)), anchor: "center")
  }
  // 边旁小数字
  for (tx, ty, t) in ((312, 145, "7"), (316, 168, "5"), (352, 165, "13"), (331, 182, "10"), (348, 198, "12"), (358, 196, "3"), (344, 146, "2")) {
    draw.content(P(tx, ty), text(size: 5pt, fill: luma(80), t), anchor: "center")
  }
  draw.content(P(239, 222), text(size: 10.6pt, weight: "bold", fill: black)[(3) 神经网络正在 \ 分析视频], anchor: "west")

  big-arrow((370, 117), (428, 62))

  // ===== (4) 神经网络比较姿态 =====
  // 四个小人（橙/绿交替）
  let xs = (461, 501, 541, 581)
  for i in range(0, 4) {
    let cx = xs.at(i)
    let col = if calc.rem(i, 2) == 0 { rgb("#e08a3c") } else { rgb("#7db54f") }
    draw.circle(P(cx, 18), radius: 10 * u, fill: col, stroke: 1.2pt + luma(45))
    draw.circle(P(cx - 3, 15), radius: 1.2 * u, fill: luma(30), stroke: none)
    draw.circle(P(cx + 3, 15), radius: 1.2 * u, fill: luma(30), stroke: none)
    draw.line(P(cx - 4, 23), P(cx + 4, 23), stroke: 1.2pt + luma(30))
    // 身体与四肢
    draw.line(P(cx, 28), P(cx, 46), stroke: 1.4pt + luma(45))
    draw.line(P(cx, 33), P(cx - 12, 26 + calc.rem(i, 2) * 8), stroke: 1.4pt + luma(45))
    draw.line(P(cx, 33), P(cx + 12, 30 - calc.rem(i, 2) * 5), stroke: 1.4pt + luma(45))
    draw.line(P(cx, 46), P(cx - 8, 58), stroke: 1.4pt + luma(45))
    draw.line(P(cx, 46), P(cx + 8, 58), stroke: 1.4pt + luma(45))
  }
  draw.content(P(448, 88), text(size: 8.9pt, weight: "bold", fill: black)[(4) 神经网络根据科学文献 \ 比较有效与无效的 \ 姿态和手势], anchor: "west")

  big-arrow((533, 152), (533, 234))

  // ===== (5) 个性化反馈 =====
  phone-hand(500, 250, "feedback")
  draw.content(P(448, 369), text(size: 8.9pt, weight: "bold", fill: black)[(5) 应用就演讲中的姿态 \ 与手势提供个性化、\ 自动化的反馈], anchor: "west")
})
