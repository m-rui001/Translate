// 图 6.10  每个实验室机器人数量的频数分布（柱状图）
// 原图 1064×1056
#import "_kit.typ": *
#fig(1064, 1056, wcm: 12, h => {
  let (P, rect, txt, ln, pl) = (h.P, h.rect, h.txt, h.ln, h.pl)
  let bgc = rgb("#ebebeb")
  let bar = rgb("#4b4087")
  let sans = "Arial"
  // 绘图区
  let X0 = 86
  let X1 = 1044
  let Y0 = 12
  let Y1 = 990
  rect(X0, Y0, X1, Y1, fill: bgc, stroke: none)
  // 坐标换算：x=1..20 位于 137..1012；y=0 在 925，y=3 在 44
  let X(k) = 137 + (k - 1) * 46.05
  let Yv(v) = 925 - v * 293.7
  // 横向网格（0.5 间隔）与纵向网格
  for v in (0, 0.5, 1, 1.5, 2, 2.5, 3) {
    ln((X0, Yv(v)), (X1, Yv(v)), stroke: st(white, 1.2pt))
  }
  for k in range(1, 21) {
    ln((X(k) - 23, Y0), (X(k) - 23, Y1), stroke: st(white, 1.2pt))
  }
  // 柱
  let bars = ((1, 1), (5, 1), (7, 1), (10, 2), (12, 3), (15, 1), (20, 1))
  for (k, v) in bars {
    let cx = X(k)
    rect(cx - 23.5, Yv(v), cx + 23.5, 925, fill: bar, stroke: none)
  }
  // y 轴刻度标签
  for v in (0, 1, 2, 3) {
    txt(78, Yv(v), str(v), size: 11pt, anchor: "east", font: sans)
    ln((X0 - 6, Yv(v)), (X0, Yv(v)), stroke: st(ink, 0.8pt))
  }
  // x 轴标签
  for k in range(1, 21) {
    txt(X(k), 1018, str(k), size: 11pt, font: sans)
  }
  // 轴标题
  txt(24, 500, [频率], size: 13pt, angle: -90deg, font: sans)
  txt(570, 1046, [机器人数量], size: 13pt, font: sans)
})
