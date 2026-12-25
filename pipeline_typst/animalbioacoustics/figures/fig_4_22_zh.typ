// 图 4.22 四个阵列通道的宽带功率谱（红色星号标出主峰位于约 41.8 Hz）
#set page(width: 12cm, height: 6.07cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 784
#let H = 398
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(215)
#let red = rgb("#d02020")

// 红色星号
#let star(x, y) = {
  for a in (0deg, 60deg, 120deg) {
    draw.line(P(x - calc.cos(a) * 10, y - calc.sin(a) * 10), P(x + calc.cos(a) * 10, y + calc.sin(a) * 10), stroke: 1.8pt + red)
  }
}

// 子图
#let sub(ox, oy, w, h, ymin, ymax, label, x0, x1) = {
  draw.rect(P(ox, oy), P(ox + w, oy + h), fill: white, stroke: 0.7pt + ink)
  // 网格：y 每 10 dB，x 每 5
  for v in range(0, 11) {
    let yy = oy + h - v / 10 * h
    let db = ymin + v / 10 * (ymax - ymin)
    draw.line(P(ox, yy), P(ox + w, yy), stroke: 0.3pt + gl)
  }
  for k in range(0, 7) {
    let x = ox + k / 6 * w
    draw.line(P(x, oy), P(x, oy + h), stroke: 0.3pt + gl)
    if k >= 1 and k <= 5 {
      draw.content(P(x, oy + h + 14), anchor: "center", text(size: 10pt, fill: ink)[#(x0 + k * (x1 - x0) / 6)])
    }
  }
  draw.content(P(ox + 40, oy - 4), anchor: "west", text(size: 14pt, fill: ink)[#label])
  // y 轴标签
  let nlab = calc.floor((ymax - ymin) / 10)
  for k in range(0, 3) {
    let v = ymin + k * (ymax - ymin) / (nlab)
    let yy = oy + h - k / nlab * h
    draw.content(P(ox - 8, yy), anchor: "east", text(size: 10pt, fill: ink)[#v])
  }
  draw.content(P(ox - 46, oy + h / 2), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[宽带功率 [dB]]))
}

// 折线频谱：基线 + 峰
#let trace(ox, oy, w, h, ymin, ymax, fpeak, peakval, seed) = {
  let pts = ()
  for i in range(0, 261) {
    let t = i / 260
    let f = 32.5 + t * 15
    let base = ymin + 0.30 * (ymax - ymin) + 0.06 * (ymax - ymin) * (calc.sin(i * 0.41 + seed) + 0.7 * calc.sin(i * 0.93 + seed * 2) + 0.5 * calc.sin(i * 1.9 + seed))
    let pk = (peakval - ymin) * 0.82 * calc.exp(-calc.pow((f - fpeak) / 0.32, 2))
    let shoulder = 0.10 * (ymax - ymin) * calc.exp(-calc.pow((f - fpeak + 0.9) / 0.7, 2))
    let v = base + pk + shoulder
    // 右侧跌落
    if f > fpeak + 1.2 { v -= (f - fpeak - 1.2) * 1.1 * (ymax - ymin) / 30 }
    v = calc.max(ymin + 1, calc.min(v, ymax - 1))
    pts.push(P(ox + t * w, oy + h - (v - ymin) / (ymax - ymin) * h))
  }
  draw.line(..pts, stroke: 1.2pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let w = 365
  let h = 175
  // a) 左上
  sub(45, 10, w, h, 95, 135, "a)", 32.5, 47.5)
  trace(45, 10, w, h, 95, 135, 41.8, 134, 1.0)
  star(45 + (41.8 - 32.5) / 15 * w, 10 + 2)
  // b) 右上
  sub(425, 10, w, h, 95, 145, "b)", 32.5, 47.5)
  trace(425, 10, w, h, 95, 145, 41.8, 145, 2.1)
  star(425 + (41.8 - 32.5) / 15 * w, 10 + 2)
  // c) 左下
  sub(45, 213, w, h, 65, 115, "c)", 32.5, 47.5)
  trace(45, 213, w, h, 65, 115, 41.8, 113, 3.3)
  star(45 + (41.8 - 32.5) / 15 * w, 213 + 2)
  // d) 右下
  sub(425, 213, w, h, 70, 110, "d)", 32.5, 47.5)
  trace(425, 213, w, h, 70, 110, 41.8, 108, 4.7)
  star(425 + (41.8 - 32.5) / 15 * w, 213 + 2)
})
