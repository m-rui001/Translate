// =====================================================================
// 图 2.1 —— 三维物体中的温度场与等温面（isotherm）
// 原图：figures/fig02-01.png（1297×1275 px）
// 关系：T = T(x,y,z,t) = T(r,t)
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 1275
#let u = W / 1297
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 绘制等温面的斜四边形（位于物体内部）
#let quad(x1, y1, x2, y2, x3, y3, x4, y4) = {
  draw.line(P(x1, y1), P(x2, y2), P(x3, y3), P(x4, y4), close: true, fill: white, stroke: 1.8pt)
}

#context canvas({
  draw.rect(P(0, 0), P(1297, 1275), fill: white, stroke: none)

  // 物体外形（不规则圆形，边缘大部分由点线构成）
  let cx = 390
  let cy = 700
  let R = 420
  let pts = ()
  for i in range(72) {
    let a = i / 72 * 2 * calc.pi
    let r = R * (1 + 0.05 * calc.sin(3 * a) + 0.03 * calc.cos(5 * a))
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: white, stroke: 2pt)
  // 沿边缘的短点线阴影（表示球面/体积）
  for i in range(72) {
    let a = i / 72 * 2 * calc.pi
    let r1 = R * (0.96 + 0.05 * calc.sin(3 * a))
    let r2 = R * (0.90 + 0.05 * calc.sin(3 * a))
    if calc.rem(i, 2) == 0 {
      draw.line(P(cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)), P(cx + r2 * calc.cos(a) + 8, cy + r2 * calc.sin(a) + 8), stroke: 1.2pt)
    }
  }

  // 坐标轴：x 向右，y 向上，z 向右上
  draw.line(P(220, 890), P(220, 300), stroke: 2.4pt)
  draw.line(P(220, 300), P(208, 330), stroke: 2.4pt)
  draw.line(P(220, 300), P(232, 330), stroke: 2.4pt)
  draw.content(P(200, 265), text(size: fs(24))[$y$], anchor: "center")

  draw.line(P(220, 890), P(950, 890), stroke: 2.4pt)
  draw.line(P(950, 890), P(915, 878), stroke: 2.4pt)
  draw.line(P(950, 890), P(915, 902), stroke: 2.4pt)
  draw.content(P(985, 890), text(size: fs(24))[$x$], anchor: "center")

  draw.line(P(220, 890), P(670, 620), stroke: 2.4pt)
  draw.line(P(670, 620), P(630, 632), stroke: 2.4pt)
  draw.line(P(670, 620), P(640, 596), stroke: 2.4pt)
  draw.content(P(710, 600), text(size: fs(24))[$z$], anchor: "center")

  // 等温面 T = T2 (高处) 与 T = T1 (低处)
  // 上层等温面
  quad(300, 560, 560, 430, 690, 465, 470, 620)
  // 法线 n
  draw.line(P(530, 500), P(575, 430), stroke: 1.8pt)
  draw.line(P(575, 430), P(560, 450), stroke: 1.8pt)
  draw.line(P(575, 430), P(582, 452), stroke: 1.8pt)
  draw.content(P(600, 405), text(size: fs(22))[$n$], anchor: "center")
  // 下层等温面
  quad(300, 730, 560, 610, 690, 645, 470, 800)
  // 法线 n
  draw.line(P(520, 690), P(560, 620), stroke: 1.8pt)
  draw.line(P(560, 620), P(545, 640), stroke: 1.8pt)
  draw.line(P(560, 620), P(568, 642), stroke: 1.8pt)
  draw.content(P(585, 595), text(size: fs(22))[$n$], anchor: "center")

  // 温度场公式
  draw.content(P(700, 310), text(size: fs(27))[$T = T(x, y, z, t) = T(r, t)$], anchor: "west")

  // 上等温面标注
  draw.line(P(660, 470), P(760, 420), stroke: 1.6pt)
  draw.content(P(770, 380), text(size: fs(27))[$T = T_2 = "常数"$], anchor: "west")
  draw.content(P(770, 420), text(size: fs(27))[（等温线）], anchor: "west")
  // 下等温面标注
  draw.line(P(660, 660), P(760, 650), stroke: 1.6pt)
  draw.content(P(770, 650), text(size: fs(27))[$T = T_1$], anchor: "west")

  // 左下角蜡烛火焰（小插图）
  let cxx = 105
  let cyy = 1175
  draw.rect(P(cxx - 35, cyy), P(cxx + 35, cyy + 100), fill: white, stroke: 1.8pt)
  // 火焰
  draw.line(..(P(cxx, cyy - 100), P(cxx - 22, cyy - 50), P(cxx - 10, cyy - 20), P(cxx, cyy), P(cxx + 12, cyy - 25), P(cxx + 20, cyy - 60)), close: true, fill: white, stroke: 1.8pt, curve: "catmull-rom")
  draw.line(..(P(cxx, cyy - 70), P(cxx - 8, cyy - 40), P(cxx, cyy - 15), P(cxx + 8, cyy - 42)), close: true, fill: none, stroke: 1.2pt, curve: "catmull-rom")
})
