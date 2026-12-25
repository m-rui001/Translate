// ============================================================
// 图 19-5：三幅加权 FLIP 误差直方图（A 绿、B 蓝、底部叠加）
// 每幅标出均值、加权中位数、第一/第三四分位数、最小/最大值。
// 柱高按原图分布形状重建。坐标沿用原图 860×700 像素。
// ============================================================
#set page(width: 860pt, height: 700pt, margin: 0pt)
#set text(font: ("DejaVu Sans", "Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let greenbar = rgb(160, 200, 55)
#let bluebar = rgb(70, 130, 210)
#let redline = rgb(215, 40, 45)
#let purline = rgb(120, 70, 150)
#let grayline = rgb(150, 150, 150)

// 通用坐标框：x0..x1, y0..y1，ymax 为最大计数，y 轴刻度步长
#let frame(x0, y0, x1, y1, ymax, ystep, fs: 11pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.2pt + black)
  let ny = int(ymax / ystep)
  for k in range(ny + 1) {
    let v = k * ystep
    let y = y1 - (y1 - y0) * v / ymax
    draw.line(P(x0, y), P(x0 + 5, y), stroke: 1pt + black)
    draw.content(P(x0 - 6, y), anchor: "east", text(size: fs)[#v])
  }
  for k in range(6) {
    let v = k * 0.2
    let x = x0 + (x1 - x0) * v
    draw.line(P(x, y1), P(x, y1 - 5), stroke: 1pt + black)
    draw.content(P(x, y1 + 14), anchor: "center", text(size: fs)[#calc.round(v, digits: 1)])
  }
}

// 绘图柱高函数（近似原图的双峰分布）
#let hA(v) = {
  if v < 0.08 { 50 }
  else if v < 0.2 { 500 * ((v - 0.08) / 0.12) }
  else if v < 0.5 { 500 + 8000 * calc.pow((v - 0.2) / 0.3, 1.3) }
  else if v < 0.75 { 9500 - 1500 * (v - 0.5) / 0.25 }
  else if v < 0.93 { 8000 - 4500 * (v - 0.75) / 0.18 }
  else if v < 0.96 { 3500 }
  else if v < 0.99 { 19000 }
  else { 9000 }
}
#let hB(v) = {
  if v < 0.08 { 30 }
  else if v < 0.2 { 250 * ((v - 0.08) / 0.12) }
  else if v < 0.5 { 250 + 9600 * calc.pow((v - 0.2) / 0.3, 1.1) }
  else if v < 0.65 { 9850 - 1300 * (v - 0.5) / 0.15 }
  else if v < 0.8 { 7500 - 1500 * (v - 0.65) / 0.15 }
  else if v < 0.9 { 5500 - 2000 * (v - 0.8) / 0.1 }
  else if v < 0.94 { 3000 }
  else if v < 0.97 { 6000 }
  else if v < 0.995 { 21300 }
  else { 9000 }
}

// 带竖线与统计标注的面板
#let hist-panel(x0, y0, x1, y1, ymax, ystep, hfun, col, title, stats, fs-title: 14pt) = {
  draw.content(P((x0 + x1) / 2, y0 - 16), anchor: "center", text(size: fs-title)[#title])
  frame(x0, y0, x1, y1, ymax, ystep, fs: 11pt)
  let nb = 82
  for i in range(nb) {
    let v0 = i / nb
    let v1 = (i + 1) / nb
    let vmid = (v0 + v1) / 2
    let h = calc.min(ymax, hfun(vmid))
    let xa = x0 + (x1 - x0) * v0
    let xb = x0 + (x1 - x0) * v1
    let y = y1 - (y1 - y0) * h / ymax
    draw.rect(P(xa + 0.5, y), P(xb - 0.3, y1), fill: col, stroke: none)
  }
  // y 轴标题
  draw.content(P(x0 - 38, (y0 + y1) / 2), anchor: "center",
    text(size: 12pt, rotate(-90deg, reflow: true)[Weighted FLIP sum per megapixel]))
  // x 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 36), anchor: "center", text(size: 12pt)[FLIP error])
  // 统计竖线与文字
  let xof(v) = x0 + (x1 - x0) * v
  let (mean, med, q1, q3, vmin, vmax) = stats
  draw.line(P(xof(mean), y0), P(xof(mean), y1), stroke: 1.5pt + redline)
  draw.line(P(xof(med), y0), P(xof(med), y1), stroke: 1.5pt + grayline)
  draw.line(P(xof(q1), y0), P(xof(q1), y1), stroke: 1.5pt + purline)
  draw.line(P(xof(q3), y0), P(xof(q3), y1), stroke: 1.5pt + purline)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(860, 700), fill: white, stroke: none)

  // ---------- 左上（A，绿色）----------
  hist-panel(52, 44, 396, 238, 25000, 5000, hA, greenbar, [Weighted FLIP Histogram],
    (0.5239, 0.4979, 0.4842, 0.7865, 0.0000, 0.9933))
  let tx = 285
  draw.content(P(tx, 62), anchor: "west", text(size: 10.5pt, fill: redline)[Mean: 0.5239])
  draw.content(P(tx, 80), anchor: "west", text(size: 10.5pt, fill: rgb(110, 110, 110))[Weighted median: 0.4979])
  draw.content(P(tx, 98), anchor: "west", text(size: 10.5pt, fill: purline)[First weighted quartile: 0.4842])
  draw.content(P(tx, 116), anchor: "west", text(size: 10.5pt, fill: purline)[Third weighted quartile: 0.7865])
  draw.content(P(tx + 52, 134), anchor: "west", text(size: 10.5pt)[Min: 0.0000])
  draw.content(P(tx + 52, 152), anchor: "west", text(size: 10.5pt)[Max: 0.9933])

  // ---------- 右上（B，蓝色）----------
  hist-panel(498, 44, 842, 238, 25000, 5000, hB, bluebar, [Weighted FLIP Histogram],
    (0.5253, 0.4925, 0.4844, 0.7816, 0.0000, 0.9957))
  let ux = 735
  draw.content(P(ux, 62), anchor: "west", text(size: 10.5pt, fill: redline)[Mean: 0.5253])
  draw.content(P(ux, 80), anchor: "west", text(size: 10.5pt, fill: rgb(110, 110, 110))[Weighted median: 0.4925])
  draw.content(P(ux, 98), anchor: "west", text(size: 10.5pt, fill: purline)[First weighted quartile: 0.4844])
  draw.content(P(ux, 116), anchor: "west", text(size: 10.5pt, fill: purline)[Third weighted quartile: 0.7816])
  draw.content(P(ux + 52, 134), anchor: "west", text(size: 10.5pt)[Min: 0.0000])
  draw.content(P(ux + 52, 152), anchor: "west", text(size: 10.5pt)[Max: 0.9957])

  // ---------- 底部（叠加）----------
  draw.content(P(430, 248), anchor: "center", text(size: 16pt)[Weighted FLIP Histogram])
  // 坐标框
  let bx0 = 188; let by0 = 312; let bx1 = 738; let by1 = 622
  draw.rect(P(bx0, by0), P(bx1, by1), fill: white, stroke: 1.4pt + black)
  for k in range(6) {
    let v = k * 5000
    let y = by1 - (by1 - by0) * v / 25000
    draw.line(P(bx0, y), P(bx0 + 6, y), stroke: 1pt + black)
    draw.content(P(bx0 - 6, y), anchor: "east", text(size: 12pt)[#v])
  }
  for k in range(6) {
    let v = k * 0.2
    let x = bx0 + (bx1 - bx0) * v
    draw.line(P(x, by1), P(x, by1 - 6), stroke: 1pt + black)
    draw.content(P(x, by1 + 16), anchor: "center", text(size: 12pt)[#calc.round(v, digits: 1)])
  }
  draw.content(P(bx0 - 40, (by0 + by1) / 2), anchor: "center",
    text(size: 14pt, rotate(-90deg, reflow: true)[Weighted FLIP sum per megapixel]))
  draw.content(P((bx0 + bx1) / 2, by1 + 42), anchor: "center", text(size: 14pt)[FLIP error])
  // 叠加柱
  let nb = 110
  for i in range(nb) {
    let v0 = i / nb; let v1 = (i + 1) / nb; let vm = (v0 + v1) / 2
    let xa = bx0 + (bx1 - bx0) * v0; let xb = bx0 + (bx1 - bx0) * v1
    let ha = calc.min(25000, hA(vm)); let hb = calc.min(25000, hB(vm))
    let ya = by1 - (by1 - by0) * ha / 25000
    let yb = by1 - (by1 - by0) * hb / 25000
    draw.rect(P(xa + 0.4, ya), P(xb - 0.2, by1), fill: greenbar.transparentize(30%), stroke: none)
    draw.rect(P(xa + 0.4, yb), P(xb - 0.2, by1), fill: bluebar.transparentize(40%), stroke: none)
    draw.rect(P(xa, ya), P(xb, by1), stroke: 0.35pt + rgb(50, 110, 50), fill: none)
  }
  // 竖线（均值 A/B 及四分位）
  for v in (0.4842, 0.5239, 0.5253, 0.4862, 0.7816) {
    let x = bx0 + (bx1 - bx0) * v
    draw.line(P(x, by0), P(x, by1), stroke: 1pt + rgb(120, 70, 150))
  }
  draw.line(P(bx0 + (bx1 - bx0) * 0.5239, by0), P(bx0 + (bx1 - bx0) * 0.5239, by1), stroke: 1.4pt + redline)
  // 均值图例
  draw.content(P(640, 340), anchor: "west", text(size: 15pt, fill: greenbar.darken(25%))[Mean A: 0.5239])
  draw.content(P(640, 362), anchor: "west", text(size: 15pt, fill: bluebar)[Mean B: 0.5253])

  draw.line(P(14, 686), P(846, 686), stroke: 4pt + rgb(0, 71, 49))
})
