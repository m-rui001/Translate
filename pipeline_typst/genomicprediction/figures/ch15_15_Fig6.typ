// 图 15.6：十个最重要预测变量的变量重要性度量（VIM）条形图
#import "../fig_common.typ": *
#let W = 1193
#let H = 1235
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 203.0
  let x1 = 1189.0
  let y0 = 4.0
  let y1 = 1046.0
  let vmax = 1.8
  let xm(v) = x0 + v / vmax * (x1 - x0)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: black, thickness: 1pt))
  // 网格线
  for v in (0.5, 1.0, 1.5) {
    draw.line(P(xm(v), y0), P(xm(v), y1), stroke: (paint: rgb("#ebebeb"), thickness: 0.7pt))
  }
  for v in (0.0, 0.25, 0.5, 0.75, 1.0, 1.25, 1.5, 1.75) {
    draw.line(P(xm(v), y1), P(xm(v), y1 + 10), stroke: (paint: black, thickness: 0.8pt))
  }
  draw.content(P(xm(0.0), y1 + 36), text(font: sans-font, size: 9pt, "0.0"), anchor: "center", padding: 0pt)
  for v in (0.5, 1.0, 1.5) {
    draw.content(P(xm(v), y1 + 36), text(font: sans-font, size: 9pt, str(v)), anchor: "center", padding: 0pt)
  }
  draw.content(P((x0 + x1) / 2, y1 + 78), text(font: sans-font, size: 11pt, "值"), anchor: "center", padding: 0pt)
  draw.content(P(36, (y0 + y1) / 2), text(font: sans-font, size: 11pt, rotate(-90deg, reflow: true, "变量")), anchor: "center", padding: 0pt)
  let bars = (
    ("GID6861967", 0.004), ("GID6862370", 0.006), ("GID6862474", 0.008),
    ("GID6861919", 0.009), ("GID6861897", 0.010), ("GID6862387", 0.012),
    ("EnvBed5IR", 0.185), ("EnvFlat5IR", 0.245), ("EnvEHT", 0.352), ("EnvLHT", 1.72),
  )
  let n = bars.len()
  let pitch = (y1 - y0) / n
  for (i, b) in bars.enumerate() {
    let (name, val) = b
    let yc = y0 + (i + 0.5) * pitch
    let bh = pitch * 0.62
    draw.rect(P(x0, yc - bh / 2), P(xm(val), yc + bh / 2), fill: rgb("#1f8a8a"), stroke: none)
    draw.line(P(x0 - 8, yc), P(x0, yc), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(x0 - 14, yc), text(font: sans-font, size: 8pt, name), anchor: "east", padding: 0pt)
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: (paint: black, thickness: 1pt))
  draw.line(P(x1, y0), P(x1, y1), stroke: (paint: black, thickness: 1pt))
})
