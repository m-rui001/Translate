// 图 5.6 平板瞬态冷却（对称平板，两侧表面温度突降）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.02cm, height: 11.52cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1127
#let ph = 918
#let u = 14.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 坐标轴
  arrow((250, 592), (250, 48), stroke: 1.3pt)
  L(224, 54, [T], size: 12pt)
  arrow((218, 592), (950, 592), stroke: 1.2pt)
  L(952, 592, [x], size: 12pt)
  // 液面/边界位置 -L、0、L
  L(238, 635, [−L], size: 12pt)
  L(556, 635, [0], size: 12pt)
  L(864, 635, [L], size: 12pt)
  // t=0 初始均匀温度 Ti
  draw.line(P(250, 185), P(852, 185), stroke: 0.9pt)
  L(210, 185, $T_i$, size: 12pt)
  draw.line(P(250, 170), P(250, 200), stroke: 0.8pt)
  // 对称中心线与右边界虚线
  draw.line(P(560, 150), P(560, 590), stroke: 1.0pt, dash: (7pt, 5pt))
  draw.line(P(852, 150), P(852, 590), stroke: 1.0pt, dash: (7pt, 5pt))
  L(210, 570, $T_1$, size: 12pt)
  // t=0 引线
  L(420, 128, [t = 0], size: 12pt)
  draw.line(P(340, 132), P(372, 132), stroke: 1.0pt)
  arrow((355, 132), (322, 180), stroke: 1.0pt)
  // 三条 t=t1,t2,t3 温度分布（对称拱形），使用余弦型廓线近似
  let arch(amp, n: 60) = {
    let pts = ()
    for i in range(0, n + 1) {
      let s = i / n
      let xx = 250 + 602 * s
      let yy = 590 - amp * calc.pow(calc.sin(calc.pi * s), 0.72)
      pts = pts + (P(xx, yy),)
    }
    pts
  }
  draw.line(..arch(372), stroke: 2.0pt)
  draw.line(..arch(268), stroke: 2.0pt)
  draw.line(..arch(118), stroke: 2.0pt)
  // t=t1,t2,t3 引线标注
  L(510, 420, $t = t_1$, size: 11pt)
  draw.line(P(430, 392), P(478, 420), stroke: 0.9pt)
  L(510, 478, $t = t_2$, size: 11pt)
  draw.line(P(385, 452), P(478, 478), stroke: 0.9pt)
  L(510, 538, $t = t_3$, size: 11pt)
  draw.line(P(345, 512), P(478, 538), stroke: 0.9pt)
  // 下方平板剖面示意
  let yt = 665
  let yb = 872
  draw.line(P(250, yt), P(250, yb), stroke: 2.2pt)
  draw.line(P(853, yt), P(853, yb), stroke: 2.2pt)
  // 斜剖面线
  for k in range(0, 45) {
    let x0 = 250 + k * 14.5
    draw.line(P(calc.max(252, x0), yt), P(calc.min(850, x0 + (yb - yt)), yb), stroke: 0.7pt)
  }
  draw.line(P(560, yt), P(560, yb + 18), stroke: 1.0pt, dash: (7pt, 5pt))
  L(560, 905, [ℓ], size: 13pt)
})
