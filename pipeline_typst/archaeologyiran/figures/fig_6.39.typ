// =====================================================================
// 图 6.39 —— 贾法拉巴德（Djaffarabad）遗址平面图（第 4 层）
// 原图：figures/fig_6.39.jpg（355×516）
// 说明：法文原图：斜线阴影为发掘区/堆积范围，粗黑为探沟与建筑墙；
//       虚线包围区标注 TRANCHEE PRINCIPALE（主探沟），网格交点以小十字
//       与字母 A–G / 数字 1–7 标示；右下为图名、比例 50 m、层位与线段比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 355
#let H = 516
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.2pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let grey = rgb("#9a9a9a")
#let ln = (paint: ink, thickness: 0.5pt)

// 斜线填充多边形（hachure）
#let hach(pts, n: 22, col: ink, th: 0.35pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  let xs = pts.map(p => p.at(0))
  let ys = pts.map(p => p.at(1))
  let x0 = calc.min(..xs)
  let x1 = calc.max(..xs)
  let y0 = calc.min(..ys)
  let y1 = calc.max(..ys)
  for k in range(n) {
    let t = (k + 0.5) / n
    draw.line(P(x0 + (x1 - x0) * t - 8, y0 + 4), P(x0 + (x1 - x0) * t + 8, y1 - 4),
      stroke: (paint: col, thickness: th))
  }
}
// 细条带（墙/探沟）以短斜线排线示意
#let hatchband(a, b, w: 6, n: 20) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let tx = dx / len
  let ty = dy / len
  let nx = -ty
  let ny = tx
  let poly = (
    (a.at(0) - nx * w / 2, a.at(1) - ny * w / 2), (b.at(0) - nx * w / 2, b.at(1) - ny * w / 2),
    (b.at(0) + nx * w / 2, b.at(1) + ny * w / 2), (a.at(0) + nx * w / 2, a.at(1) + ny * w / 2),
  )
  draw.line(..poly.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: ink, thickness: 0.4pt))
  for j in range(n + 1) {
    let t = (j + 0.5) / (n + 1)
    let cx = a.at(0) + dx * t
    let cy = a.at(1) + dy * t
    draw.line(P(cx - nx * w / 2, cy - ny * w / 2), P(cx + nx * w / 2, cy + ny * w / 2),
      stroke: (paint: ink, thickness: 0.3pt))
  }
}
// 十字网格点
#let crossmark(x, y) = {
  draw.line(P(x - 5, y), P(x + 5, y), stroke: (paint: ink, thickness: 0.45pt))
  draw.line(P(x, y - 5), P(x, y + 5), stroke: (paint: ink, thickness: 0.45pt))
}
// 小字
#let t(x, y, s, sz: 4.4pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 网格与边界点 =================
  // 顶部字母与左右数字
  for (x, s) in ((22, "A"), (78, "B"), (134, "C"), (190, "D"), (246, "E"), (302, "F"), (344, "G")) {
    draw.content(P(x, 12), text(size: 5.5pt)[#s], anchor: "center")
  }
  for (y, s) in ((60, "7"), (140, "6"), (228, "5"), (308, "4"), (398, "3"), (474, "2")) {
    draw.content(P(8, y), text(size: 5.5pt)[#s], anchor: "center")
  }
  for x in (22, 78, 134, 190, 246, 302, 344) {
    for y in (44, 130, 218, 300, 390, 470) { crossmark(x, y) }
  }
  // 外围虚线框（发掘区边界）
  draw.line(P(22, 36), P(344, 36), P(344, 478), P(22, 478), close: true,
    stroke: (paint: ink, thickness: 0.45pt, dash: (4pt, 3pt)))

  // ================= 主探沟区与斜线阴影堆积 =================
  // 自左上向右下延伸的斜向主探沟（TRANCHEE PRINCIPALE）
  draw.line(P(120, 44), P(344, 44), P(344, 250), P(270, 250), P(250, 300), P(190, 300),
    P(190, 360), P(120, 360), close: true, stroke: (paint: ink, thickness: 0.5pt, dash: (4pt, 3pt)))
  // 中部斜向台阶（阴影带）：从左上到右下的一条宽斜带
  hach(((150, 46), (250, 46), (268, 88), (330, 96), (344, 120), (344, 214), (270, 208),
    (250, 170), (196, 164)), n: 26)
  // 上缘横带阴影
  hach(((62, 46), (150, 46), (160, 88), (100, 96)), n: 16)
  // 左上小矩形探方
  draw.rect(P(36, 80), P(58, 104), fill: white, stroke: ln)
  draw.rect(P(40, 84), P(54, 100), fill: none, stroke: ln)
  t(47, 114, "探沟 1", sz: 3.6pt)
  // 中部大斜带（长探沟，向左下延伸）
  hach(((120, 150), (250, 160), (300, 200), (316, 250), (220, 270), (120, 270), (74, 250), (92, 196)), n: 34)
  // 斜带中的黑色墙体群
  draw.line(P(150, 196), P(176, 190), P(180, 210), P(154, 218), close: true, fill: ink, stroke: none)
  draw.line(P(196, 204), P(224, 196), P(230, 220), P(200, 228), close: true, fill: ink, stroke: none)
  draw.line(P(240, 186), P(266, 192), P(262, 214), P(236, 208), close: true, fill: ink, stroke: none)
  for k in range(3) { draw.line(P(150 + k * 26, 232), P(168 + k * 26, 228), stroke: (paint: ink, thickness: 1.4pt)) }
  // 斜带中部小格与编号
  draw.rect(P(190, 228), P(214, 248), fill: white, stroke: ln)
  t(202, 238, "发掘区", sz: 3.6pt)
  t(128, 168, "secteur 2", sz: 3.6pt)
  // 右上角黑色建筑墙（粗黑直角）
  draw.line(P(286, 46), P(292, 46), P(300, 100), P(340, 108), P(340, 114), P(294, 106),
    P(286, 66), close: true, fill: ink, stroke: none)
  draw.line(P(310, 96), P(316, 150), P(344, 156), P(344, 148), P(322, 144), P(316, 92), close: true,
    fill: ink, stroke: none)
  draw.rect(P(296, 52), P(330, 92), fill: white, stroke: ln)
  t(314, 70, "bât.", sz: 3.8pt)

  // ================= 左侧：方形发掘块（含墓葬/人骨） =================
  hach(((44, 200), (104, 200), (104, 260), (44, 260)), n: 16)
  draw.rect(P(44, 200), P(104, 260), fill: none, stroke: (paint: ink, thickness: 0.8pt))
  // 内部两块（一深一浅）
  draw.line(P(50, 206), P(72, 204), P(74, 232), P(52, 234), close: true, fill: ink, stroke: none)
  draw.rect(P(74, 204), P(98, 226), fill: white, stroke: ln)
  t(86, 214, "4", sz: 4.4pt)
  // 人骨/石堆示意
  draw.circle(P(64, 244), radius: 6 * u, fill: white, stroke: ln)
  draw.line(P(58, 244), P(70, 244), stroke: ln)
  draw.line(P(64, 238), P(64, 250), stroke: ln)
  t(86, 244, "sép.", sz: 3.6pt)
  t(72, 270, "fouille 1", sz: 3.8pt)

  // 中部小型建筑（白墙灰填充）
  draw.line(P(104, 216), P(166, 208), P(170, 240), P(110, 248), close: true, fill: white, stroke: ln)
  for k in range(3) { draw.line(P(118 + k * 14, 214), P(120 + k * 14, 244), stroke: ln) }
  t(140, 258, "bât. 2", sz: 3.8pt)
  // 中部墙体（长斜向细线）
  draw.line(P(100, 160), P(190, 170), P(220, 190), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(160, 150), P(196, 180), stroke: ln)

  // 中央椭圆虚线区（TRANCHEE PRINCIPALE）
  let el = ()
  for k in range(36) {
    let a = k * 10deg
    el.push(P(234 + 96 * calc.cos(a), 300 + 54 * calc.sin(a)))
  }
  draw.line(..el, close: true, stroke: (paint: ink, thickness: 0.45pt, dash: (4pt, 3pt)))
  t(234, 300, "主探沟", sz: 5pt)

  // 椭圆上方灰点堆积（弧形）
  for k in range(22) {
    let a = (200 + k * 6) * 1deg
    draw.circle(P(232 + 52 * calc.cos(a), 268 + 16 * calc.sin(a)), radius: 1.6 * u, fill: ink, stroke: none)
  }
  t(252, 276, "cendre", sz: 3.6pt)

  // 右侧斜向带（黑线 + 细条）
  hach(((270, 214), (344, 230), (344, 290), (290, 272)), n: 14)
  draw.line(P(276, 232), P(340, 250), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(286, 262), P(338, 282), stroke: (paint: ink, thickness: 1.6pt))
  t(318, 296, "fosse", sz: 3.6pt)

  // ================= 左下：粗黑墙建筑（矩形院落） =================
  // 斜置粗黑墙
  draw.line(P(70, 336), P(146, 328), P(150, 380), P(74, 390), close: true,
    stroke: (paint: ink, thickness: 4.4pt))
  draw.line(P(74, 362), P(148, 354), stroke: (paint: ink, thickness: 3pt))
  draw.line(P(112, 332), P(116, 386), stroke: (paint: ink, thickness: 3pt))
  // 内部白色
  draw.rect(P(82, 340), P(104, 356), fill: white, stroke: none)
  t(93, 348, "bât. 3", sz: 4pt)
  // 东侧小间与圆坛
  draw.line(P(140, 344), P(176, 340), P(180, 372), P(144, 376), close: true, fill: white, stroke: ln)
  draw.circle(P(160, 358), radius: 9 * u, fill: white, stroke: ln)
  draw.circle(P(160, 358), radius: 4 * u, fill: ink, stroke: none)
  // 右上传出墙
  draw.line(P(140, 330), P(196, 322), stroke: (paint: ink, thickness: 3pt))
  draw.line(P(192, 322), P(198, 372), stroke: (paint: ink, thickness: 2.6pt))

  // ================= 中下部：探沟与小建筑群 =================
  // 细长阶梯状探方
  for y in (398, 418, 438, 458) {
    draw.line(P(90, y), P(150, y - 6), P(150, y + 6), P(90, y + 12), close: true, fill: none, stroke: ln)
  }
  t(118, 474, "探沟 2", sz: 3.8pt)
  // 中部小建筑（斜置）
  draw.line(P(148, 410), P(190, 402), P(198, 438), P(156, 446), close: true, fill: white, stroke: ln)
  draw.line(P(166, 408), P(176, 440), stroke: ln)
  t(176, 456, "bât. 5", sz: 3.8pt)
  // 右下小十字与比例标记
  draw.line(P(160, 470), P(186, 468), P(190, 488), P(164, 490), close: true, fill: white, stroke: ln)
  t(176, 498, "carroyage", sz: 3.4pt)
  // 中下小矩形（hachure）
  hach(((120, 368), (150, 366), (152, 392), (122, 394)), n: 10)

  // ================= 右下：图名、比例与层位 =================
  t(290, 430, "DJAFFARABAD", sz: 6pt)
  t(290, 446, "échelle 50m", sz: 5pt)
  t(290, 460, "niveau 4", sz: 5pt)
  // 线段比例尺 0 100 200
  let sx0 = 248
  let sy = 474
  draw.line(P(sx0, sy), P(sx0 + 84, sy), stroke: (paint: ink, thickness: 1pt))
  for k in range(3) {
    draw.line(P(sx0 + k * 42, sy - 5), P(sx0 + k * 42, sy + 1), stroke: (paint: ink, thickness: 0.7pt))
  }
  draw.content(P(sx0 - 2, sy + 12), text(size: 4.4pt)[0], anchor: "center")
  draw.content(P(sx0 + 42, sy + 12), text(size: 4.4pt)[100], anchor: "center")
  draw.content(P(sx0 + 84, sy + 12), text(size: 4.4pt)[200], anchor: "center")

  // 右下指北/磁针小示意
  draw.line(P(300, 404), P(322, 386), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(322, 386), P(318, 398), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(322, 386), P(312, 392), stroke: (paint: ink, thickness: 0.6pt))
  draw.circle(P(300, 404), radius: 5 * u, fill: none, stroke: ln)
  t(316, 408, "N", sz: 4pt)

  // 零散小注记（原图遗迹编号）
  for (x, y, s) in ((68, 132, "1"), (130, 120, "2"), (206, 130, "3"), (296, 160, "4"),
      (60, 182, "5"), (238, 168, "6"), (250, 360, "7"), (54, 290, "8"),
      (132, 308, "9"), (190, 340, "10"), (298, 360, "11"), (236, 392, "12"),
      (262, 408, "13"), (130, 450, "14"), (66, 430, "15")) {
    t(x, y, s, sz: 3.6pt)
  }
})
