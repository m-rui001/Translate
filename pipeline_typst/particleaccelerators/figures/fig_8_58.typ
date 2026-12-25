// 图 8.58  61 条轨迹的 s_z 随动能 Kinetic Energy 的阶梯式去极化演化
// 原图 1063×730 px，单面板多曲线 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.61cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1063
#let H = 730
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let red = rgb("#c02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 95
  let x1 = 950
  let y0 = 45
  let y1 = 640
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(e) = x0 + (e - 0.2) / 0.8 * (x1 - x0)
  let ym(v) = y1 - (v + 1.05) / 2.1 * (y1 - y0)
  for i in range(0, 9) {
    let e = 0.2 + i * 0.1
    draw.line(P(xm(e), y1), P(xm(e), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(e), y1 + 22), anchor: "center", text(size: 9pt)[#calc.round(e, digits: 1)])
  }
  for (v, lab) in ((-1.0, "-1.0"), (-0.5, "-0.5"), (0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 9pt)[#lab])
  }
  // 61 条轨迹：在若干共振能量处依次下降（0.3, 0.42, 0.55, 0.62, 0.75, 0.88）
  let res = (0.30, 0.42, 0.55, 0.62, 0.75, 0.88)
  for k in range(0, 61) {
    let idx = calc.rem(k, 6)
    let e0 = res.at(idx) + (k - idx) / 6 * 0.004
    let pts = range(0, 180).map(i => {
      let e = 0.2 + i / 179 * 0.8
      let v = 1.0
      for (j, rj) in res.enumerate() {
        let thr = rj + (k * 0.0012)
        let drop = 2.0 / res.len()
        v = v - drop / (1 + calc.exp(-(e - thr) * 60))
      }
      P(xm(e), ym(calc.max(-1.02, calc.min(1.02, v))))
    })
    draw.line(..pts, stroke: (paint: red, thickness: 0.42pt))
  }
  draw.content(P(522, 690), anchor: "center", text(size: 12pt)[动能 (GeV)])
  draw.content(P(38, 340), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$s_z$]))
  draw.content(P(520, 24), anchor: "center", text(size: 10pt)[Zgoubi / Zpop])
})
