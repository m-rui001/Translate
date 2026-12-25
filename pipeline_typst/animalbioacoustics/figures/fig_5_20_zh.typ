// 图 5.20 鸟类声通信的有效距离分区：检测/辨别/识别/舒适交流四层同心圆
#set page(width: 11cm, height: 10.0cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 780
#let H = 700
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let red = rgb("#d02020")
#let blue = rgb("#1f3fa8")
#let purple = rgb("#8a2a9a")
#let green = rgb("#2a8a2a")

// 小鸟（黄绿色身体、红腹、黑翅）
#let bird(cx, cy, s: 1.0, flip: false) = {
  // 身体
  let ell = ()
  for i in range(32) {
    let a = i * 11.25deg
    ell.push(P(cx + calc.cos(a) * 34 * s, cy + calc.sin(a) * 26 * s))
  }
  draw.line(..ell, close: true, fill: rgb("#c9c96a"), stroke: 0.9pt + luma(70))
  // 红腹
  draw.circle(P(cx + 4 * s, cy + 8 * s), radius: 15 * s * u, fill: rgb("#d84a2a"), stroke: none)
  // 头
  draw.circle(P(cx + 28 * s, cy - 16 * s), radius: 14 * s * u, fill: rgb("#c9c96a"), stroke: 0.8pt + luma(70))
  draw.circle(P(cx + 30 * s, cy - 22 * s), radius: 7 * s * u, fill: rgb("#d84a2a"), stroke: none)
  // 眼与喙
  draw.circle(P(cx + 35 * s, cy - 16 * s), radius: 2.6 * s * u, fill: ink, stroke: none)
  draw.line(..(P(cx + 40 * s, cy - 14 * s), P(cx + 52 * s, cy - 10 * s), P(cx + 40 * s, cy - 8 * s)), close: true, fill: rgb("#d8b02a"), stroke: luma(80))
  // 翅（黑灰）
  draw.line(..(P(cx - 18 * s, cy - 6 * s), P(cx - 42 * s, cy - 26 * s), P(cx - 30 * s, cy + 4 * s), P(cx - 8 * s, cy + 10 * s)), close: true, fill: luma(65), stroke: luma(35))
  // 尾
  draw.line(P(cx - 28 * s, cy + 12 * s), P(cx - 54 * s, cy + 30 * s), stroke: 2.4pt + rgb("#d84a2a"))
  // 腿与枝
  draw.line(P(cx - 4 * s, cy + 24 * s), P(cx - 4 * s, cy + 44 * s), stroke: 2pt + luma(70))
  draw.line(P(cx + 8 * s, cy + 24 * s), P(cx + 6 * s, cy + 44 * s), stroke: 2pt + luma(70))
  draw.line(P(cx - 26 * s, cy + 46 * s), P(cx + 34 * s, cy + 40 * s), stroke: 3pt + rgb("#6a8a2a"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = 315
  let cy = 340
  // 四层同心圆（外到内：红/蓝/紫/绿）
  let radii = ((255, red, [检测区]), (210, blue, [辨别]), (168, purple, [识别]), (105, green, [舒适交流]))
  for (r, col, lab) in radii {
    draw.circle(P(cx, cy), radius: r * u, stroke: 2.2pt + col, fill: none)
  }
  // 标签（置于各圆环顶部内侧，避免压线）
  draw.content(P(cx, cy - 232), anchor: "center", text(size: 11pt, fill: ink)[检测区])
  draw.content(P(cx, cy - 186), anchor: "center", text(size: 11pt, fill: ink)[辨别])
  draw.content(P(cx, cy - 142), anchor: "center", text(size: 11pt, fill: ink)[识别])
  draw.content(P(cx, cy - 70), anchor: "center", text(size: 11pt, fill: ink)[舒适交流])
  // 中央鸟 + 向外声波弧
  bird(cx - 20, cy + 40, s: 1.1)
  for r in (36, 52, 68) {
    let pts = ()
    for k in range(0, 21) {
      let a = (-38 + k * 3.8) * 1deg
      pts.push(P(cx + 45 + calc.cos(a) * r, cy + 6 + calc.sin(a) * r))
    }
    draw.line(..pts, stroke: 1.8pt + luma(35))
  }
  // 右侧远处第二只鸟 + 声波弧
  bird(670, 190, s: 1.05)
  for r in (42, 62) {
    let pts = ()
    for k in range(0, 21) {
      let a = (138 + k * 3.8) * 1deg
      pts.push(P(610 + calc.cos(a) * r, 200 + calc.sin(a) * r))
    }
    draw.line(..pts, stroke: 1.8pt + luma(35))
  }
  // 距离坐标轴（置于圆环下方，避免与刻度标题重叠）
  let ay = 620
  draw.line(P(cx, ay), P(740, ay), stroke: 1.4pt + ink)
  for (d, x) in ((0, cx), (60, 420), (120, 540), (180, 660), (220, 740)) {
    draw.line(P(x, ay - 5), P(x, ay + 5), stroke: 1.1pt + ink)
    draw.content(P(x, ay + 15), anchor: "center", text(size: 10pt, fill: ink)[#d])
  }
  draw.content(P((cx + 740) / 2, ay + 42), anchor: "center", text(size: 11pt, fill: ink)[鸟类间距离 [m]])
})
