// 图 5.26 两条等温边界相交处热阻消失（角落处网格加密）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 11.7cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1297
#let ph = 1084
#let u = 14.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  let x0 = 205.0
  let x1 = 1225.0
  let yt = 120.0
  let yb = 935.0
  // 方形区域边界
  draw.line(P(x0, yb), P(x0, yt), P(x1, yt), P(x1, yb), P(x0, yb), stroke: 3.0pt)
  // 绝热/等温边界剖面线：顶部、右侧、底部
  for k in range(0, 32) {
    let x = x0 + 20 + k * 32
    draw.line(P(x, yt - 2), P(x + 22, yt - 24), stroke: 1.0pt)
  }
  for k in range(0, 24) {
    let y = yt + 16 + k * 34
    draw.line(P(x1 + 2, y), P(x1 + 24, y - 16), stroke: 1.0pt)
  }
  for k in range(0, 32) {
    let x = x0 + 20 + k * 32
    draw.line(P(x, yb + 2), P(x + 22, yb + 24), stroke: 1.0pt)
  }
  // 从底左角 (x0,yb) 发出的扇形网格：等温弧
  let radii = (28, 52, 86, 130, 190, 268, 370, 500, 660, 840, 1020)
  for r in radii {
    let pts = ()
    for j in range(0, 31) {
      let a = -calc.pi / 2 * j / 30.0
      let x = x0 + r * calc.cos(a)
      let y = yb + r * calc.sin(a)
      if x <= x1 + 1 and y >= yt - 1 {
        pts = pts + (P(x, y),)
      }
    }
    if pts.len() > 1 { draw.line(..pts, stroke: 1.8pt) }
  }
  // 从底左角发出的放射线（等势/流线）
  let angles = (4, 10, 17, 25, 34, 44, 55, 67, 80, 90)
  for a in angles {
    let ar = a * calc.pi / 180.0
    // 与上边界或右边界相交的距离
    let dx = (x1 - x0) / calc.cos(ar)
    let dy = (yb - yt) / calc.sin(ar)
    let rr = calc.min(dx, dy)
    draw.line(P(x0, yb), P(x0 + rr * calc.cos(ar), yb - rr * calc.sin(ar)), stroke: 1.8pt)
  }
  // 边界上的交点小圆点
  let dots = ((x0 + 300, yt), (x0 + 640, yt), (x0 + 980, yt), (x1, yt + 300), (x1, yt + 640), (x0 + 300, yb), (x0 + 640, yb), (x0 + 980, yb))
  for d in dots {
    draw.circle(P(d.at(0), d.at(1)), radius: 6 * u, fill: black, stroke: none)
  }
  // 内部交点圆点
  for d in ((x0 + 260, yb - 240), (x0 + 470, yb - 470), (x0 + 480, yb - 160), (x0 + 190, yb - 400)) {
    draw.circle(P(d.at(0), d.at(1)), radius: 6 * u, fill: black, stroke: none)
  }
  // T1 左侧标注
  L(75, 640, $T_1$, size: 15pt)
  draw.line(P(105, 630), P(155, 630), P(x0, 635), stroke: 1.4pt)
  // T2 底部标注
  L(960, 1010, $T_2$, size: 15pt)
  draw.line(P(925, 1000), P(880, 1000), P(850, yb), stroke: 1.4pt)
  // 文字标注
  L(880, 290, [占完整通道的份额], size: 14pt, rot: -37deg)
})
