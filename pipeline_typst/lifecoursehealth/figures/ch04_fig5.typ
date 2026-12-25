// ============================================================
//  图 4.5（原 ch04_fig5.png） 自由放养猕猴暴力伤害发生率，
//  按限制应激与反应性状态划分（1992 低应激 vs 1993 高应激）。
//  原图 854×579；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 854
#let H = 579
#let wcm = 15
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let x0 = 180
  let x1 = 835
  let ytop = 22
  let ybot = 478
  let y(v) = ybot - v * (ybot - ytop) / 12

  // 纵轴、横轴与刻度
  ln((x0, ytop - 8), (x0, ybot), stroke: st(c-ink, 1.0pt))
  ln((x0, ybot), (x1, ybot), stroke: st(c-ink, 1.0pt))
  for v in (0, 2, 4, 6, 8, 10, 12) {
    ln((x0 - 8, y(v)), (x0, y(v)), stroke: st(c-ink, 0.9pt))
    txt(x0 - 16, y(v), str(v), size: 8.4pt, anchor: "east")
  }

  // 两条折线：低反应性（黑菱形）与高反应性（灰方块）
  let x1d = 342
  let x2d = 682
  let low = (4.0, 5.0)
  let high = (1.0, 10.3)
  ln((x1d, y(low.at(0))), (x2d, y(low.at(1))), stroke: st(rgb("#111111"), 1.4pt))
  ln((x1d, y(high.at(0))), (x2d, y(high.at(1))), stroke: st(rgb("#999999"), 1.8pt))
  // 菱形与方块标记
  pl(((x1d, y(low.at(0)) - 10), (x1d + 10, y(low.at(0))), (x1d, y(low.at(0)) + 10), (x1d - 10, y(low.at(0)))), fill: rgb("#111111"), stroke: none, close: true)
  pl(((x2d, y(low.at(1)) - 10), (x2d + 10, y(low.at(1))), (x2d, y(low.at(1)) + 10), (x2d - 10, y(low.at(1)))), fill: rgb("#111111"), stroke: none, close: true)
  rect(x1d - 11, y(high.at(0)) - 11, x1d + 11, y(high.at(0)) + 11, fill: rgb("#999999"), stroke: none)
  rect(x2d - 11, y(high.at(1)) - 11, x2d + 11, y(high.at(1)) + 11, fill: rgb("#999999"), stroke: none)

  // 图例框
  rect(175, 34, 628, 139, fill: white, stroke: st(luma(150), 0.9pt))
  ln((198, 62), (246, 62), stroke: st(rgb("#111111"), 1.4pt))
  pl(((222, 52), (232, 62), (222, 72), (212, 62)), fill: rgb("#111111"), stroke: none, close: true)
  txt(258, 62, [低反应性], size: 9.0pt, weight: "bold", anchor: "west")
  ln((198, 110), (246, 110), stroke: st(rgb("#999999"), 1.8pt))
  rect(211, 99, 233, 121, fill: rgb("#999999"), stroke: none)
  txt(258, 110, [高反应性], size: 9.0pt, weight: "bold", anchor: "west")

  // 横轴标签
  txt(x1d, ybot + 32, [1992（低应激）], size: 8.4pt, weight: "bold")
  txt(x2d, ybot + 32, [1993（高应激）], size: 8.4pt, weight: "bold")
  txt(510, 555, [研究年份], size: 9.0pt, weight: "bold")

  // 纵轴标题（三行，旋转）
  txt(26, 250, [伤害发生率], size: 8.6pt, weight: "bold", angle: -90deg)
  txt(52, 250, [（每 12 个月期间], size: 8.6pt, weight: "bold", angle: -90deg)
  txt(78, 250, [伤害次数）], size: 8.6pt, weight: "bold", angle: -90deg)
}, length: 1cm))
