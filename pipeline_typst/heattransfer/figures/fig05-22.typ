// 图 5.22 没有对称轴可供指导的热流图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 13.73cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 967
#let ph = 1021
#let u = 13.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // L 形外边界
  let x0 = 42.0
  let x1 = 890.0
  let yt = 128.0
  let yb = 958.0
  let xi = 603.0
  let yi = 648.0
  draw.line(P(x0, yb), P(x0, yt), P(x1, yt), P(x1, yb), P(xi, yb), P(xi, yi), P(x0, yi), P(x0, yb), stroke: 2.4pt)
  // 左臂网格：竖线
  for i in range(0, 7) {
    let x = x0 + 75 + i * 72
    draw.line(P(x, yt), P(x, yi), stroke: 1.5pt)
  }
  // 左臂网格：水平线（略弯）
  for k in range(0, 6) {
    let y = yt + 78 + k * 78
    if y < yi {
      let pts = ()
      for j in range(0, 20) {
        let t = j / 19.0
        let xx = x0 + (xi - x0) * t
        let yy = y + 36 * calc.sin(calc.pi * t) * (0.4 + 0.15 * k)
        pts = pts + (P(xx, yy),)
      }
      draw.line(..pts, stroke: 1.5pt)
    }
  }
  // 下臂网格：水平线
  for i in range(0, 5) {
    let y = yi + 68 + i * 62
    draw.line(P(xi, y), P(x1, y), stroke: 1.5pt)
  }
  // 下臂网格：竖线
  for k in range(0, 5) {
    let x = xi + 92 + k * 60
    draw.line(P(x, yi), P(x, yb), stroke: 1.5pt)
  }
  // 角部四分之一圆弧网格
  let cx = 578.0
  let cy = 625.0
  for k in range(1, 5) {
    let r = 34 + k * 54
    let pts = ()
    for j in range(0, 21) {
      let a = calc.pi / 2 * j / 20.0
      pts = pts + (P(cx + r * calc.cos(a), cy + r * calc.sin(a)),)
    }
    draw.line(..pts, stroke: 1.5pt)
  }
  // 从角部辐射出的几条流线
  for k in range(0, 4) {
    let a = (k + 0.4) * 0.3
    draw.line(P(cx + 22 * calc.cos(a), cy + 22 * calc.sin(a)), P(640 + k * 12, 400 - k * 28), stroke: 1.5pt)
    draw.line(P(cx + 22 * calc.sin(a), cy + 22 * calc.cos(a)), P(660 + k * 28, 700 + k * 12), stroke: 1.5pt)
  }
  // 顶部 T2 与 B 标注
  draw.circle(P(856, yt), radius: 5 * u, fill: black, stroke: none)
  L(815, 62, $T_2$, size: 12pt)
  draw.line(P(835, 70), P(856, yt - 6), stroke: 1.2pt)
  draw.line(P(860, yt), P(890, yt + 4), P(930, 70), P(880, 55), stroke: 1.2pt)
  draw.line(P(885, 95), P(910, 100), P(890, 112), stroke: 1.2pt)
  L(925, 125, [B], size: 11pt)
  // 内角 A 与 T1 标注
  L(655, 690, [A], size: 12pt)
  draw.circle(P(492, yi), radius: 5 * u, fill: black, stroke: none)
  L(470, 735, $T_1$, size: 12pt)
  draw.line(P(495, 720), P(575, yi + 78), stroke: 1.2pt)
  draw.circle(P(xi, 720), radius: 5 * u, fill: black, stroke: none)
  // 3/4 channel 两处标注
  L(135, 690, $3/4$, size: 13pt)
  L(245, 685, [通道的], size: 11pt)
  draw.line(P(90, 662), P(112, yi + 4), stroke: 1.1pt)
  L(425, 920, $3/4$, size: 13pt)
  L(540, 915, [通道的], size: 11pt)
  draw.line(P(600, 895), P(xi - 5, yb - 2), stroke: 1.1pt)
})
