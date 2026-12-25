// 图 5.27　垂直于准直缝照明时钠原子束的偏转（Frisch 1933a）
// 上虚线：被照明的钠束；实线：未照明钠束的 2/3；下虚线：两条曲线之差（被偏转钠原子分布）。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 711
#let H = 513
#let w-cm = 10
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.9pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let st = 1.0pt + rgb("#111111")
  // 坐标轴：原点 (22, 440)，x 每单位约 68px，y 高度
  let X(v) = 22 + v * 68
  draw.line(P(22, 440), P(700, 440), stroke: 1.2pt + rgb("#111111"))
  draw.line(P(22, 440), P(22, 15), stroke: 1.2pt + rgb("#111111"))
  for k in range(0, 11) {
    draw.line(P(X(k), 440), P(X(k), 422), stroke: 0.9pt + rgb("#111111"))
  }
  for k in (0, 1, 2, 3) {
    draw.content(P(X(k), 470), text(size: 7.2pt, style: "italic")[#k])
  }
  // 右侧“×10⁻² mm”
  draw.content(P(640, 478), text(size: 6.5pt, style: "italic")[×10⁻²])
  draw.content(P(692, 478), text(size: 6.5pt, style: "italic")[mm])

  let curve(pts, dash: none) = {
    let s = if dash == none { 2.2pt + rgb("#111111") } else { (paint: rgb("#111111"), thickness: 2.0pt, dash: dash) }
    draw.line(..pts.map(p => P(X(p.at(0)), 440 - p.at(1))), stroke: s)
  }
  // 上虚线（被照明束）
  curve(((1.9, 110), (2.4, 140), (2.9, 190), (3.4, 250), (3.9, 315), (4.2, 348), (4.45, 352), (4.75, 330), (5.1, 272), (5.4, 195), (5.8, 115), (6.2, 58), (6.6, 22), (6.9, 10)), dash: "dashed")
  // 中部实线（未照明的 2/3）
  curve(((2.2, 62), (2.7, 76), (3.2, 100), (3.7, 140), (4.1, 218), (4.45, 255), (4.75, 240), (5.1, 182), (5.4, 125), (5.8, 78), (6.2, 38), (6.6, 18), (6.9, 6)))
  // 下虚线（差）
  curve(((1.9, 20), (2.5, 28), (3.1, 44), (3.6, 62), (4.0, 96), (4.35, 120), (4.6, 116), (4.95, 100), (5.3, 74), (5.7, 40), (6.1, 14), (6.5, 4), (6.7, 2)), dash: "dashed")
  // 峰值附近的竖直短线标记（原图峰顶小十字）
  draw.line(P(X(4.45), 440 - 262), P(X(4.45), 440 - 242), stroke: 1.3pt + rgb("#111111"))
  draw.line(P(X(4.4), 440 - 126), P(X(4.4), 440 - 108), stroke: 1.3pt + rgb("#111111"))
})
