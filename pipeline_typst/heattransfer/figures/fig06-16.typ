// 图 6.16 前缘存在未加热区的边界层（x < x0 未加热，x ≥ x0 壁温 Tw）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 4.4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1711
#let ph = 325
#let u = 14.5 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 平板：自前缘 (80,200) 到右侧 (1430,200)
  draw.line(P(80, 200), P(1430, 200), stroke: 3.0pt)
  // 前缘未加热段剖面线（至 x0=520）
  for k in range(0, 30) {
    let x = 100 + k * 14.5
    if x < 505 {
      draw.line(P(x, 204), P(x - 12, 220), stroke: 1.2pt)
    }
  }
  // 加热段（双线表示壁温 Tw）
  draw.line(P(520, 210), P(1430, 210), stroke: 2.0pt)
  // 前缘 0 标注竖线
  draw.line(P(90, 200), P(90, 300), stroke: 1.5pt)
  L(88, 310, [0], size: 14pt)
  // x0 标注竖线
  draw.line(P(520, 200), P(520, 300), stroke: 1.5pt)
  L(520, 310, $x_0$, size: 14pt)
  // 壁温 Tw 引线（黑点 + 折线）
  draw.circle(P(660, 200), radius: 10 * u, fill: black, stroke: none)
  draw.line(P(660, 202), P(630, 260), P(590, 285), stroke: 2.0pt)
  L(690, 285, $T_w$, size: 14pt)
  // 动力边界层外缘 δ
  let bl = ()
  let pts = ((85, 196), (140, 165), (230, 130), (350, 100), (500, 80), (700, 62), (900, 50), (1120, 40), (1340, 36))
  for p in pts { bl = bl + (P(p.at(0), p.at(1)),) }
  draw.line(..bl, stroke: 2.4pt)
  // 热边界层外缘 δt（自 x0 开始）
  let tl = ()
  let tpts = ((525, 185), (680, 145), (860, 110), (1050, 82), (1260, 62), (1420, 52))
  for p in tpts { tl = tl + (P(p.at(0), p.at(1)),) }
  draw.line(..tl, stroke: 2.4pt)
  // δ、δt 标签
  L(1370, 32, $delta$, size: 16pt)
  L(1270, 62, $delta_t$, size: 16pt)
  // x 轴箭头
  arrow((1430, 205), (1650, 205), stroke: 2.2pt)
  L(1665, 215, [x], size: 14pt)
})
