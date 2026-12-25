// 图 11.20 普通透镜聚焦（左）与自聚焦 GRIN 透镜声线分布（右）示意
#set page(width: 14cm, height: 3.04cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1118
#let H = 243
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#2c3fa8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：远场物体 → 透镜 → 焦点 =====
  draw.content(P(160, 28), anchor: "center", text(size: 12pt, fill: blue)[远处物体])
  draw.line(P(40, 28), P(14, 28), stroke: 1.4pt + blue, mark: (end: "stealth", fill: blue, scale: 0.7))
  // 8 条水平平行声线
  let fy = (55, 82, 108, 135, 162, 188, 215, 240)
  let f0 = 135
  for y in fy {
    draw.line(P(35, y), P(392, y), stroke: 1.4pt + ink)
    // 透镜后到焦点的虚线
    draw.line(P(392, y), P(600, f0), stroke: 1.3pt + ink, dash: "dashed")
    // 焦点后的发散虚线
    draw.line(P(600, f0), P(680, f0 + (y - f0) * 0.55), stroke: 1.3pt + ink, dash: "dashed")
  }
  // 透镜（双凸椭圆）
  let lens = ()
  for k in range(41) {
    let t = k / 40
    let y = 25 + 220 * t
    let dy = (t - 0.5) * 2
    lens.push(P(425 + 26 * (1 - dy * dy), y))
  }
  for k in range(41) {
    let t = k / 40
    let y = 245 - 220 * t
    let dy = (t - 0.5) * 2
    lens.push(P(425 - 26 * (1 - dy * dy), y))
  }
  draw.line(..lens, close: true, fill: white, stroke: 1.6pt + ink)
  // 透镜竖直虚线、焦点竖直线
  draw.line(P(425, 5), P(425, 245), stroke: 1.1pt + ink, dash: "dashed")
  draw.line(P(600, 75), P(600, 235), stroke: 1.1pt + ink, dash: "dashed")
  draw.content(P(600, 32), anchor: "center", text(size: 12pt, fill: blue)[焦])
  draw.content(P(600, 58), anchor: "center", text(size: 12pt, fill: blue)[点])
  draw.content(P(480, 240), anchor: "center", text(size: 12pt, fill: blue)[透镜])
  draw.line(P(465, 228), P(438, 205), stroke: 1.2pt + blue, mark: (end: "stealth", fill: blue, scale: 0.7))
  // ===== 右：GRIN 透镜剖面 =====
  // 灰度梯度方块
  let n = 22
  for k in range(n) {
    let t = k / (n - 1)
    let c = luma(70 + 150 * calc.sin(calc.pi * t))
    draw.rect(P(862, 20 + t * 220), P(1110, 20 + (t + 1 / n) * 220), fill: c, stroke: none)
  }
  // 右侧汇聚的 8 条弯曲声线
  let ys = (55, 82, 108, 135, 162, 188, 215, 240)
  for y in ys {
    let pts = ()
    for k in range(31) {
      let t = k / 30
      let x = 835 + (1100 - 835) * t
      pts.push(P(x, y + (135 - y) * t * t))
    }
    draw.line(..pts, stroke: 1.3pt + ink, smooth: true)
  }
  draw.content(P(1000, 274), anchor: "center", text(size: 10pt)[SELFOC 梯度折射率透镜剖面])
})
