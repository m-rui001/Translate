// 图 15.5　不同质量与时间尺度下的量子/经典系统，以及自发坍缩模型（DP、GRW）与自引力效应可检验区
// 双对数坐标：质量 mass (amu) 10^-1–10^30，时间 time (s) 10^-9–10^6。彩色点、虚线、粉红目标区与图例逐项重绘。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1565
#let H = 1086
#let w-cm = 16
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
// 粗箭头多边形（尾部宽 w，箭头宽 hw、长 hl）
#let arrow(x0, y0, x1, y1, w, hw, hl, col) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let px = -uy
  let py = ux
  let bx = x1 - hl * ux
  let by = y1 - hl * uy
  let pts = (
    (x0 + w * px, y0 + w * py),
    (bx + w * px, by + w * py),
    (bx + hw * px, by + hw * py),
    (x1, y1),
    (bx - hw * px, by - hw * py),
    (bx - w * px, by - w * py),
    (x0 - w * px, y0 - w * py),
  )
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: col, stroke: none)
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let axis = rgb("#7e7e7e")
  let txt = rgb("#7a7a7a")
  let igno = rgb("#222222")
  let red = rgb("#df3022")
  let blue = rgb("#2e45a1")
  let grn = rgb("#0a8c0e")
  let grnl = rgb("#5fc64b")
  let orn = rgb("#e34a0e")
  let grd = rgb("#e0e0e1")
  // 坐标映射：质量对数、时间对数
  let X(m) = 236.5 + 42.43 * m
  let Y(t) = 113.5 + (6 - t) * 54

  // ---------- 黄色“photons”竖带 ----------
  draw.rect(P(194.5, 110), P(216, 923), fill: rgb("#ebe132"), stroke: none)
  draw.rect(P(194.5, 110), P(216, 923), fill: none, stroke: (paint: rgb("#4a9a2e"), thickness: 0.7pt, dash: (1.1pt, 1.3pt)))
  draw.content(P(207, 535), text(size: 9.4pt, rotate(-90deg, reflow: true)[光子]))

  // ---------- 粉红目标区（绿点线框） ----------
  draw.rect(P(618, 227), P(890, 324), fill: rgb("#f98080"), stroke: (paint: rgb("#78b850"), thickness: 0.7pt, dash: (1.1pt, 1.3pt)))

  // ---------- 灰虚线与橙虚线 ----------
  let gdash = (paint: grd, thickness: 1.25pt, dash: (4.5pt, 3.0pt))
  // DP 坍缩模型线
  draw.line(P(599, 110), P(982, 923), stroke: gdash)
  // GRW 坍缩模型线
  draw.line(P(664, 110), P(1295, 923), stroke: gdash)
  // 宽/窄波函数分界（橙色虚线）
  draw.line(P(750, 110), P(368, 923), stroke: (paint: orn, thickness: 1.25pt, dash: (3.2pt, 2.2pt)))
  // 自引力可检验区（绿色长虚线）
  let gcurve = ((667, 117), (670, 140), (674, 175), (678, 200), (682, 218), (688, 233), (697, 241), (712, 244), (740, 248), (780, 249), (1505, 249))
  draw.line(..gcurve.map(p => P(p.at(0), p.at(1))), stroke: (paint: grnl, thickness: 1.4pt, dash: (4.8pt, 2.8pt)))

  // ---------- 坐标框、刻度 ----------
  let fr = 0.75pt + axis
  draw.rect(P(194.5, 110), P(1510, 923), stroke: fr, fill: none)
  // x 轴主/次刻度（上下两边，向内）
  for k in range(0, 8) {
    let x = 236.5 + 42.43 * 4 * k
    draw.line(P(x, 923), P(x, 911), stroke: fr)
    draw.line(P(x, 110), P(x, 122), stroke: fr)
  }
  for k in range(0, 8) {
    let x = 236.5 + 42.43 * (2 + 4 * k)
    if x < 1508 {
      draw.line(P(x, 923), P(x, 917), stroke: fr)
      draw.line(P(x, 110), P(x, 116), stroke: fr)
    }
  }
  // y 轴刻度（每十倍频，向右伸到黄色带右缘）
  for k in range(0, 15) {
    let y = 164 + 54.2 * k
    draw.line(P(194.5, y), P(216, y), stroke: fr)
  }
  // y 轴数字（10^6、100、10^-2、10^-6）
  let yl = ((113.5, [10#super[6]]), (330, [100]), (545, [10#super[−2]]), (762, [10#super[−6]]))
  for (yy, t) in yl {
    draw.content(P(184, yy), text(size: 9.4pt, fill: txt)[#t], anchor: "east")
  }
  // x 轴数字
  let xl = ((236.5, [1]), (406.5, [10#super[4]]), (575.5, [10#super[8]]), (745.5, [10#super[12]]), (915.5, [10#super[16]]), (1085.5, [10#super[20]]), (1255.5, [10#super[24]]), (1424.5, [10#super[28]]))
  for (xx, t) in xl {
    draw.content(P(xx, 962), text(size: 9.4pt, fill: txt)[#t])
  }
  // 轴标题
  draw.content(P(62, 519), text(size: 9.8pt, fill: txt, rotate(-90deg, reflow: true)[时间（s）]))
  draw.content(P(870, 1021), text(size: 9.8pt, fill: txt)[质量（amu）])

  // ---------- 数据点 ----------
  let dot(x, y, c) = draw.circle(P(x, y), radius: 9 * u, fill: c, stroke: none)
  // 量子系统（红）
  dot(236, 701, red)   // COW (neutrons)
  dot(320, 410, red)   // Atomic Fountain
  dot(407, 596, red)   // Matter Wave
  dot(874, 874, red)   // Mechanical resonators
  // 中间尺度（灰）
  dot(320, 296, rgb("#989898"))   // MAIUS (BECs)
  dot(787, 437, rgb("#989898"))   // supercond. Microsph.
  // 经典系统（蓝）
  dot(1387, 218, blue)  // LISA Pathfinder
  dot(1441, 419, blue)  // LIGO

  // ---------- 文字标签 ----------
  let lab(x, y, t, size: 8.9pt, fill: igno, anchor: "west") = draw.content(P(x, y), text(size: size, fill: fill)[#t], anchor: anchor)
  lab(270, 681, [COW（中子）])
  lab(320, 400, [原子喷泉])
  lab(420, 584, [物质波])
  lab(882, 858, [机械谐振器])
  lab(335, 277, [MAIUS（BEC）])
  lab(798, 416, [超导微球])
  lab(1142, 203, [LISA#h(0.35em) Pathfinder])
  lab(1358, 437, [LIGO])
  // 目标区文字（黑色粗体）
  draw.content(P(863, 356), text(size: 12.4pt, weight: "bold", fill: igno)[提案目标])
  // 自引力效应文字（绿色粗体）与绿色箭头
  draw.content(P(1098, 148), text(size: 9.3pt, weight: "bold", fill: grn)[自引力效应可检验])
  arrow(949, 181, 981, 244, 4.5, 11, 24, grn)
  // 黑色指示箭头
  arrow(772, 324, 744, 266, 4.2, 10, 24, black)
  // 坍缩模型文字（灰色）
  draw.content(P(1066, 600), text(size: 9.1pt, fill: txt)[GRW 塌缩模型])
  draw.content(P(860, 688), text(size: 9.1pt, fill: txt)[DP 塌缩模型])
  // 橙色文字
  draw.content(P(450, 762), text(size: 9pt, fill: orn)[宽 / 窄])
  draw.content(P(433, 803), text(size: 9pt, fill: orn)[波函数])
  draw.content(P(455, 843), text(size: 9pt, fill: orn)[分界])

  // ---------- 图例（灰色点线框） ----------
  draw.rect(P(1225, 647), P(1476, 777), fill: white, stroke: (paint: rgb("#8a8a8a"), thickness: 0.9pt, dash: (1.2pt, 1.4pt)))
  dot(1260, 682, red)
  dot(1260, 734, blue)
  lab(1305, 683, [量子], size: 9.2pt)
  lab(1305, 734, [经典], size: 9.2pt)
})
