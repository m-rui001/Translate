// 图 5.13 武士刀的仪式性表面硬化（刀片初始冷却示意）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 13.67cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1251
#let ph = 1221
#let u = 14.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.2pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 坐标轴
  arrow((128, 585), (128, 52), stroke: 1.3pt)
  L(96, 62, [T], size: 12pt)
  arrow((118, 585), (970, 585), stroke: 1.2pt)
  L(982, 592, [x], size: 12pt)
  // Ti 水平线与标注
  draw.line(P(128, 200), P(940, 200), stroke: 1.0pt)
  draw.line(P(115, 200), P(150, 200), stroke: 0.9pt)
  L(85, 200, $T_i$, size: 12pt)
  L(88, 590, $T_infinity$, size: 12pt)
  L(140, 620, [0], size: 11pt)
  // 刀片末端 ℓ（竖直虚线）
  draw.line(P(760, 90), P(760, 672), stroke: 1.1pt, dash: (10pt, 7pt))
  L(765, 665, [ℓ  of blade], size: 10pt, anchor: "center")
  // 初始条件 t=0 标注
  L(340, 100, [t = 0], size: 12pt)
  draw.line(P(230, 105), P(272, 105), stroke: 1.0pt)
  arrow((250, 112), (208, 190), stroke: 1.0pt)
  // 四条不同时刻的温度廓线（由快到慢趋于 Ti）
  // 用指数饱和型曲线拟合：T = T∞ + (Ti-T∞)*(1-exp(-k x))
  let prof(rate, n: 70) = {
    let pts = ()
    for i in range(0, n + 1) {
      let s = i / n
      let xx = 128 + 632 * s
      // 在 x=ℓ 处接近 Ti；t1 最快
      let yy = 585 - 385 * (1 - calc.exp(-rate * s)) / (1 - calc.exp(-rate))
      pts = pts + (P(xx, yy),)
    }
    pts
  }
  draw.line(..prof(26.0), stroke: 2.8pt)
  draw.line(..prof(9.5), stroke: 2.8pt)
  draw.line(..prof(4.0), stroke: 2.8pt)
  draw.line(..prof(1.05), stroke: 2.8pt)
  // 时刻标注与引线
  L(535, 552, $t = t_1$, size: 11pt)
  draw.line(P(430, 515), P(492, 552), stroke: 0.9pt)
  L(535, 500, $t = t_2$, size: 11pt)
  draw.line(P(390, 462), P(492, 500), stroke: 0.9pt)
  L(535, 445, $t = t_3$, size: 11pt)
  draw.line(P(350, 412), P(492, 445), stroke: 0.9pt)
  L(535, 392, $t = t_4$, size: 11pt)
  draw.line(P(330, 370), P(452, 392), stroke: 0.9pt)
})
