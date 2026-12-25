// 图 15.08：网络入度与出度的频数直方图（igraph 绘图风格）
// 原图 909×364：左侧入度直方图（mode = "in"），右侧出度直方图（mode = "out"）。
#set page(width: 14.0cm, height: 14.0cm * 364 / 909, margin: 0pt, fill: white)
#set text(font: "Arial", size: 6pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 909.0
#let H = 364.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#1c1c1c")

// 单幅直方图绘制
#let histo(x0, xmax, sx, xs, ys, xticks, yticks, title, xlab, ylab, bars) = {
  let ybase = 292.0
  // 坐标轴
  draw.line(((x0 - 10) * u, -ybase * u), ((x0 + xmax * sx + 10) * u, -ybase * u), stroke: 0.8pt + blk)
  draw.line(((x0 - 10) * u, -55 * u), ((x0 - 10) * u, -ybase * u), stroke: 0.8pt + blk)
  // x 轴刻度
  for t in xticks {
    let tx = x0 + t * sx
    draw.line((tx * u, -ybase * u), (tx * u, -(ybase - 8) * u), stroke: 0.8pt + blk)
    draw.content((tx * u, -(ybase + 14) * u), anchor: "center", text(size: 7.5pt, fill: blk, str(t)))
  }
  // y 轴刻度（标签旋转 -90°）
  for t in yticks {
    let ty = ybase - t * ys
    draw.line(((x0 - 10) * u, -ty * u), ((x0 - 2) * u, -ty * u), stroke: 0.8pt + blk)
    draw.content(((x0 - 26) * u, -ty * u), anchor: "center",
      rotate(-90deg, reflow: true, text(size: 7.2pt, fill: blk, str(t))))
  }
  // 柱形（细窄空心柱）
  for (bx, bh) in bars {
    let px = x0 + bx * sx
    let pw = calc.max(1.2, 4.4) * u
    let top = ybase - bh * ys
    draw.rect((px * u, -top * u), ((px + 3.6) * u, -ybase * u), stroke: 0.5pt + blk, fill: rgb("#d9d9d9"))
  }
  // 标题与轴标题
  draw.content(((x0 + xmax * sx / 2) * u, -18 * u), anchor: "center", text(size: 8.8pt, weight: "bold", fill: blk, title))
  draw.content(((x0 + xmax * sx / 2) * u, -(ybase + 54) * u), anchor: "center", text(size: 7.6pt, fill: blk, xlab))
  draw.content(((x0 - 62) * u, -(ybase / 2 + 12) * u), anchor: "center",
    rotate(-90deg, reflow: true, text(size: 7.6pt, fill: blk, ylab)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左：入度 =====
  // x 轴 0–450，映射 96..446；y 轴 0–350，基线 292，顶 350 对应 y=70
  let bars-l = {
    let arr = ()
    let hs = (330, 30, 15, 10, 7.5, 5.5, 4.2, 3.2, 2.6, 2.0, 1.7, 1.4, 1.2, 1.0, 0.9)
    for k in range(70) {
      let h = if k < hs.len() { hs.at(k) } else { calc.max(0.45, 0.8 * calc.exp(-0.08 * k)) }
      arr.push((k * 5.0, h))
    }
    arr
  }
  histo(96, 450, 350.0 / 450.0, 0, 222.0 / 350.0, (0, 100, 200, 300, 400), (0, 50, 150, 250, 350),
    "Histogram of degree(DLT1, mode = \"in\")", "degree(DLT1, mode = \"in\")", "Frequency", bars-l)

  // ===== 右：出度 =====
  // x 轴 0–105，映射 560..875；y 轴 0–150，基线 292，顶 150 对应 y=108
  let bars-r = {
    let arr = ()
    let hs = (150, 75, 48, 28, 25, 19, 15, 12, 10, 9, 8, 7, 7, 6, 5, 5, 4.5, 4, 3.6, 3.3, 3.0, 2.8, 2.6, 2.4, 2.2, 2.0, 1.8, 1.6, 1.5, 1.4, 1.3, 1.2, 1.1, 1.0)
    for k in range(80) {
      let h = if k < hs.len() { hs.at(k) } else { calc.max(0.35, 0.75 * calc.exp(-0.06 * k)) }
      arr.push((k * 1.25, h))
    }
    arr
  }
  histo(560, 105, 315.0 / 105.0, 0, 184.0 / 150.0, (0, 20, 40, 60, 80, 100), (0, 50, 100, 150),
    "Histogram of degree(DLT1, mode = \"out\")", "degree(DLT1, mode = \"out\")", "Frequency", bars-r)
})
