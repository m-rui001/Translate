// 图 8.2：四折交叉验证下最优隐藏层数的均方误差
#import "../fig_common.typ": *
#let W = 1375
#let H = 1284
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 四个面板：(x0,y0,x1,y1, ylo, yhi, 数据点 y)
  let panels = (
    (105, 5, 630, 570, 0.794, 0.8012, (0.7971, 0.7948, 0.7943, 0.7947, 0.7955, 0.7966, 0.7977, 0.7990, 0.8003, 0.8010, 0.8013)),
    (800, 5, 1345, 570, 0.829, 0.847, (0.8465, 0.835, 0.8343, 0.8328, 0.8317, 0.8305, 0.8301, 0.8299, 0.8299, 0.8300, 0.8300)),
    (105, 705, 630, 1230, 0.706, 0.719, (0.7094, 0.7066, 0.7063, 0.7072, 0.7086, 0.7104, 0.7124, 0.7146, 0.7166, 0.7176, 0.7177)),
    (800, 705, 1345, 1230, 0.802, 0.8235, (0.8232, 0.8142, 0.8094, 0.8064, 0.8046, 0.8033, 0.8029, 0.8028, 0.8029, 0.8030, 0.8030)),
  )
  for (p, (x0, y0, x1, y1, lo, hi, vals)) in panels.enumerate() {
    draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: (paint: black, thickness: 0.7pt))
    let ym(v) = y1 - (v - lo) / (hi - lo) * (y1 - y0)
    // x 刻度 2,4,6,8,10
    for t in (2, 4, 6, 8, 10) {
      let xx = x0 + (t - 0.5) / 11 * (x1 - x0)
      draw.line(P(xx, y1), P(xx, y1 + 10), stroke: 0.6pt)
      draw.content(P(xx, y1 + 34), text(font: sans-font, size: 11pt, str(t)), anchor: "center", padding: 0pt)
    }
    draw.content(P((x0 + x1) / 2, y1 + 73), text(font: sans-font, size: 12pt, "隐藏层数"), anchor: "center", padding: 0pt)
    draw.content(P(x0 - 35, (y0 + y1) / 2), text(font: sans-font, size: 12pt, rotate(-90deg, reflow: true, "均方误差")), anchor: "center", padding: 0pt)
    // y 刻度：取 4 个均匀值
    for k in range(5) {
      let v = lo + (hi - lo) * k / 4
      let yy = ym(v)
      draw.line(P(x0, yy), P(x0 - 10, yy), stroke: 0.6pt)
      draw.content(P(x0 - 18, yy), text(font: sans-font, size: 10pt, rotate(-90deg, reflow: true, if p < 2 { str(calc.round(v, digits: 3)) } else { str(calc.round(v, digits: 3)) })), anchor: "center", padding: 0pt)
    }
    // 数据点（隐藏层数 1..10）
    for (i, v) in vals.enumerate() {
      let xx = x0 + (i + 1 - 0.5) / 11 * (x1 - x0)
      draw.circle(P(xx, ym(v)), radius: 8.5 * u, fill: black, stroke: none)
    }
  }
})
