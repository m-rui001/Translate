// 图 9.9：cost 值网格的交叉验证平均验证误差
#import "../fig_common.typ": *
#let W = 1381
#let H = 634
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框 x 88..1368，y 32..552；x 0..0.5，y 0.22..0.59
  draw.line(P(88, 32), P(1368, 32), P(1368, 552), P(88, 552), close: true, stroke: (paint: black, thickness: 0.8pt))
  let xm(v) = 88 + v / 0.5 * (1368 - 88)
  let ym(v) = 552 - (v - 0.22) / (0.59 - 0.22) * (552 - 32)
  for (v, y) in ((0.25, 512), (0.30, 443), (0.35, 373), (0.40, 304), (0.45, 234), (0.50, 165), (0.55, 95)) {
    draw.line(P(88, y), P(74, y), stroke: 0.6pt)
    draw.content(P(58, y), text(font: sans-font, size: 11pt, rotate(-90deg, reflow: true, str(v))), anchor: "center", padding: 0pt)
  }
  for t in (0.0, 0.1, 0.2, 0.3, 0.4, 0.5) {
    let xx = xm(t)
    draw.line(P(xx, 552), P(xx, 566), stroke: 0.6pt)
    draw.content(P(xx, 592), text(font: sans-font, size: 11pt, str(t)), anchor: "center", padding: 0pt)
  }
  draw.content(P(728, 622), text(font: sans-font, size: 13pt, "代价"), anchor: "center", padding: 0pt)
  draw.content(P(28, 290), text(font: sans-font, size: 12pt, rotate(-90deg, reflow: true, "误差")), anchor: "center", padding: 0pt)
  draw.content(P(728, 14), text(font: sans-font, size: 15pt, weight: "bold", "'svm' 的性能"), anchor: "center", padding: 0pt)
  // 数据：cost 与误差
  let costs = (0.0, 0.033, 0.066, 0.1, 0.133, 0.166, 0.2, 0.233, 0.266, 0.3, 0.333, 0.366, 0.4, 0.433, 0.466, 0.48)
  let errs = (0.565, 0.262, 0.243, 0.255, 0.298, 0.304, 0.289, 0.303, 0.304, 0.309, 0.310, 0.310, 0.310, 0.310, 0.310, 0.320)
  let pts = range(costs.len()).map(i => (xm(costs.at(i)), ym(errs.at(i))))
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: (paint: black, thickness: 0.9pt))
  }
  for (x, y) in pts {
    draw.circle(P(x, y), radius: 4.5 * u, fill: white, stroke: (paint: black, thickness: 0.8pt))
  }
})
