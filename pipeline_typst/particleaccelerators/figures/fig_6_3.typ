// 图 6.3  经典微加速器中的螺旋加速轨道（(Y, Y') 相平面内的圆族）
// 原图 213×166 px，低分辨率 gnuplot 图；手工重建坐标框、刻度和相切圆族
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 8.6cm, height: 6.7cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.4pt)
#let W = 213
#let H = 166
#let u = 8.6 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")

#let circ(cx, cy, r, n: 72) = range(n + 1).map(i => {
  let t = 2 * calc.pi * i / n
  P(cx + r * calc.cos(t), cy + r * calc.sin(t))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 标题（原图分辨率低，字迹模糊；依图意标注）
  draw.content(P(110, 8), anchor: "center", text(size: 4pt)[Zgoubi: Spop  13-10-2023])
  // 坐标框：左 28，右 197，上 18，下 150
  let x0 = 28
  let x1 = 197
  let y0 = 18
  let y1 = 150
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.45pt), fill: none)
  let xm(v) = x0 + (v + 0.4) / 0.5 * (x1 - x0)
  let ym(v) = y1 - (v + 0.3) / 0.6 * (y1 - y0)
  // 刻度
  for (v, lab) in ((-0.4, "-0.4"), (-0.3, "-0.3"), (-0.2, "-0.2"), (-0.1, "-0.1"), (0.0, "0"), (0.1, "0.1")) {
    draw.line(P(xm(v), y1), P(xm(v), y1 + 2.5), stroke: (paint: blk, thickness: 0.35pt))
    draw.content(P(xm(v), y1 + 6), anchor: "center", text(size: 3.6pt)[#lab])
  }
  for (v, lab) in ((-0.3, "-0.3"), (-0.2, "-0.2"), (-0.1, "-0.1"), (0.0, "0"), (0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3")) {
    if v <= 0.25 {
      draw.line(P(x0, ym(v)), P(x0 - 2.5, ym(v)), stroke: (paint: blk, thickness: 0.35pt))
      draw.content(P(x0 - 4, ym(v)), anchor: "east", text(size: 3.6pt)[#lab])
    }
  }
  // 相切圆族：圆心随半径向左移动，全部在 x≈0.05 处相切
  for k in range(0, 11) {
    let rx = 0.012 + k * 0.0115
    let ry = rx * 1.85
    let cx = 0.055 - rx
    let pts = range(0, 73).map(i => {
      let t = 2 * calc.pi * i / 72
      P(xm(cx + rx * calc.cos(t)), ym(ry * calc.sin(t)))
    })
    draw.line(..pts, stroke: (paint: blk, thickness: 0.7pt))
  }
  // 中心参考虚线
  draw.line(P(xm(0.0), ym(0)), P(xm(0.055), ym(0)), stroke: (paint: blk, thickness: 0.4pt, dash: "dotted"))
  // 轴标
  draw.content(P(112, 158), anchor: "center", text(size: 4.2pt)[Y (cm)])
  draw.content(P(8, 82), anchor: "center", rotate(-90deg, reflow: true, text(size: 4.2pt)[Y' (mr)]))
})
