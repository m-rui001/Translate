// 图 6.16  每种算法的概率密度函数（解迷宫时间）
// 原图 1358×658
#import "_kit.typ": *
#fig(1358, 658, wcm: 14, h => {
  let (P, rect, txt, ln, curve, pl) = (h.P, h.rect, h.txt, h.ln, h.curve, h.pl)
  let bgc = rgb("#ebebeb")
  let sans = "Arial"
  let X0 = 140
  let X1 = 1310
  let Y0 = 10
  let B = 520
  rect(X0, Y0, X1, B, fill: bgc, stroke: none)
  // 坐标：x 值 0..6000 映射到 360..1300
  let X(x) = 360 + x * (1300 - 360) / 6000
  // y 值 0..0.001 映射到 520..10
  let Y(v) = 520 - v * (510 / 0.001)
  // 网格
  for v in (0.00025, 0.0005, 0.00075, 0.001) {
    ln((X0, Y(v)), (X1, Y(v)), stroke: st(white, 1.4pt))
  }
  for x in (0, 1000, 2000, 3000, 4000, 5000, 6000) {
    ln((X(x), Y0), (X(x), B), stroke: st(white, 1.4pt))
  }
  // 两条正态密度曲线
  let g1(x) = 0.00098 * calc.exp(-0.5 * ((x - 1000) / 340) * ((x - 1000) / 340))
  let g2(x) = 0.00066 * calc.exp(-0.5 * ((x - 4000) / 480) * ((x - 4000) / 480))
  let p1 = ()
  let p2 = ()
  for i in range(0, 121) {
    let xv = -600 + i * 7000 / 120
    p1.push((X(xv), Y(g1(xv))))
    p2.push((X(xv), Y(g2(xv))))
  }
  // 填充
  let f1 = ((X(0), B),)
  for i in range(0, 101) {
    let xv = i * 4000 / 100
    f1.push((X(xv), Y(g1(xv))))
  }
  f1.push((X(4000), B))
  pl(f1, fill: rgb("#c9c2dd"), stroke: none, close: true)
  let f2 = ((X(1000), B),)
  for i in range(0, 101) {
    let xv = 1000 + i * 5000 / 100
    f2.push((X(xv), Y(g2(xv))))
  }
  f2.push((X(6000), B))
  pl(f2, fill: rgb("#c6ddc9"), stroke: none, close: true)
  curve(p1, stroke: st(ink, 1.8pt))
  curve(p2, stroke: st(ink, 1.8pt))
  // 横轴基线
  ln((X(0), B), (X(6000), B), stroke: st(ink, 2pt))
  // 刻度与标签
  for x in (0, 2000, 4000, 6000) {
    txt(X(x), 566, str(x), size: 12pt, font: sans)
  }
  txt(720, 640, [迷宫求解时间（毫秒）], size: 13pt, weight: "bold", font: sans)
  for (v, lab) in ((0.001, "0.00100"), (0.00075, "0.00075"), (0.0005, "0.00050"), (0.00025, "0.00025"), (0, "0.00000")) {
    txt(126, Y(v) + 5, lab, size: 12pt, anchor: "east", font: sans)
  }
  txt(48, 280, [概率密度函数], size: 13pt, angle: -90deg, weight: "bold", font: sans)
})
