// 图 7.31 三个站点（LaLama / q1400 / q900）的平均生物声学指数 BI 与 ACI 日变化
#set page(width: 15.4cm, height: 5.9cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1244
#let H = 477
#let u = 15.4 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(230)
#let red = rgb("#e08a8a")
#let green = rgb("#2a9a5a")
#let blue = rgb("#5a7ab5")

// 指数日变化曲线：yfun(t 0..1, site) 返回归一化 0..1
#let panel(x0, y0, x1, y1, title, ylab, ymin, ymax, ytick, site-curves, vshift) = {
  draw.content(P((x0 + x1) / 2, y0 - 22), anchor: "center", text(size: 12pt, fill: ink)[#title])
  // 网格
  for i in range(0, 6) {
    draw.line(P(x0, y0 + i / 5 * (y1 - y0)), P(x1, y0 + i / 5 * (y1 - y0)), stroke: 0.4pt + gl)
  }
  for i in range(0, 5) {
    draw.line(P(x0 + i / 4 * (x1 - x0), y0), P(x0 + i / 4 * (x1 - x0), y1), stroke: 0.4pt + gl)
  }
  // 轴刻度
  for (i, s) in ((0, "0"), (1, "05:00"), (2, "10:00"), (3, "15:00"), (4, "20:00")) {
    draw.content(P(x0 + i / 4 * (x1 - x0), y1 + 18), anchor: "center", text(size: 9pt, fill: ink)[#s])
  }
  draw.content(P((x0 + x1) / 2, y1 + 40), anchor: "center", text(size: 10pt, fill: ink)[时间（h）])
  for i in range(0, 4) {
    let v = ymin + i * ytick
    if v <= ymax + 1e-6 {
      draw.content(P(x0 - 10, y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)), anchor: "east", text(size: 9pt, fill: ink)[#v])
    }
  }
  draw.content(P(x0 - 46, (y0 + y1) / 2), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[#ylab]))
  // 曲线
  for (col, seed) in site-curves {
    let pts = ()
    for i in range(0, 301) {
      let t = i / 300
      // t 0..1 → 24 h
      let base = if t < 0.21 { 0.10 } else if t < 0.42 { 0.48 } else if t < 0.80 { 0.42 } else if t < 0.88 { 0.47 } else { 0.10 }
      let noise = 0.025 * calc.sin(i * 1.7 + seed) + 0.018 * calc.sin(i * 4.1 + seed * 2) + 0.012 * calc.sin(i * 9.3 + seed * 3)
      let v = base + noise
      // 大峰在 t≈0.21 与 0.84
      v += 0.12 * calc.exp(-calc.pow((t - 0.21) / 0.012, 2))
      v += 0.06 * calc.exp(-calc.pow((t - 0.84) / 0.010, 2))
      if seed == 2.0 { v += 0.03 * calc.sin(i * 0.4) * (if t > 0.2 and t < 0.85 { 1 } else { 0 }) }
      pts.push(P(x0 + t * (x1 - x0), y1 - calc.max(0, calc.min(1, v)) * (y1 - y0) * 0.95))
    }
    draw.line(..pts, stroke: 1.2pt + col)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左：Mean BI
  panel(96, 44, 545, 396, "三站点平均 BI", "平均 BI", 2, 16, 4, ((red, 1.0), (green, 2.0), (blue, 3.0)), 0)
  // 右：Mean ACI
  panel(640, 44, 1088, 396, "三站点平均 ACI", "平均 ACI", 0.745, 0.772, 0.01, ((red, 1.0), (green, 2.0), (blue, 3.0)), 0)
  // 图例（右侧）
  draw.content(P(1098, 120), anchor: "west", text(size: 9pt, fill: ink)[站点])
  for (i, (col, txt)) in ((red, "LaLama"), (green, "q1400"), (blue, "q900")).enumerate() {
    let y = 146 + i * 22
    draw.line(P(1098, y), P(1124, y), stroke: 1.4pt + col)
    draw.content(P(1128, y), anchor: "west", text(size: 8.4pt, fill: ink)[#txt])
  }
})
