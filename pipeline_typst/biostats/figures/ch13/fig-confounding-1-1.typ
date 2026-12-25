#import "../_vec_common.typ": *
// 批次混杂示意：两个 batch 中 disease/healthy 的 biomarker 分布差异不同
#fig(680, 480, 11 / 680, P => {
  draw.rect(P(0, 0), P(680, 480), fill: white, stroke: none)
  gpanel(P, 55, 20, 295, 400, xg: (105, 180, 240), yg: (55, 150, 240, 330, 390))
  gpanel(P, 345, 20, 585, 400, xg: (395, 470, 530), yg: (55, 150, 240, 330, 390))
  let blue = rgb("#1a2ae0")
  let bp(cx, pts, c) = {
    // 点
    for (dx, yy) in pts { draw.circle(P(cx + dx, yy), radius: 4pt, fill: c, stroke: none) }
    // 简单箱体（窄）
    let ys = pts.map(((_, y)) => y)
    let n = ys.len()
    let lo = ys.at(0)
    let hi = ys.at(0)
    for y in ys { lo = calc.min(lo, y); hi = calc.max(hi, y) }
    draw.rect(P(cx - 28, lo - 10), P(cx + 28, hi + 10), fill: none, stroke: (paint: blue, thickness: 1.6pt))
    draw.line(P(cx - 28, (lo + hi) / 2), P(cx + 28, (lo + hi) / 2), stroke: (paint: blue, thickness: 2pt))
  }
  let b1 = rgb("#ef7a72")
  let b2 = rgb("#1fb6c8")
  // Batch 1 面板：disease 高位、healthy 低位
  bp(105, ((0, 75), (8, 88), (-8, 95), (4, 110), (12, 100)), b1)
  bp(185, ((0, 300), (6, 310), (-6, 320), (8, 305), (0, 330)), b1)
  // Batch 2 面板
  bp(395, ((0, 72), (8, 82), (-8, 96), (4, 105), (10, 90)), b2)
  bp(475, ((0, 300), (6, 315), (-6, 322), (8, 310), (0, 330)), b2)
  for (cx, s) in ((105, [疾病]), (185, [健康]), (395, [疾病]), (475, [健康])) {
    draw.content(P(cx, 430), anchor: "center", text(size: 8pt, rotate(30deg, reflow: true, s)))
  }
  t(P, 150, 452, [状态], size: 9pt, anchor: "center")
  t(P, 440, 452, [状态], size: 9pt, anchor: "center")
  for (y, s) in ((330, [1.4]), (240, [1.6]), (150, [1.8]), (55, [2.0])) { t(P, 48, y, s, size: 8pt, anchor: "end") }
  for (y, s) in ((330, [1.4]), (240, [1.6]), (150, [1.8]), (55, [2.0])) { t(P, 338, y, s, size: 8pt, anchor: "end") }
  t(P, 20, 200, [生物标志物水平], size: 9pt, anchor: "center", rot: -90deg)
  // 图例
  t(P, 605, 200, [batch], size: 9pt)
  for (i, (c, s)) in ((b1, "Batch 1"), (b2, "Batch 2")).enumerate() {
    draw.circle(P(612, 235 + i * 32), radius: 4.5pt, fill: c, stroke: none)
    t(P, 626, 241 + i * 32, s, size: 8pt)
  }
})
