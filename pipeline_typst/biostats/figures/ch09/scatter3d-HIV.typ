#import "../_vec_common.typ": *
// HIV 数据的三维对应分析散点图（黄色球体）
#fig(916, 700, 11 / 916, P => {
  // 三个坐标轴（从原点发出）
  let O = (430, 545)
  draw.line(P(120, 610), P(O.at(0), O.at(1)), stroke: (paint: rgb("#33cccc"), thickness: 1.2pt))
  draw.line(P(O.at(0), O.at(1)), P(800, 690), stroke: (paint: rgb("#cc66cc"), thickness: 1.2pt))
  draw.line(P(O.at(0), O.at(1)), P(470, 80), stroke: (paint: rgb("#888888"), thickness: 1.2pt))
  t(P, 118, 640, [CA3], size: 11pt, fill: rgb("#33aaaa"))
  t(P, 850, 685, [CA1], size: 11pt, fill: rgb("#aa55aa"))
  t(P, 445, 70, [CA2], size: 11pt, fill: rgb("#777777"))
  // 轴刻度
  for (s, x, y) in (("3", 140, 660), ("2", 260, 605), ("1", 355, 565), ("2", 445, 480), ("3", 440, 500), ("4", 440, 520), ("5", 445, 75), ("6", 790, 705)) {
    t(P, x, y, s, size: 9pt, fill: rgb("#666666"))
  }
  let ball(x, y, r) = {
    draw.circle(P(x, y), radius: r * 1cm, fill: rgb("#d4c94a"), stroke: (paint: rgb("#8a801f"), thickness: 0.5pt))
    draw.circle(P(x - r * 4, y - r * 4), radius: r * 0.45cm, fill: rgb("#f5f0a0"), stroke: none)
  }
  // 点云：围绕 (430,480) 的卵形簇 + 若干离群点
  for k in range(130) {
    let x = 430 + 55 * calc.sin(k * 0.71) * calc.sin(k * 0.13) + 30 * calc.cos(k * 0.37)
    let y = 460 + 75 * calc.cos(k * 0.53) - 40 * calc.sin(k * 0.17)
    ball(x, y, 0.075)
  }
  for (x, y) in ((250, 330), (300, 280), (370, 300), (585, 380), (555, 350), (760, 100), (830, 90), (220, 480), (700, 450), (600, 300), (300, 400)) {
    ball(x, y, 0.075)
  }
})
