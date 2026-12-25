// =====================================================================
// 图 10.3 —— SEIPS 3.0 模型：患者旅程与患者安全的社会技术系统方法
// 原图：fig10.3.png（1245×467 px）
// 浅灰外部环境背景；大圆环（蓝=社会-组织情境，橙=工作系统，
// 内含 Tasks / Tools and Technologies / Organizational Conditions /
// Physical Environment 与黑色 Care Team 中心）；沿时间轴的患者旅程；
// 右侧患者安全与其他结局框；底部适应、学习与改进回路。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1245
#let PH = 467
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.2pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-bg = rgb("#ebebec")
#let c-blue = rgb("#7ba6d7")
#let c-orange = rgb("#fbb05f")
#let c-ink = rgb("#111111")

// 简化人物图标（cx 为底部中心，h 为总高，s 为类型）
#let person(cx, by, h, arms-up: false) = {
  let hr = h * 0.16
  draw.circle(P(cx, by - h + hr), radius: hr * u, fill: c-ink, stroke: none)
  // 躯干
  draw.line(
    P(cx - h * 0.17, by - h * 0.78), P(cx + h * 0.17, by - h * 0.78),
    P(cx + h * 0.13, by - h * 0.34), P(cx + h * 0.10, by), P(cx - h * 0.10, by),
    P(cx - h * 0.13, by - h * 0.34), close: true, fill: c-ink, stroke: none,
  )
  if arms-up {
    draw.line(P(cx - h * 0.14, by - h * 0.72), P(cx - h * 0.34, by - h * 0.95),
      stroke: (paint: c-ink, thickness: 2.4pt))
    draw.line(P(cx + h * 0.14, by - h * 0.72), P(cx + h * 0.34, by - h * 0.95),
      stroke: (paint: c-ink, thickness: 2.4pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 外部环境浅灰背景 + 向右大箭头 ----------
  draw.rect(P(0, 6), P(940, 420), fill: c-bg, stroke: none)
  draw.line(P(938, 118), P(1004, 215), P(938, 312), fill: c-bg, stroke: none, close: true)
  draw.rect(P(699, 26), P(916, 62), fill: white, stroke: none)
  draw.content(P(806, 44), text(size: 8.8pt, weight: "bold")[External Environment], anchor: "center")

  // ---------- 大圆：蓝环 + 橙环 + 黑色核心 ----------
  let cx = 382
  let cy = 207
  draw.circle(P(cx, cy), radius: 175 * u, fill: c-blue, stroke: none)
  draw.circle(P(cx, cy), radius: 138 * u, fill: c-orange, stroke: none)
  // 橙色工作系统的拼图缝（蓝色细线 + 半圆凸榫）
  let seam(ang, r1, r2) = {
    let a = ang * 1deg
    let x1 = cx + r1 * calc.cos(a)
    let y1 = cy - r1 * calc.sin(a)
    let x2 = cx + r2 * calc.cos(a)
    let y2 = cy - r2 * calc.sin(a)
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: c-blue, thickness: 1.6pt))
  }
  seam(55, 52, 138)
  seam(125, 52, 138)
  seam(180, 52, 138)
  seam(0, 52, 138)
  seam(235, 52, 138)
  seam(305, 52, 138)
  // 拼图凸榫（沿缝的半圆）
  draw.circle(P(300, 100), radius: 11 * u, fill: c-orange, stroke: (paint: c-blue, thickness: 1.6pt))
  draw.circle(P(465, 100), radius: 11 * u, fill: c-orange, stroke: (paint: c-blue, thickness: 1.6pt))
  draw.circle(P(265, 290), radius: 11 * u, fill: c-orange, stroke: (paint: c-blue, thickness: 1.6pt))
  draw.circle(P(470, 300), radius: 11 * u, fill: c-orange, stroke: (paint: c-blue, thickness: 1.6pt))
  // 蓝环上的两个拼图缺口（浅灰凹槽）
  draw.circle(P(300, 44), radius: 12 * u, fill: c-bg, stroke: (paint: c-orange, thickness: 1.4pt))
  draw.circle(P(300, 370), radius: 12 * u, fill: c-bg, stroke: (paint: c-orange, thickness: 1.4pt))
  // 黑色核心圆
  draw.circle(P(cx, cy), radius: 52 * u, fill: black, stroke: none)
  // 核心内人物：女性照护者、儿童、临床医生（白色简化剪影）
  draw.circle(P(352, 185), radius: 7 * u, fill: white, stroke: none)
  draw.line(P(341, 196), P(363, 196), P(360, 224), P(344, 224), close: true, fill: white, stroke: none)
  draw.circle(P(382, 198), radius: 5 * u, fill: white, stroke: none)
  draw.line(P(375, 206), P(389, 206), P(387, 228), P(377, 228), close: true, fill: white, stroke: none)
  draw.circle(P(412, 185), radius: 7 * u, fill: white, stroke: none)
  draw.line(P(401, 196), P(423, 196), P(420, 224), P(404, 224), close: true, fill: white, stroke: none)
  // 听诊器示意
  draw.line(P(413, 197), P(413, 212), stroke: (paint: white, thickness: 1.2pt))
  draw.content(P(382, 234), text(fill: white, size: 6.4pt)[Care Team], anchor: "center")

  // ---------- 橙区文字标签 ----------
  draw.content(P(270, 122), text(size: 8.8pt, weight: "bold")[Tasks], anchor: "center")
  draw.content(P(466, 96), text(size: 8.8pt, weight: "bold", align(center)[Tools and\nTechnologies]), anchor: "center")
  draw.content(P(289, 264), text(size: 8.8pt, weight: "bold", align(center)[Organizational\nConditions]), anchor: "center")
  draw.content(P(474, 268), text(size: 8.8pt, weight: "bold", align(center)[Physical\nEnvironment]), anchor: "center")

  // ---------- 患者旅程时间轴 ----------
  // 左侧患者图标与标签
  person(60, 198, 58, arms-up: true)
  draw.content(P(48, 220), text(size: 8.4pt)[Patient], anchor: "center")
  draw.line(P(22, 207), P(105, 207), stroke: (paint: black, thickness: 3.2pt))
  // 小圆（蓝外环 + 橙内环 + 黑点）
  let dot(cx2, r1, r2) = {
    draw.circle(P(cx2, 207), radius: r1 * u, fill: c-blue, stroke: none)
    draw.circle(P(cx2, 207), radius: r2 * u, fill: c-orange, stroke: none)
    draw.circle(P(cx2, 207), radius: 5 * u, fill: black, stroke: none)
  }
  dot(130, 23, 13.5)
  dot(232, 23, 13.5)
  // 大圆左侧连线
  draw.line(P(153, 207), P(210, 207), stroke: (paint: black, thickness: 3.2pt))
  draw.line(P(255, 207), P(300, 207), stroke: (paint: black, thickness: 2.6pt))
  // 大圆右侧连线与小圆
  draw.line(P(557, 207), P(610, 207), stroke: (paint: black, thickness: 3.2pt))
  dot(632, 23, 13.5)
  draw.line(P(655, 207), P(700, 207), stroke: (paint: black, thickness: 3.2pt))
  dot(722, 23, 13.5)
  // 虚线时间箭头
  draw.line(P(746, 207), P(892, 207), stroke: (paint: black, thickness: 3.2pt, dash: (3pt, 3pt)))
  draw.line(P(908, 207), P(890, 197), P(890, 217), fill: black, stroke: none, close: true)
  draw.content(P(862, 224), text(size: 8.4pt)[time], anchor: "center")

  // ---------- 图例 ----------
  draw.rect(P(625, 280), P(646, 299), fill: c-blue, stroke: none)
  draw.content(P(654, 290), text(size: 8.4pt)[Socio-organizational Context], anchor: "west")
  draw.rect(P(625, 311), P(646, 330), fill: c-orange, stroke: none)
  draw.content(P(654, 321), text(size: 8.4pt)[Work System], anchor: "west")

  // ---------- 右侧结局框 ----------
  draw.rect(P(1022, 46), P(1214, 330), fill: white, stroke: (paint: rgb("#8c8c8c"), thickness: 1.5pt))
  draw.content(P(1118, 64), text(size: 9.2pt, weight: "bold")[Patient Safety], anchor: "center")
  draw.line(P(1022, 82), P(1214, 82), stroke: (paint: rgb("#8c8c8c"), thickness: 1.2pt))
  draw.content(P(1034, 100), text(size: 8.2pt)[#strong[Other outcomes for:]], anchor: "west")

  // 四类对象图标与文字
  person(1055, 146, 30, arms-up: true)
  draw.content(P(1088, 142), text(size: 7.8pt)[Patients], anchor: "west")
  person(1055, 190, 30)
  draw.content(P(1088, 182), text(size: 7.8pt)[Caregivers], anchor: "west")
  // 临床医生（带白大褂与听诊器）
  draw.circle(P(1056, 202), radius: 6.5 * u, fill: c-ink, stroke: none)
  draw.line(P(1044, 212), P(1068, 212), P(1066, 240), P(1046, 240), close: true, fill: c-ink, stroke: none)
  draw.line(P(1056, 214), P(1056, 230), stroke: (paint: white, thickness: 1.2pt))
  draw.content(P(1088, 224), text(size: 7.8pt)[Clinicians], anchor: "west")
  // 医疗机构（房屋图标）
  draw.line(P(1040, 268), P(1056, 256), P(1072, 268), close: true, fill: c-ink, stroke: none)
  draw.rect(P(1044, 268), P(1068, 290), fill: c-ink, stroke: none)
  draw.rect(P(1048, 274), P(1053, 280), fill: white, stroke: none)
  draw.rect(P(1059, 274), P(1064, 280), fill: white, stroke: none)
  draw.rect(P(1052, 283), P(1060, 290), fill: white, stroke: none)
  draw.content(P(1088, 268), text(size: 7.8pt)[Health Care], anchor: "west")
  draw.content(P(1088, 286), text(size: 7.8pt)[Organizations], anchor: "west")

  // ---------- 底部适应、学习与改进回路 ----------
  draw.line(P(1118, 330), P(1118, 404), P(382, 404), P(382, 396),
    stroke: (paint: black, thickness: 3pt))
  draw.line(P(382, 384), P(372, 408), P(392, 408), fill: black, stroke: none, close: true)
  draw.content(P(720, 393), text(size: 9pt, weight: "bold")[Adaptation, Learning, Improvement], anchor: "center")
})
