// =====================================================================
// 图 15.1 —— 两水池间的砾石柱（Darcy 渗透）装置示意
// 原图：figures/fig15.1.png（863×684）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 863
#let H = 684
#let k = kit(W, H, wcm: 13.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let grayc = rgb("#a8a8a8")
#let dash-pat = (6pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左容器 ----------------
  draw.line(P(20, 30), P(20, 250), stroke: st(ink, 1.6pt))
  draw.line(P(20, 250), P(205, 250), stroke: st(ink, 1.6pt))
  draw.line(P(205, 30), P(205, 250), stroke: st(ink, 1.6pt))
  draw.line(P(20, 30), P(205, 30), stroke: st(ink, 1.6pt))
  draw.line(P(20, 60), P(205, 60), stroke: st(wblue, 1.6pt))
  // 水位符号
  draw.line(P(93, 44), P(110, 62), stroke: st(wblue, 1.3pt))
  draw.line(P(127, 44), P(110, 62), stroke: st(wblue, 1.3pt))
  draw.line(P(93, 44), P(127, 44), stroke: st(wblue, 1.3pt))
  draw.line(P(96, 68), P(124, 68), stroke: st(wblue, 1.3pt))
  draw.line(P(102, 74), P(118, 74), stroke: st(wblue, 1.2pt))

  // ---------------- 右容器 ----------------
  draw.line(P(660, 295), P(660, 515), stroke: st(ink, 1.6pt))
  draw.line(P(660, 515), P(845, 515), stroke: st(ink, 1.6pt))
  draw.line(P(845, 295), P(845, 515), stroke: st(ink, 1.6pt))
  draw.line(P(660, 295), P(845, 295), stroke: st(ink, 1.6pt))
  draw.line(P(660, 320), P(845, 320), stroke: st(wblue, 1.6pt))
  draw.line(P(733, 304), P(750, 322), stroke: st(wblue, 1.3pt))
  draw.line(P(767, 304), P(750, 322), stroke: st(wblue, 1.3pt))
  draw.line(P(733, 304), P(767, 304), stroke: st(wblue, 1.3pt))
  draw.line(P(736, 328), P(764, 328), stroke: st(wblue, 1.3pt))
  draw.line(P(742, 334), P(758, 334), stroke: st(wblue, 1.2pt))

  // ---------------- 连接细管 ----------------
  draw.line(P(95, 250), P(95, 262), stroke: st(ink, 1.4pt))
  draw.line(P(85, 262), P(455, 345), stroke: st(ink, 1.4pt))
  draw.line(P(85, 276), P(455, 359), stroke: st(ink, 1.4pt))
  // 出口细管
  draw.line(P(645, 600), P(700, 640), P(740, 590), P(752, 515), stroke: st(ink, 1.4pt))
  draw.line(P(655, 592), P(702, 626), P(735, 580), P(748, 515), stroke: st(ink, 1.4pt))

  // ---------------- 砾石柱（斜圆柱） ----------------
  // 圆柱侧面（灰色填充）
  pl(((470, 365), (640, 565), (600, 600), (430, 400)),
    fill: grayc, stroke: st(ink, 1.5pt), close: true)
  // 两端椭圆
  let ell(cx, cy, rx, ry, ang) = {
    let pts = ()
    for i in range(0, 360, step: 20) {
      let a = i * 1deg
      let dx = rx * calc.cos(a)
      let dy = ry * calc.sin(a)
      pts.push(P(cx + dx * calc.cos(ang) - dy * calc.sin(ang),
        cy + dx * calc.sin(ang) + dy * calc.cos(ang)))
    }
    pts.push(pts.at(0))
    draw.line(..pts, stroke: st(ink, 1.5pt), fill: white, close: true)
  }
  ell(455, 382, 30, 55, 35deg)
  ell(620, 580, 30, 55, 35deg)
  // 砾石颗粒（小圆点随机感分布）
  let dots = ((500, 440), (530, 470), (560, 500), (590, 530), (470, 430),
    (510, 490), (545, 530), (580, 560), (610, 575), (490, 470), (535, 515),
    (565, 550), (595, 575), (520, 440), (555, 475), (585, 505), (605, 545),
    (480, 455), (525, 495), (560, 535), (590, 555))
  for (xx, yy) in dots {
    draw.circle(P(xx, yy), radius: 5 * u, stroke: st(ink, 1.0pt), fill: rgb("#d8d8d8"))
  }

  // 标注 A、L、K_f
  txt(425, 365, [$A$], size: 15pt)
  draw.line(P(215, 395), P(575, 640), stroke: st(ink, 1.4pt))
  draw.line(P(215, 395), P(225, 408), stroke: st(ink, 1.4pt))
  draw.line(P(575, 640), P(585, 653), stroke: st(ink, 1.4pt))
  txt(380, 555, [$L$], size: 16pt)
  txt(500, 480, [$K_f$], size: 15pt)

  // Δh = ΔΦ 尺寸线
  draw.line(P(700, 60), P(700, 320), stroke: st(ink, 1.5pt))
  draw.line(P(688, 72), P(712, 56), stroke: st(ink, 1.5pt))
  draw.line(P(688, 324), P(712, 308), stroke: st(ink, 1.5pt))
  txt(735, 185, [$Δ h = Δ Φ$], size: 15pt)
})
