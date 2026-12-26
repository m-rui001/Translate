// =====================================================================
// 图 4.29 —— 软件模型与硬件模型联合仿真的信号流框图
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-29.png（1000×485 px）
// 左（模型/软件）：F_road → 四分之一车辆模型（带阻尼器），两个 QZC 控制器
//   与带预览的控制器，输出性能指标 z̈b、F_w 与位移 z；
// 右（模型/硬件）：G_p、c_b、G_sen,z、G_sen,F，经求和点与 G_act 作动器形成闭环，
//   反馈 z_measured、F_measured 返回左侧软件。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 1000
#set page(width: 14cm + 0.50 * 1cm, height: 485 * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-dash = (paint: c-ink, thickness: 0.9pt, dash: (7pt, 5pt))

// 实心箭头头部
#let head(x, y, dir) = {
  if dir == "r" {
    draw.line(P(x, y), P(x - 10, y - 5), P(x - 10, y + 5), close: true, fill: c-ink, stroke: none)
  } else if dir == "l" {
    draw.line(P(x, y), P(x + 10, y - 5), P(x + 10, y + 5), close: true, fill: c-ink, stroke: none)
  } else if dir == "u" {
    draw.line(P(x, y), P(x - 5, y + 10), P(x + 5, y + 10), close: true, fill: c-ink, stroke: none)
  } else {
    draw.line(P(x, y), P(x - 5, y - 10), P(x + 5, y - 10), close: true, fill: c-ink, stroke: none)
  }
}

// 水平线段 + 右端箭头
#let arr-r(x0, x1, y) = {
  draw.line(P(x0, y), P(x1 - 9, y), stroke: 1.0pt + c-ink)
  head(x1, y, "r")
}

// 折线路径（最后一段带箭头）
#let path-r(pts) = {
  let p = pts.map(q => P(q.at(0), q.at(1)))
  draw.line(..p, stroke: 1.0pt + c-ink)
  let last = pts.at(pts.len() - 1)
  head(last.at(0), last.at(1), "r")
}

#let box(x0, y0, x1, y1, lab, fs: 10pt, style: "normal") = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.0pt + c-ink)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: fs, style: style)[#lab], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(1000, 485), fill: white, stroke: none)

  // 分隔虚线
  draw.line(P(680, 4), P(680, 430), stroke: c-dash)
  draw.content(P(8, 456), text(size: 11pt)[模型/软件], anchor: "west")
  draw.content(P(690, 456), text(size: 11pt)[模型/硬件], anchor: "west")

  // ===================== 左：软件模型 =====================
  // 路面输入
  draw.line(P(18, 229), P(45, 229), stroke: 1.0pt + c-ink)
  head(54, 229, "r")
  draw.content(P(22, 212), text(size: 10.5pt, style: "italic")[$n$], anchor: "center")
  box(54, 196, 121, 261, $F_"road"$, fs: 10pt)

  // 车辆模型
  box(246, 196, 389, 386, "", fs: 10pt)
  draw.content(P(317, 248), text(size: 8.5pt)[四分之一车辆], anchor: "center")
  draw.content(P(317, 282), text(size: 9.5pt)[模型], anchor: "center")
  draw.content(P(317, 314), text(size: 9.5pt)[带], anchor: "center")
  draw.content(P(317, 346), text(size: 9.5pt)[阻尼器], anchor: "center")

  // F_road → 模型 的三个输出及引向控制器的竖线
  draw.line(P(121, 196), P(121, 238), stroke: 1.0pt + c-ink)
  // z̈r
  draw.line(P(121, 196), P(246, 196), stroke: 1.0pt + c-ink)
  head(246, 196, "r")
  draw.content(P(136, 186), text(size: 8pt)[$dot(dot(z))_r$], anchor: "west")
  // żr
  draw.line(P(121, 216), P(246, 216), stroke: 1.0pt + c-ink)
  head(246, 216, "r")
  draw.content(P(136, 206), text(size: 8pt)[$dot(z)_r$], anchor: "west")
  // zr
  draw.line(P(121, 236), P(246, 236), stroke: 1.0pt + c-ink)
  head(246, 236, "r")
  draw.content(P(136, 226), text(size: 8pt)[$z_r$], anchor: "west")

  // 控制器的前三个输入（来自路面输入）
  path-r(((121, 236), (161, 236), (161, 39), (521, 39))) // z_r
  path-r(((121, 216), (191, 216), (191, 64), (521, 64))) // ż_r
  path-r(((121, 196), (221, 196), (221, 89), (521, 89))) // z̈_r
  // 后三个输入（来自模型状态）
  path-r(((389, 282), (415, 282), (415, 113), (521, 113))) // z̈_b
  path-r(((389, 312), (437, 312), (437, 136), (521, 136))) // ż
  path-r(((389, 236), (460, 236), (460, 157), (521, 157))) // z
  // 控制器输入标签
  for (lab, yy) in (($z_r$, 39), ($dot(z)_r$, 64), ($dot(dot(z))_r$, 89), ($dot(dot(z))_b$, 113), ($dot(z)$, 136), ($z$, 157)) {
    draw.content(P(508, yy), text(size: 7.5pt)[#lab], anchor: "east")
  }

  // 控制器（带预览）
  draw.rect(P(521, 25), P(646, 204), radius: 8 * u, fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(583, 86), text(size: 10.5pt)[控制器], anchor: "center")
  draw.content(P(583, 116), text(size: 10pt)[带], anchor: "center")
  draw.content(P(583, 146), text(size: 10pt)[预览], anchor: "center")

  // ZQC 控制器
  box(114, 286, 179, 321, text(style: "italic", size: 10pt)[ZQC])
  box(114, 332, 179, 368, text(style: "italic", size: 10pt)[ZQC])
  // 输出箭头与标签
  arr-r(179, 246, 304)
  draw.content(P(210, 290), text(size: 9pt)[$F^*$], anchor: "center")
  draw.line(P(179, 350), P(200, 350), P(200, 340), P(246, 340), stroke: 1.0pt + c-ink)
  head(246, 340, "r")
  draw.line(P(200, 350), P(200, 362), P(246, 362), stroke: 1.0pt + c-ink)
  head(246, 362, "r")
  draw.content(P(215, 326), text(size: 9pt)[$dot(z)^*$], anchor: "center")
  draw.content(P(215, 376), text(size: 9pt)[$dot(dot(z))^*$], anchor: "center")

  // 性能指标
  arr-r(389, 452, 305)
  arr-r(389, 452, 345)
  draw.content(P(398, 295), text(size: 9.5pt)[$dot(dot(z))_b$], anchor: "west")
  draw.content(P(398, 335), text(size: 9.5pt)[$F_w$], anchor: "west")
  draw.line(P(460, 292), P(466, 300), P(466, 338), P(472, 345), P(466, 352), P(466, 356), P(460, 360), stroke: 1.0pt + c-ink)
  draw.content(P(482, 312), text(size: 10pt)[性能], anchor: "west")
  draw.content(P(482, 340), text(size: 10pt)[指标], anchor: "west")

  // 模型位移 z 输出（跨到硬件）
  draw.line(P(389, 236), P(700, 236), P(700, 250), P(722, 250), stroke: 1.0pt + c-ink)
  head(722, 250, "r")
  draw.content(P(666, 226), text(size: 10pt, style: "italic")[$z$], anchor: "center")

  // ===================== 控制器输出与 G_act =====================
  draw.line(P(646, 116), P(700, 116), stroke: 1.0pt + c-ink)
  draw.content(P(668, 100), text(size: 10pt)[$u_"act"$], anchor: "center")
  // 虚线框出的 G_act 环节
  draw.line(P(700, 116), P(712, 116), stroke: 1.0pt + c-ink)
  draw.content(P(748, 88), text(size: 10pt)[$Delta F_"act"$], anchor: "center")
  draw.content(P(748, 142), text(size: 10.5pt)[$G_"act"$], anchor: "center")
  draw.line(P(786, 116), P(942, 116), stroke: 1.0pt + c-ink)
  draw.line(P(942, 116), P(942, 241), stroke: 1.0pt + c-ink)
  head(942, 249, "d")

  // ===================== 右：硬件模型 =====================
  box(722, 227, 777, 272, $G_p$, fs: 11pt)
  // G_p → c_b
  draw.line(P(777, 250), P(831, 250), stroke: 1.0pt + c-ink)
  head(840, 250, "r")
  // G_p 输出分支向下到 G_sen,z
  draw.line(P(795, 250), P(795, 332), stroke: 1.0pt + c-ink)
  head(795, 340, "d")
  // c_b 三角形
  draw.line(..((840, 225), (840, 275), (885, 250)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(860, 250), text(size: 11pt)[$c_b$], anchor: "center")
  draw.line(P(885, 250), P(934, 250), stroke: 1.0pt + c-ink)
  head(941, 250, "r")
  // 求和点
  draw.circle(P(942, 249), radius: 7 * u, fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(925, 228), text(size: 12pt)[$+$], anchor: "center")
  draw.content(P(962, 228), text(size: 12pt)[$+$], anchor: "center")
  // 求和点向下到 G_sen,F
  draw.line(P(942, 256), P(942, 332), stroke: 1.0pt + c-ink)
  head(942, 340, "d")
  box(767, 340, 822, 387, $G_("sen,z")$, fs: 10pt)
  box(915, 340, 965, 387, $G_("sen,F")$, fs: 10pt)
  // z_measured：G_sen,z 底部 → 左下方 → ZQC1
  draw.line(P(795, 387), P(795, 413), P(57, 413), P(57, 304), P(114, 304), stroke: 1.0pt + c-ink)
  draw.content(P(698, 398), text(size: 10pt)[$z_"measured"$], anchor: "west")
  // F_measured：G_sen,F 底部 → 左下方 → ZQC2
  draw.line(P(940, 387), P(940, 438), P(79, 438), P(79, 350), P(114, 350), stroke: 1.0pt + c-ink)
  draw.content(P(812, 424), text(size: 10pt)[$F_"measured"$], anchor: "west")
})
