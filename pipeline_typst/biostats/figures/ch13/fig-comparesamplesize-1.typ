#import "../_vec_common.typ": *
// 样本量对比较的影响：左图小样本（分布重叠），右图大样本（差异显著）
#fig(592, 480, 11 / 592, P => {
  draw.rect(P(0, 0), P(592, 480), fill: white, stroke: none)
  gpanel(P, 50, 20, 295, 410, xg: (100, 180, 250), yg: (55, 140, 230, 320))
  gpanel(P, 310, 20, 555, 410, xg: (360, 440, 510), yg: (55, 140, 230, 320))
  let blue = rgb("#1a2ae0")
  // 左图：两个小样本箱线图
  let bp(cx, ymin, yq1, ymed, yq3, ymax, pts) = {
    draw.line(P(cx, ymin), P(cx, ymax), stroke: (paint: blue, thickness: 1.4pt))
    draw.rect(P(cx - 34, yq3), P(cx + 34, yq1), fill: white, stroke: (paint: blue, thickness: 1.6pt))
    draw.line(P(cx - 34, ymed), P(cx + 34, ymed), stroke: (paint: blue, thickness: 2.2pt))
    for (dx, yy) in pts { draw.circle(P(cx + dx, yy), radius: 4pt, fill: black, stroke: none) }
  }
  bp(100, 100, 260, 225, 155, 85, ((0, 150), (6, 215), (-8, 190), (10, 175), (0, 95)))
  bp(220, 140, 320, 250, 170, 125, ((-10, 160), (10, 210), (0, 290), (14, 330), (5, 310)))
  // 右图：大量点沿纵向分布，箱线图
  bp(380, 120, 310, 255, 180, 85, ())
  for k in range(36) {
    let s = calc.sin(k * 0.71) * calc.sin(k * 0.17)
    draw.circle(P(340 + 30 * s + (if k < 18 { 0 } else { 75 }), 230 - 70 * calc.abs(calc.cos(k * 0.53)) - 8 * calc.sin(k * 0.3)),
      radius: 3.4pt, fill: black, stroke: none)
  }
  bp(520, 130, 330, 265, 185, 85, ())
  for k in range(40) {
    let s = calc.sin(k * 0.83) * calc.sin(k * 0.19)
    draw.circle(P(495 + 28 * s, 265 - 100 * calc.abs(calc.cos(k * 0.61)) - 10 * calc.sin(k * 0.37)),
      radius: 3.4pt, fill: black, stroke: none)
  }
  // 红色双向箭头（右图两组之间）
  draw.line(P(445, 190), P(445, 300), stroke: (paint: rgb("#e01b1b"), thickness: 10pt))
  draw.line(P(445, 190), P(425, 215), P(465, 215), closed: true, fill: rgb("#e01b1b"), stroke: none)
  draw.line(P(445, 300), P(425, 275), P(465, 275), closed: true, fill: rgb("#e01b1b"), stroke: none)
  // 轴
  for (cx, s) in ((100, [疾病]), (220, [健康]), (380, [健康]), (520, [疾病])) {
    draw.content(P(cx, 440), anchor: "center", text(size: 9pt, rotate(30deg, reflow: true, s)))
  }
  t(P, 170, 462, [状态], size: 10pt, anchor: "center")
  t(P, 430, 462, [状态], size: 10pt, anchor: "center")
  for (y, s) in ((320, [1]), (230, [2]), (140, [3])) { t(P, 42, y, s, size: 8pt, anchor: "end") }
  for (y, s) in ((320, [1]), (230, [2]), (140, [3])) { t(P, 302, y, s, size: 8pt, anchor: "end") }
  t(P, 18, 200, [生物标志物水平], size: 9pt, anchor: "center", rot: -90deg)
})
