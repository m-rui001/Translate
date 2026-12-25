// 图 8.44  多条自旋轨迹在长圈数范围内的准水平漂移（分段振荡与间隙）
// 原图 1065×715 px，单面板多曲线 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1065
#let H = 715
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 90
  let x1 = 960
  let y0 = 45
  let y1 = 620
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(t) = x0 + t / 300000 * (x1 - x0)
  let ym(v) = y1 - (v - 0.984) / 0.016 * (y1 - y0)
  for i in range(0, 7) {
    draw.line(P(xm(i * 50000), y1), P(xm(i * 50000), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i * 50000), y1 + 22), anchor: "center", text(size: 10pt)[#(i * 50000)])
  }
  for (v, lab) in ((0.984, "0.984"), (0.986, "0.986"), (0.988, "0.988"), (0.99, "0.99"), (0.992, "0.992"), (0.994, "0.994"), (0.996, "0.996"), (0.998, "0.998"), (1.0, "1.0")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 9pt)[#lab])
  }
  // 七组准水平曲线，每组由若干振荡段组成，中间有间隙
  let levels = (0.9995, 0.9965, 0.9943, 0.9922, 0.9906, 0.9886, 0.9868, 0.9986)
  for (k, lv) in levels.enumerate() {
    for (seg, (ta, tb)) in ((0, (0, 60000)), (1, (80000, 130000)), (2, (150000, 220000)), (3, (230000, 295000)), (4, (12000, 30000))) {
      let pts = range(0, 160).map(i => {
        let t = ta + i / 159 * (tb - ta)
        let v = lv + 0.0007 * calc.sin(t * 0.00035 + k * 1.1) + 0.00025 * calc.sin(t * 0.0011 + k)
        P(xm(t), ym(v))
      })
      draw.line(..pts, stroke: (paint: blk, thickness: 0.55pt))
    }
  }
  draw.content(P(520, 680), anchor: "center", text(size: 12pt)[圈数])
  draw.content(P(30, 330), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$abs(S_z)$]))
})
