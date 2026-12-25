// =====================================================================
// 图 13.22 —— 复式断面明渠：过水面积 A、湿周 P 与水面宽
// 原图：figures/fig13.22.png（807×261）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 807
#let H = 261
#let k = kit(W, H, wcm: 13.5)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外层岸坡/滩地（粗黑线）
  draw.catmull(
    P(5, 30), P(50, 30), P(85, 45), P(105, 70), P(130, 120), P(150, 160),
    P(190, 185), P(250, 195), P(350, 200), P(450, 205), P(500, 202),
    P(540, 190), P(580, 155), P(620, 110), P(660, 90), P(700, 75),
    P(740, 50), P(780, 35), P(800, 30),
    stroke: st(ink, 2.2pt),
  )
  // 内层主槽（粗黑线）
  draw.catmull(
    P(75, 55), P(82, 80), P(90, 120), P(100, 160), P(125, 180), P(180, 190),
    P(260, 198), P(400, 205), P(480, 205), P(520, 195), P(550, 170),
    P(585, 130), P(620, 100), P(660, 80), P(700, 55),
    stroke: st(ink, 2.2pt),
  )

  // 水面（蓝色水平线）与水位符号
  draw.line(P(88, 47), P(700, 47), stroke: st(wblue, 1.8pt))
  draw.line(P(405, 28), P(422, 48), stroke: st(wblue, 1.4pt))
  draw.line(P(439, 28), P(422, 48), stroke: st(wblue, 1.4pt))
  draw.line(P(405, 28), P(439, 28), stroke: st(wblue, 1.4pt))
  draw.line(P(408, 54), P(436, 54), stroke: st(wblue, 1.4pt))
  draw.line(P(414, 60), P(430, 60), stroke: st(wblue, 1.4pt))

  // 过水断面内的斜线填充
  for x in range(115, 690, step: 28) {
    // 由水面斜向下到内层主槽/岸坡（按原图示意长度）
    let yb = 195 - 20 * calc.abs(x - 400) / 300
    draw.line(P(x, 49), P(x + 48, yb), stroke: st(ink, 1.0pt))
  }

  // 标注 A、P、I
  txt(420, 115, [$A$], size: 20pt)
  txt(400, 228, [$P$], size: 20pt)
  txt(95, 48, [$I$], size: 16pt)
  txt(730, 62, [$I$], size: 16pt)
  arr((82, 65), (72, 52), t: 1.3pt, scale: 0.55)
})
