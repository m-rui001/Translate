#import "../_vec_common.typ": *
// Wilcoxon/Mann–Whitney 检验一维带状图：men（蓝圆）与 women（红三角）
#fig(960, 160, 12 / 960, P => {
  draw.rect(P(0, 0), P(960, 160), fill: white, stroke: none)
  draw.line(P(60, 120), P(620, 120), stroke: (paint: rgb("#888888"), thickness: 1pt))
  let men = (110, 170, 215, 240, 300, 320, 330, 350, 360, 370, 380, 390, 400, 410, 420, 430, 440, 450, 460, 480, 500, 520, 560)
  let women = (240, 260, 270, 285, 310, 335, 370, 420, 480, 520, 540, 570, 590, 610, 620, 625, 630)
  for x in men { draw.circle(P(x, 120 + 8 * calc.sin(x * 0.3)), radius: 6pt, fill: rgb("#5a5af0"), stroke: none) }
  for x in women {
    let y = 120 + 8 * calc.cos(x * 0.3)
    draw.line(P(x, y - 8), P(x - 7, y + 6), P(x + 7, y + 6), closed: true, fill: rgb("#e03a3a"), stroke: none)
  }
  for (x, s) in ((110, [-1]), (210, [0]), (320, [1]), (430, [2]), (540, [3])) { t(P, x, 142, s, size: 7pt, anchor: "center") }
  t(P, 720, 40, [组], size: 9pt)
  draw.circle(P(730, 75), radius: 6pt, fill: rgb("#5a5af0"), stroke: none)
  t(P, 748, 82, [men], size: 8pt)
  draw.line(P(725, 110), P(741, 110), P(733, 125), closed: true, fill: rgb("#e03a3a"), stroke: none)
  t(P, 748, 118, [women], size: 8pt)
})
