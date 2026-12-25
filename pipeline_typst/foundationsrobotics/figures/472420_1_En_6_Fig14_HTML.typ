// 图 6.14  总平方和、模型平方和与残差平方和示意
// 原图 1181×728
#import "_kit.typ": *
#fig(1181, 728, wcm: 12, h => {
  let (P, rect, circle, txt, ln, arr, curve, pl) = (h.P, h.rect, h.circle, h.txt, h.ln, h.arr, h.curve, h.pl)
  let bgc = rgb("#ebebeb")
  let blue = rgb("#2b4c9b")
  let redc = rgb("#d62728")
  let green = rgb("#1a8a3c")
  rect(0, 0, 1181, 728, fill: bgc, stroke: none)
  // 白色网格
  for i in range(0, 15) {
    ln((i * 78, 0), (i * 78, 728), stroke: st(white, 1.2pt))
  }
  for j in range(0, 9) {
    ln((0, j * 80), (1181, j * 80), stroke: st(white, 1.2pt))
  }
  // 坐标轴
  arr((8, 700), (8, 30), col: ink, t: 2pt, scale: 0.55)
  arr((8, 700), (1170, 700), col: ink, t: 2pt, scale: 0.55)
  txt(20, 26, [$y$], size: 13pt)
  txt(1164, 682, [$x$], size: 13pt)
  // 回归线（蓝）
  ln((10, 594), (1150, 112), stroke: st(blue, 2pt))
  // 均值线（红实线）与数据点均值（红虚线）
  ln((8, 444), (1160, 444), stroke: st(redc, 1.8pt))
  ln((8, 236), (1160, 236), stroke: st(redc, 1.8pt, dash: "dashed"))
  ln((710, 10), (710, 700), stroke: st(redc, 1.8pt, dash: "dashed"))
  // 数据点
  let pts = ((110, 390), (435, 564), (710, 234), (912, 120), (1072, 300))
  for q in pts {
    circle(q.at(0), q.at(1), 10, fill: ink)
  }
  // 绿色花括号（以折线近似）
  let brace(x, y0, y1, dir) = {
    let ym = (y0 + y1) / 2
    let w = 14 * dir
    let w2 = 8 * dir
    pl(((x, y0), (x + w, y0 + 10), (x + w2, y0 + 24), (x + w2, ym - 12),
        (x + w, ym), (x + w2, ym + 12), (x + w2, y1 - 24),
        (x + w, y1 - 10), (x, y1)), stroke: st(green, 2.2pt))
  }
  // SS_residual：均值虚线到回归线（x≈665）
  brace(662, 236, 300, 1)
  // SS_model：均值实线到回归线（x≈655）
  brace(672, 300, 444, 1)
  // SS_total：均值实线到数据点（x≈750）
  brace(754, 236, 444, 1)
  // 标注
  txt(520, 278, [$S S_("残差")$], size: 12pt)
  txt(552, 388, [$S S_("模型")$], size: 12pt)
  txt(838, 338, [$S S_("总计")$], size: 12pt)
})
