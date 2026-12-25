// =====================================================================
// 图 4.16 —— 单细胞离子微束照射装置示意
// 组成：离子源 → 加速器 → 能量选择磁铁 → 光阑 → 束流开关 →
// 束流扫描 → 聚焦单元 → 样品 → 探测器；控制单元与信号回路。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 314 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-mag = rgb(160, 70, 160)
#let c-dark = rgb(30, 45, 125)
#let c-beam = rgb(100, 120, 190)
#let c-lbeam = rgb(180, 195, 225)

// 文字标签（居中多行）
#let label(x, y, lines, size: 11pt) = {
  for (i, l) in lines.enumerate() {
    draw.content(P(x, y + i * 18), text(size: size, weight: "bold")[#l], anchor: "center")
  }
}
// 蓝色细箭头
#let barrow(x0, y0, x1, y1, col: rgb(70, 100, 180)) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 2pt + col)
  let ang = calc.atan2(y1 - y0, x1 - x0)
  for da in (150deg, -150deg) {
    let a = ang + da
    draw.line(P(x1, y1), P(x1 + 12 * calc.cos(a), y1 + 12 * calc.sin(a)), stroke: 2pt + col)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 314), fill: white, stroke: none)

  // ================= 离子源 =================
  draw.circle(P(165, 268), radius: 26 * u, fill: rgb(175, 80, 170), stroke: rgb(215, 190, 220) + 3pt)
  label(165, 298, ([离子源],), size: 11pt)
  // 离子束（向上锥形）
  draw.line(P(152, 240), P(178, 240), P(172, 175), P(158, 175), fill: c-beam, stroke: none, close: true)

  // ================= 加速器（竖直椭圆） =================
  draw.circle(P(165, 175), radius: (42 * u, 95 * u), fill: c-mag, stroke: none)
  draw.content(P(165, 175), rotate(-90deg, reflow: true, text(size: 12pt, weight: "bold")[加速器]), anchor: "center")
  // 加速器上方束流
  draw.line(P(155, 100), P(175, 100), P(172, 145), P(158, 145), fill: c-beam, stroke: none, close: true)

  // ================= 能量选择磁铁（弯曲扇形） =================
  // 用一条粗弧线近似弯曲磁铁
  let arcpts = ()
  for i in range(11) {
    let a = (40 + i * 14) * 1deg
    arcpts.push(P(165 + 80 * calc.cos(a), 105 - 80 * calc.sin(a)))
  }
  draw.line(..arcpts, stroke: 46pt + c-mag)
  // 束流引出
  draw.line(P(205, 78), P(350, 78), P(345, 88), P(205, 88), fill: c-beam, stroke: none, close: true)
  label(50, 70, ([能量选择], [磁铁]), size: 11pt)

  // ================= 光阑 =================
  draw.line(P(302, 70), P(302, 100), stroke: 2pt + black)
  draw.content(P(302, 118), text(size: 12pt, weight: "bold")[光阑], anchor: "center")

  // ================= 束流开关 =================
  draw.line(P(395, 70), P(432, 70), stroke: 2pt + black)
  draw.line(P(395, 88), P(432, 88), stroke: 2pt + black)
  draw.line(P(432, 70), P(432, 88), stroke: 2pt + black)
  label(405, 22, ([束流], [开关]), size: 12pt)

  // ================= 束流（向右逐渐变细并扫描） =================
  draw.line(P(432, 74), P(875, 72), P(875, 84), P(432, 86), fill: c-lbeam, stroke: none, close: true)
  // 束流边缘蓝色抖动线
  draw.line(P(432, 72), P(875, 70), stroke: 1pt + c-beam)
  draw.line(P(432, 87), P(875, 86), stroke: 1pt + c-beam)
  label(840, 22, ([束流], [扫描]), size: 11pt)
  // 扫描极板（垂直黑线 + 上下横线）
  draw.line(P(878, 58), P(878, 145), stroke: 2pt + black)
  draw.line(P(860, 58), P(895, 58), stroke: 2pt + black)
  draw.line(P(860, 145), P(895, 145), stroke: 2pt + black)

  // ================= 聚焦单元（洋红斜纹矩形） =================
  draw.rect(P(884, 50), P(905, 152), fill: c-mag, stroke: black + 1.5pt)
  for i in range(7) {
    draw.line(P(884, 62 + i * 13), P(905, 75 + i * 13), stroke: 1pt + black)
  }
  label(935, 24, ([聚焦], [单元]), size: 11pt)
  draw.line(P(895, 36), P(895, 48), stroke: 1.5pt + black)

  // ================= 样品与探测器 =================
  draw.rect(P(915, 90), P(935, 124), fill: rgb(170, 220, 235), stroke: black + 1.5pt)
  label(960, 70, ([样品],), size: 11pt)
  draw.line(P(950, 82), P(925, 88), stroke: 1.5pt + black)
  draw.rect(P(950, 98), P(1005, 124), fill: c-dark, stroke: none)
  label(1000, 145, ([探测器],), size: 11pt)
  draw.line(P(965, 127), P(975, 140), stroke: 1.5pt + black)

  // ================= 控制单元 =================
  draw.rect(P(872, 195), P(915, 220), fill: c-dark, stroke: none)
  label(893, 240, ([控制], [单元]), size: 12pt)
  // 连接线：探测器 → 右 → 下 → 控制单元
  draw.line(P(1005, 122), P(1105, 120), P(1105, 235), P(915, 235), stroke: 1.5pt + black)
  // 控制单元 → 扫描极板上行箭头
  draw.line(P(878, 195), P(878, 150), stroke: 1.5pt + rgb(70, 100, 180))
  draw.line(P(878, 150), P(873, 162), stroke: 1.5pt + rgb(70, 100, 180))
  draw.line(P(878, 150), P(883, 162), stroke: 1.5pt + rgb(70, 100, 180))
  // 控制单元 → 光阑（左行再上行）
  draw.line(P(872, 220), P(410, 220), P(410, 130), P(322, 130), stroke: 1.5pt + black)
  draw.line(P(322, 130), P(322, 104), stroke: 1.5pt + black)
  // 左行箭头
  barrow(720, 220, 660, 220)
  // 右侧“signal”与向上箭头
  draw.content(P(1128, 165), rotate(-90deg, reflow: true, text(size: 12pt, fill: rgb(70, 100, 180), weight: "bold")[信号]), anchor: "center")
  barrow(1118, 205, 1118, 160)
})
