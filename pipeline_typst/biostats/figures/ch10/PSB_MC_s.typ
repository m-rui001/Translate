#import "../_vec_common.typ": *
// PSB 马尔可夫链示意图：五个状态节点与带权有向边，底部颜色图例
#fig(1542, 1542, 12 / 1542, P => {
  draw.rect(P(0, 0), P(1542, 1542), fill: rgb("#4a6741"), stroke: none)
  let grey = (paint: rgb("#b0b0b0"), thickness: 3pt)
  // 有向边（直线 + 手工箭头）
  let edge(x0, y0, x1, y1) = {
    draw.line(P(x0, y0), P(x1, y1), stroke: grey)
    let dx = x1 - x0
    let dy = y1 - y0
    let l = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / l
    let uy = dy / l
    let px = -uy
    let py = ux
    let xb = x1 - ux * 40
    let yb = y1 - uy * 40
    draw.line(P(x1, y1), P(xb + px * 16, yb + py * 16), P(xb - px * 16, yb - py * 16), closed: true,
      fill: rgb("#b0b0b0"), stroke: none)
  }
  // 节点坐标
  let N1 = (700, 340)
  let N2 = (330, 250)
  let N3 = (290, 600)
  let N4 = (650, 850)
  let N5 = (980, 640)
  // 边（按原图连接与标注数值，略去少量重叠小边）
  edge(330, 280, 640, 330)   // 2→1 0.02
  edge(330, 280, 650, 350)
  edge(330, 280, 340, 540)   // 2→3 0.98? 自环
  edge(640, 360, 360, 560)   // 1→3 0.01
  edge(360, 580, 610, 810)   // 3→4 0.14
  edge(650, 820, 930, 700)   // 4→5
  edge(600, 800, 360, 640)   // 4→3 0.08
  edge(950, 650, 700, 370)   // 5→1
  edge(720, 340, 920, 600)   // 1→5
  edge(330, 590, 360, 300)   // 3→2 0.18
  edge(980, 620, 700, 320)
  edge(680, 820, 600, 420)
  // 自环
  draw.line(P(700, 300), P(760, 280), P(780, 330), P(740, 350), stroke: grey)
  draw.line(P(300, 560), P(220, 600), P(240, 660), P(330, 640), stroke: grey)
  draw.line(P(620, 880), P(700, 920), P(660, 960), P(610, 920), stroke: grey)
  draw.line(P(970, 590), P(1060, 560), P(1080, 610), P(1000, 640), stroke: grey)
  // 节点圆圈
  let node(x, y, s, fillc) = {
    draw.circle(P(x, y), radius: 38pt, fill: fillc, stroke: (paint: rgb("#555555"), thickness: 2pt))
    t(P, x, y, s, size: 20pt, anchor: "center", fill: white)
  }
  node(700, 340, [1], rgb("#777777"))
  node(330, 250, [2], rgb("#5e7a3a"))
  node(290, 600, [3], rgb("#777777"))
  node(650, 850, [4], rgb("#d06010"))
  node(980, 640, [5], rgb("#8a8a8a"))
  // 边的数值标注
  let lab(x, y, s) = t(P, x, y, s, size: 14pt, anchor: "center")
  lab(370, 240, [0.98]); lab(660, 350, [0.98]); lab(500, 380, [0.02]); lab(470, 430, [0.01]); lab(480, 520, [0.14])
  lab(310, 300, [0.88]); lab(330, 420, [0.18]); lab(420, 650, [0.08]); lab(500, 700, [0.08]); lab(610, 760, [0.14])
  lab(560, 620, [0.02]); lab(470, 800, [0.68]); lab(830, 720, [0.05]); lab(740, 620, [0.03]); lab(760, 510, [0.03]); lab(800, 440, [0.08])
  lab(980, 560, [0.83]); lab(1090, 470, [0.83])
  // 底部颜色条图例
  let x0 = 230
  let x1 = 1160
  for k in range(30) {
    let q = k / 29
    let c = rgb(int(calc.round(180 + 70 * q)), int(calc.round(160 - 80 * q)), int(calc.round(150 - 130 * q)))
    draw.rect(P(x0 + (x1 - x0) * k / 30, 1340), P(x0 + (x1 - x0) * (k + 1) / 30, 1385), fill: c, stroke: none)
  }
  t(P, 690, 1290, [Fraction preterm], size: 20pt, anchor: "center")
  for (x, s) in ((x0, [0.0]), ((x0 + x1) / 2, [0.5]), (x1, [1.0])) { t(P, x, 1430, s, size: 14pt, anchor: "center") }
})
