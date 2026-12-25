// 图 13.3　CodIA 作为自动编码器与编码助手对 CNAE-2025 小类代码（上）与门类代码（下）的结果
// 两幅 Precision–Recall 散点图，点颜色表示 Avg. Num. Output Codes（黑→红→黄）；
// 蓝色十字与文字标注阈值 0.8 / 0.5 / 0.25 / 0.1 / 0.01，右上角为大圆点。
#set page(width: 15cm, height: 15cm * 1380 / 1382, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 1380
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

// 黑→红→橙→黄 连续色标
#let heat(t) = {
  let r = if t < 0.35 { 90 + (t / 0.35) * 140 } else { 230 }
  let g = if t < 0.35 { 25 + (t / 0.35) * 45 } else if t < 0.75 { 70 + ((t - 0.35) / 0.4) * 115 } else { 185 + ((t - 0.75) / 0.25) * 35 }
  let b = if t < 0.35 { 25 } else if t < 0.75 { 25 + ((t - 0.35) / 0.4) * 30 } else { 55 + ((t - 0.75) / 0.25) * 50 }
  rgb(r / 2.55 * 1%, g / 2.55 * 1%, b / 2.55 * 1%)
}

#let pr-panel(y0, y1, title, cbar-max, branch) = {
  let x0 = 95
  let x1 = 1200
  let Y(v) = y1 - (v - 0.5) / 0.5 * (y1 - y0)
  // 横轴采用原图的类对数刻度：按刻度值分段线性定位
  let tv = (0.20, 0.60, 0.80, 0.90, 0.95, 0.975, 0.99, 0.997, 1.0)
  let tp = (0.0, 0.28, 0.43, 0.52, 0.61, 0.70, 0.80, 0.90, 1.0)
  let X(v) = {
    let uu = 0.0
    for k in range(1, 9) {
      if v >= tv.at(k - 1) and v <= tv.at(k) {
        uu = tp.at(k - 1) + (v - tv.at(k - 1)) / (tv.at(k) - tv.at(k - 1)) * (tp.at(k) - tp.at(k - 1))
      }
    }
    x0 + uu * (x1 - x0)
  }
  draw.content(P((x0 + x1) / 2, y0 - 28), text(size: 11.5pt, fill: luma(15), title))
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.7pt + luma(55))
  // 纵轴刻度（0.5–1.0）与网格
  let ylabs = ("0.5", "0.6", "0.7", "0.8", "0.9", "1.0")
  for k in range(0, 6) {
    let v = 0.5 + k * 0.1
    let yy = Y(v)
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.5pt + luma(215))
    draw.content(P(x0 - 9, yy), anchor: "east", text(size: 8.0pt, fill: luma(25))[#(ylabs.at(k))])
  }
  // 横轴刻度（近对数刻度分布）
  let xt = ((0.20, "0.200"), (0.60, "0.600"), (0.80, "0.800"), (0.90, "0.900"), (0.95, "0.950"), (0.975, "0.975"), (0.99, "0.990"), (0.997, "0.997"), (1.0, "1.000"))
  for (v, lab) in xt {
    let xx = X(v)
    draw.line(P(xx, y0), P(xx, y1), stroke: 0.5pt + luma(220))
    draw.content(P(xx, y1 + 17), text(size: 7.6pt, fill: luma(25), lab))
  }
  draw.content(P(30, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 9.6pt, fill: luma(20))[Precision]))
  draw.content(P((x0 + x1) / 2, y1 + 48), text(size: 8.6pt, fill: luma(20))[Recall])

  // 主分支（upper）与次分支（lower）散点
  for i in range(1, 150) {
    let t = i / 149
    let r = 0.20 + 0.80 * t
    let p = branch.at(0) - branch.at(1) * t + branch.at(2) * calc.exp(-calc.pow((t - 0.72) / 0.10, 2)) + 0.012 * calc.sin(i * 2.1)
    let hv = 0.05 + 0.35 * t
    draw.circle(P(X(r), Y(p)), radius: 3.2 * u, fill: heat(hv), stroke: none)
  }
  // 下方分支
  for i in range(1, 70) {
    let t = i / 69
    let r = 0.45 + 0.50 * t
    let p = calc.max(0.502, branch.at(3) - branch.at(4) * t)
    draw.circle(P(X(r), Y(p)), radius: 2.6 * u, fill: heat(0.05), stroke: none)
  }
  // 召回接近 1 处的一列大圆点（黄色/红色）
  for (vy, rr, hv) in ((branch.at(5), 6.5, 0.85), (branch.at(5) - 0.03, 5.5, 0.55), (branch.at(5) - 0.06, 6.0, 0.50), (branch.at(5) - 0.09, 5.0, 0.45)) {
    for k in range(4) {
      draw.circle(P(X(1.0) - 3, Y(vy - k * 0.012)), radius: rr * 0.55 * u, fill: heat(hv), stroke: none)
    }
  }
  // 蓝色十字阈值标注
  let marks = branch.at(6)
  for (vx, vy, lab) in marks {
    let xx = X(vx)
    let yy = Y(vy)
    draw.line(P(xx - 7, yy), P(xx + 7, yy), stroke: 0.7pt + rgb("#2a3ab0"))
    draw.line(P(xx, yy - 7), P(xx, yy + 7), stroke: 0.7pt + rgb("#2a3ab0"))
    let at-edge = vx >= 0.99
    draw.content(P(if at-edge { xx - 10 } else { xx + 10 }, yy - 6), anchor: if at-edge { "east" } else { "west" }, text(size: 6.6pt, fill: rgb("#2a3ab0"), lab))
  }

  // 右侧色标
  let bx = 1240
  let n = 48
  let bh = (y1 - y0) / n
  for k in range(n) {
    draw.rect(P(bx, y0 + k * bh), P(bx + 26, y0 + (k + 1) * bh), fill: heat(1 - k / (n - 1)), stroke: none)
  }
  draw.rect(P(bx, y0), P(bx + 26, y1), fill: none, stroke: 0.5pt + luma(80))
  draw.content(P(bx + 100, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 8.4pt, fill: luma(20))[Avg. Num. Output Codes]))
  for k in range(0, 8) {
    let val = 2 + k * 2
    if val <= cbar-max {
      draw.content(P(bx + 30, y1 - (val - 1) / (cbar-max - 1) * (y1 - y0)), anchor: "west", text(size: 7.4pt, fill: luma(25))[#val])
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 上：CNAE-2025 class（纵轴 0.5–1.0，主曲线 0.85→0.64→0.70）
  pr-panel(50, 610, [Precision vs Recall for CNAE-2025 class], 13, (0.86, 0.28, 0.12, 0.74, 0.55, 0.78, ((0.30, 0.79, "0.8"), (0.885, 0.605, "0.25"), (0.885, 0.575, "0.25"), (0.965, 0.615, "0.1"), (0.965, 0.54, "0.1"), (1.0, 0.79, "0.01"), (1.0, 0.54, "0.01"))))
  // 下：CNAE-2025 section（主曲线 0.97→0.88→0.86）
  pr-panel(740, 1300, [Precision vs Recall for CNAE-2025 section], 15, (0.955, 0.135, 0.09, 0.83, 0.38, 0.90, ((0.335, 0.935, "0.8"), (0.88, 0.842, "0.25"), (0.88, 0.80, "0.25"), (0.965, 0.848, "0.1"), (0.965, 0.80, "0.1"), (1.0, 0.90, "0.01"), (1.0, 0.79, "0.01"))))
})
