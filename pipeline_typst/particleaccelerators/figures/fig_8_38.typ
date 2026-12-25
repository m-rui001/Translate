// 图 8.38  七条自旋轨迹 s_z 随圈数 Turn 的演化：约 7800 圈处发生共振跃迁到不同平台
// 原图 1063×764 px，单面板多曲线 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 10.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1063
#let H = 764
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 90
  let x1 = 990
  let y0 = 45
  let y1 = 650
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(t) = x0 + t / 20000 * (x1 - x0)
  let ym(v) = y1 - (v + 1.1) / 2.2 * (y1 - y0)
  for i in range(0, 5) {
    draw.line(P(xm(i * 5000), y1), P(xm(i * 5000), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i * 5000), y1 + 22), anchor: "center", text(size: 10pt)[#(i * 5000)])
  }
  for (v, lab) in ((-1.0, "-1.0"), (-0.5, "-0.5"), (0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 10pt)[#lab])
  }
  // 七条轨迹：从 +1 起，约 7700 圈处跃迁到不同平台
  let plats = (1.0, 0.9, 0.8, 0.2, -0.38, -0.78, -0.97)
  for (k, pf) in plats.enumerate() {
    let pts = range(0, 400).map(i => {
      let t = i / 399 * 19500
      let sig = 1 / (1 + calc.exp((t - 7700) / 160))
      let base = pf + (1 - pf) * sig * 1.0
      let win = calc.exp(-calc.pow((t - 7700) / 420, 2))
      let osc = 0.13 * win * calc.sin((t - 7700) * 0.0065 + k * 0.15)
      P(xm(t), ym(calc.max(-1.1, calc.min(1.1, base + osc))))
    })
    draw.line(..pts, stroke: (paint: blk, thickness: 0.45pt))
  }
  // 顶部标题与轴标
  draw.content(P(540, 20), anchor: "center", text(size: 12pt)[Zgoubi  13-10-2023])
  draw.content(P(540, 700), anchor: "center", text(size: 12pt)[圈数])
  draw.content(P(30, 340), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$s_z$]))
})
