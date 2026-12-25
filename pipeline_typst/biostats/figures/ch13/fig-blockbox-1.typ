#import "../_vec_common.typ": *
// 分块设计下的 生物标志物水平 箱线图：左图为校正块前，右图为块调整后
#fig(680, 480, 11 / 680, P => {
  draw.rect(P(0, 0), P(680, 480), fill: white, stroke: none)
  gpanel(P, 55, 20, 330, 420, xg: (105, 195, 290), yg: (55, 150, 250, 350))
  gpanel(P, 360, 20, 640, 420, xg: (410, 500, 595), yg: (55, 150, 250, 350))
  let blue = rgb("#1a2ae0")
  // 面板 1（未校正）：disease 与 healthy 箱体
  let boxplot(cx, ymin, yq1, ymed, yq3, ymax, pts) = {
    draw.line(P(cx, ymin), P(cx, ymax), stroke: (paint: blue, thickness: 1.4pt))
    draw.rect(P(cx - 38, yq3), P(cx + 38, yq1), fill: white, stroke: (paint: blue, thickness: 1.6pt))
    draw.line(P(cx - 38, ymed), P(cx + 38, ymed), stroke: (paint: blue, thickness: 2.2pt))
    for (dx, yy, c) in pts { draw.circle(P(cx + dx, yy), radius: 4pt, fill: c, stroke: none) }
  }
  let k = black
  boxplot(120, 120, 275, 240, 165, 95, ((0, 130, k), (8, 205, k), (-5, 225, k), (10, 250, k), (0, 280, k)))
  boxplot(235, 150, 340, 265, 180, 130, ((-15, 160, k), (-5, 245, k), (15, 300, k), (5, 320, k), (20, 255, k)))
  // 面板 2（校正后）：颜色点为 time 1/2/3
  let c1 = rgb("#ef7a72")
  let c2 = rgb("#3aa05a")
  let c3 = rgb("#6a8fe0")
  boxplot(425, 120, 285, 240, 165, 95, ((0, 140, c1), (5, 200, c1), (2, 265, c3), (10, 280, c2), (-5, 180, c2)))
  boxplot(540, 150, 340, 265, 180, 130, ((-10, 180, c3), (0, 240, c2), (15, 300, c3), (5, 320, c2), (20, 255, c1)))
  // 轴标签
  for (cx, s) in ((120, [疾病]), (235, [健康]), (425, [疾病]), (540, [健康])) {
    draw.content(P(cx, 450), anchor: "center", text(size: 8pt, rotate(30deg, reflow: true, s)))
  }
  t(P, 190, 468, [状态], size: 9pt, anchor: "center")
  t(P, 495, 468, [状态], size: 9pt, anchor: "center")
  for (x, s) in ((45, [1]), (45, [2]), (45, [3])) {}
  for (y, s) in ((350, [1]), (250, [2]), (150, [3])) { t(P, 45, y, s, size: 8pt, anchor: "end") }
  for (y, s) in ((350, [1]), (250, [2]), (150, [3])) { t(P, 350, y, s, size: 8pt, anchor: "end") }
  t(P, 22, 210, [生物标志物水平], size: 9pt, anchor: "center", rot: -90deg)
  // 图例
  t(P, 590, 150, [时间], size: 9pt)
  for (i, (c, s)) in ((c1, "1"), (c2, "2"), (c3, "3")).enumerate() {
    draw.circle(P(596, 180 + i * 30), radius: 4pt, fill: c, stroke: none)
    t(P, 612, 186 + i * 30, s, size: 8pt)
  }
})
