// 图 8.21 支持向量机分类边界比较：(a) 软间隔（含误分类点） (b) 硬间隔（最大化间隔）
#set page(width: 13.5cm, height: 6.14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 902
#let H = 410
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#3a5fa8")
#let orange = rgb("#f08a4a")

// 单个 SVM 面板
#let svm(ox, oy, w, h, label, seed, margin: 30) = {
  // 坐标轴（带箭头）
  draw.line(P(ox, oy + h), P(ox, oy), stroke: 2.4pt + ink)
  draw.line(..(P(ox, oy), P(ox - 10, oy + 18), P(ox + 10, oy + 18)), close: true, fill: ink, stroke: none)
  draw.line(P(ox, oy + h), P(ox + w, oy + h), stroke: 2.4pt + ink)
  draw.line(..(P(ox + w, oy + h), P(ox + w - 18, oy + h - 10), P(ox + w - 18, oy + h + 10)), close: true, fill: ink, stroke: none)
  // 分类边界与间隔线（左下→右上斜线）
  let x0 = ox + 40
  let x1 = ox + 300
  let slope = -1.25
  let mid-y0 = oy + h - 40
  let mid-y1 = mid-y0 + slope * (x1 - x0) * 0.92
  draw.line(P(x0, mid-y0), P(x1, mid-y1), stroke: 2.2pt + ink)
  // 上下虚线间隔边界
  draw.line(P(x0, mid-y0 - margin), P(x1, mid-y1 - margin), stroke: (paint: ink, thickness: 2.0pt, dash: (6pt, 5pt)))
  draw.line(P(x0, mid-y0 + margin), P(x1, mid-y1 + margin), stroke: (paint: ink, thickness: 2.0pt, dash: (6pt, 5pt)))
  // 间隔双箭头与文字
  draw.line(P(ox + 250, mid-y0 - margin - 120), P(ox + 290, mid-y1 - margin - 40), stroke: 2.0pt + ink)
  draw.line(P(ox + 290, mid-y0 - margin - 120), P(ox + 330, mid-y1 - margin - 40), stroke: 2.0pt + ink)
  draw.line(P(ox + 270, mid-y0 - margin - 100), P(ox + 310, mid-y0 - margin - 100), stroke: 1.6pt + ink)
  draw.content(P(ox + 332, oy + 26), anchor: "west", text(size: 15pt, fill: ink)[Margin])
  // 蓝色圆点（左上方）
  let blues = ((70, 190), (92, 132), (128, 148), (150, 80), (182, 100), (196, 172), (160, 230), (108, 210))
  for (i, (bx, by)) in blues.enumerate() {
    let x = ox + bx
    let y = oy + by + (if seed > 1 { 4 * calc.sin(i * 1.3) } else { 0 })
    draw.circle(P(x, y), radius: 8 * u, fill: blue, stroke: 1.0pt + ink)
  }
  // 橙色方块（右下方）
  let oranges = ((270, 130), (318, 126), (346, 154), (360, 214), (300, 244), (248, 276), (370, 264), (330, 180))
  for (i, (bx, by)) in oranges.enumerate() {
    draw.rect(P(ox + bx - 8, oy + by - 8), P(ox + bx + 8, oy + by + 8), fill: orange, stroke: 1.0pt + ink)
  }
  // 支持向量圈（空心黑圈）
  for (bx, by) in ((128, 148), (196, 172), (248, 276), (270, 130), (330, 180)) {
    draw.circle(P(ox + bx, oy + by), radius: 17 * u, stroke: 2.0pt + ink, fill: none)
  }
  // 面板标签
  draw.content(P(ox + 4, oy + 22), anchor: "west", text(size: 16pt, fill: ink)[#label])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  svm(40, 18, 360, 360, "a)", 1.0, margin: 34)
  svm(480, 18, 380, 360, "b)", 2.0, margin: 42)
})
