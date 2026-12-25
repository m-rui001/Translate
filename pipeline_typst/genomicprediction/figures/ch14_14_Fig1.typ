// 图 14.1：周期 4 的 Fourier 基前五个元素在区间 (0, 8) 上的图
#import "../fig_common.typ": *
#let W = 1381
#let H = 970
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 105.0
  let x1 = 1310.0
  let y0 = 50.0
  let y1 = 820.0
  let xm(t) = x0 + t / 8 * (x1 - x0)
  let ym(v) = y1 - (v + 0.75) / 1.5 * (y1 - y0)
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: (paint: black, thickness: 1pt))
  for t in (0, 2, 4, 6, 8) {
    draw.line(P(xm(t), y1), P(xm(t), y1 + 12), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(xm(t), y1 + 38), text(font: sans-font, size: 13pt, str(t)), anchor: "center", padding: 0pt)
  }
  draw.content(P((x0 + x1) / 2, y1 + 82), text(font: sans-font, size: 15pt, "t"), anchor: "center", padding: 0pt)
  for v in (-0.5, 0.0, 0.5) {
    draw.line(P(x0, ym(v)), P(x0 - 12, ym(v)), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(x0 - 38, ym(v)), text(font: sans-font, size: 13pt, str(v)), anchor: "center", padding: 0pt)
  }
  draw.content(P(36, (y0 + y1) / 2), text(font: sans-font, size: 15pt, rotate(-90deg, reflow: true, $phi_i (t)$)) , anchor: "center", padding: 0pt)
  // 区间端点 t = 4 与 t = 8 处的黑色虚线
  for t in (4, 8) {
    draw.line(P(xm(t), y0), P(xm(t), y1), stroke: (paint: black, thickness: 1.8pt, dash: (4pt, 3pt)))
  }
  // 五个基函数及其线型
  let cols = (black, rgb("#e41a1c"), rgb("#4daf4a"), rgb("#3b4cc0"), rgb("#56c1c1"))
  let dashes = (none, (7pt, 4pt), (2pt, 2pt), (5pt, 2pt), (10pt, 4pt))
  let fs = (
    t => 0.5,
    t => 0.7 * calc.sin(calc.pi * t / 2),
    t => 0.7 * calc.cos(calc.pi * t / 2),
    t => 0.7 * calc.sin(calc.pi * t),
    t => 0.7 * calc.cos(calc.pi * t),
  )
  for (i, f) in fs.enumerate() {
    let pts = range(241).map(j => {
      let t = j * 8 / 240
      (xm(t), ym(f(t)))
    })
    let st = if dashes.at(i) == none { (paint: cols.at(i), thickness: 1.3pt) } else { (paint: cols.at(i), thickness: 1.3pt, dash: dashes.at(i)) }
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: st)
  }
  // 顶部两行图例：i = 1..5
  let leg(i, lx, ly) = {
    let st = if dashes.at(i) == none { (paint: cols.at(i), thickness: 1.4pt) } else { (paint: cols.at(i), thickness: 1.4pt, dash: dashes.at(i)) }
    draw.line(P(lx, ly), P(lx + 46, ly), stroke: st)
    draw.content(P(lx + 56, ly - 1), text(font: sans-font, size: 12pt, "i = " + str(i + 1)), anchor: "west", padding: 0pt)
  }
  leg(0, 560, 88)
  leg(2, 800, 88)
  leg(4, 1050, 88)
  leg(1, 560, 122)
  leg(3, 800, 122)
})
