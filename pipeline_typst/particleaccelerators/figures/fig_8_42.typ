// 图 8.42  41 条轨迹的自旋分量 s_z 随圈数的演化（不同动量偏移导致共振时刻分散）
// 原图 1057×718 px，单面板多曲线 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.5cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1057
#let H = 718
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 90
  let x1 = 960
  let y0 = 45
  let y1 = 640
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(t) = x0 + t / 10000 * (x1 - x0)
  let ym(v) = y1 - (v + 1.05) / 2.1 * (y1 - y0)
  for i in (0, 2, 4, 6, 8, 10) {
    draw.line(P(xm(i * 1000), y1), P(xm(i * 1000), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i * 1000), y1 + 22), anchor: "center", text(size: 10pt)[#(i * 1000)])
  }
  for (v, lab) in ((-1.0, "-1.0"), (-0.5, "-0.5"), (0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 10pt)[#lab])
  }
  // 41 条振荡轨迹：起始于 +1（t=0），在各自时刻翻转至 -1 并多次振荡
  for k in range(0, 41) {
    let off = (k - 20) * 0.55
    let pts = range(0, 500).map(i => {
      let t = i / 499 * 9900
      // 相位随 t 线性增长，频率与动量偏移有关
      let ph = (t - 4300 - off * 400) * 0.00045 * (1 + off * 0.004) + 0.0
      let v = calc.cos(ph) - 0.06 * calc.sin(ph * 0.3 + k)
      P(xm(t), ym(calc.max(-1.05, calc.min(1.05, v))))
    })
    draw.line(..pts, stroke: (paint: blk, thickness: 0.4pt))
  }
  draw.content(P(520, 690), anchor: "center", text(size: 12pt)[圈数])
  draw.content(P(30, 340), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$s_z$]))
  draw.content(P(520, 24), anchor: "center", text(size: 10pt)[Zgoubi / Zpop])
})
