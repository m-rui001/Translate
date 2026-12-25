// =====================================================================
// 图 8.1 —— 竖直液柱中的静压分布（Z₁、Z₂、Z₃ 与三个测点 p/(ρg)）
// 原图：figures/fig8.1.png（442×669）
// 顶部为自由液面，三条竖线表示不同位置；笑脸标出测点并注 p₂/(ρg)、p₃/(ρg)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 442
#let H = 669
#let k = kit(W, H, wcm: 8.5)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 8.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let cyan = rgb("#2bb6e8")

#let wtri(x, y) = {
  draw.line(P(x - 20, y - 4), P(x + 20, y - 4), P(x, y + 22), close: true,
    stroke: st(blue, 2.0pt))
  draw.line(P(x - 14, y + 32), P(x + 14, y + 32), stroke: st(blue, 2.0pt))
  draw.line(P(x - 14, y + 30), P(x - 28, y + 30), stroke: st(blue, 2.0pt))
  draw.line(P(x + 14, y + 30), P(x + 28, y + 30), stroke: st(blue, 2.0pt))
}
#let smiley(cx, cy, r: 28) = {
  draw.circle(P(cx, cy), radius: r * u, stroke: st(ink, 3.0pt))
  draw.circle(P(cx - r * 0.32, cy - r * 0.22), radius: 2.6 * u, fill: cyan)
  draw.circle(P(cx + r * 0.32, cy - r * 0.22), radius: 2.6 * u, fill: cyan)
  draw.line(..range(9).map(i => {
    let a = (25 + i * 130 / 8) * calc.pi / 180
    P(cx + r * 0.5 * calc.cos(a), cy + r * 0.2 + r * 0.34 * calc.sin(a))
  }), stroke: st(ink, 2.4pt))
}
#let tick(x, y) = draw.line(P(x - 14, y + 10), P(x + 12, y - 9), stroke: st(ink, 3.0pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 自由液面与水面符号
  draw.line(P(0, 45), P(442, 45), stroke: st(blue, 3.6pt))
  wtri(300, 42)
  // 三条竖线
  for x in (90, 250, 410) {
    draw.line(P(x, 45), P(x, 669), stroke: st(ink, 3.0pt))
    tick(x, 50)
    tick(x, 655)
  }
  // 底部两条横线
  draw.line(P(0, 550), P(442, 550), stroke: st(ink, 3.4pt))
  draw.line(P(0, 650), P(442, 650), stroke: st(ink, 3.4pt))

  // 测点（笑脸）与标注
  smiley(45, 46)
  txt(200, 95, [$p#sub[2] \/ (rho g)$], size: 26pt)
  smiley(205, 142, r: 27)
  draw.line(P(235, 130), P(250, 138), stroke: st(ink, 2.0pt, dash: (2pt, 3pt)))
  tick(252, 142)
  txt(350, 225, [$p#sub[3] \/ (rho g)$], size: 26pt)
  smiley(355, 416, r: 27)
  draw.line(P(385, 408), P(410, 414), stroke: st(ink, 2.0pt, dash: (2pt, 3pt)))
  tick(412, 414)

  // h' 向下箭头
  draw.line(P(340, 50), P(340, 122), stroke: st(ink, 3.0pt),
    mark: (end: "triangle", scale: 1.2, fill: ink))
  txt(362, 138, [$h'$], size: 24pt)

  // Z1、Z2、Z3
  txt(72, 345, [$Z#sub[1]$], size: 20pt)
  txt(232, 392, [$Z#sub[2]$], size: 20pt)
  txt(398, 525, [$Z#sub[3]$], size: 20pt)

  // 左下角被裁切的单词残段 "ne"
})
