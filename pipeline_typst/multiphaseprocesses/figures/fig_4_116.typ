// =====================================================================
// 图 4.116 —— 催化反应循环性能（a）、Sauter 平均粒径稳定性（b）与反应液外观（c）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_116.png（1063×418 px）
//
//   (a) 柱状图：run 1 / run 2 的转化率（左轴，深灰，0–20 wt%）与
//       醛选择性（右轴，浅灰，20–100 %）；
//   (b) 误差棒散点图：四个取样时刻的 Sauter 平均粒径（µm），虚线为平均值参考；
//   (c) 照片：样品瓶（白色瓶盖、玻璃瓶身、琥珀色反应液与底部磁子）矢量重绘。
// 坐标与数据点均按原图像素直接量取。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 18 / 1063
#set page(width: 18cm, height: 418 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let lw(px) = px * u * 28.346 * 1pt
#let ink = rgb("#1A1A1A")

#let tag(x, y, letter, fill: none) = {
  draw.circle(P(x, y), radius: 15 * u, fill: fill, stroke: stroke(paint: ink, thickness: lw(1.6)))
  draw.content(P(x, y), text(size: 14pt, style: "italic", weight: "bold", letter), anchor: "center")
}
#let rot-y(x, y, body, h: 180pt) = draw.content(P(x, y), box(width: 18pt, height: h,
  align(center + horizon, rotate(-90deg, origin: center, box(width: 220pt, body)))), anchor: "center")

#canvas({
  draw.rect(P(0, 0), P(1063, 418), fill: white, stroke: none)

  // ================= (a) 柱状图 =================
  tag(32, 26, "a")
  // 坐标框（左 95、右 408、上 65、下 310）
  draw.rect(P(95, 65), P(408, 310), fill: none, stroke: stroke(paint: ink, thickness: lw(1.8)))
  // 左轴刻度 0–20（步长 5），右轴 20–100（步长 20）
  for k in range(0, 5) {
    let yy = 310 - k * 61.25
    draw.line(P(95, yy), P(102, yy), stroke: stroke(paint: ink, thickness: lw(1.3)))
    draw.line(P(401, yy), P(408, yy), stroke: stroke(paint: ink, thickness: lw(1.3)))
    draw.content(P(88, yy), text(size: 11pt)[#(k * 5)], anchor: "east")
    draw.content(P(416, yy), text(size: 11pt)[#(20 + k * 20)], anchor: "west")
  }
  // 柱：run 1、run 2（每组同一中心：深灰=转化率在底层，浅灰=醛选择性叠在前层）
  let yconv(v) = 310 - v / 20 * 245
  let ysel(v) = 310 - (v - 20) / 80 * 245
  // run 1：转化率 10 wt%，选择性 69 %
  draw.rect(P(150, yconv(10)), P(195, 310), fill: rgb("#6E6E6E"), stroke: stroke(paint: ink, thickness: lw(1.4)))
  draw.rect(P(158, ysel(69)), P(187, 310), fill: rgb("#BBBBBB"), stroke: stroke(paint: ink, thickness: lw(1.4)))
  // run 2：转化率 15 wt%，选择性 57 %
  draw.rect(P(307, yconv(15)), P(353, 310), fill: rgb("#6E6E6E"), stroke: stroke(paint: ink, thickness: lw(1.4)))
  draw.rect(P(316, ysel(57)), P(345, 310), fill: rgb("#BBBBBB"), stroke: stroke(paint: ink, thickness: lw(1.4)))
  // 横轴标签
  draw.content(P(172, 334), text(size: 11pt, weight: "bold")[run 1], anchor: "center")
  draw.content(P(330, 334), text(size: 11pt, weight: "bold")[run 2], anchor: "center")
  // 轴标题
  rot-y(40, 188, text(size: 11pt)[Conversion [wt%]])
  rot-y(464, 188, text(size: 10pt)[Selectivity for aldehydes [%]])
  // 图例框
  draw.rect(P(101, 72), P(322, 111), radius: 5 * u, fill: white, stroke: stroke(paint: ink, thickness: lw(1.8)))
  draw.rect(P(108, 79), P(127, 91), fill: rgb("#6E6E6E"), stroke: stroke(paint: ink, thickness: lw(1.2)))
  draw.content(P(132, 85), text(size: 9pt)[conversion], anchor: "west")
  draw.rect(P(108, 94), P(127, 106), fill: rgb("#BBBBBB"), stroke: stroke(paint: ink, thickness: lw(1.2)))
  draw.content(P(132, 100), text(size: 8.5pt)[selectivity for aldehydes], anchor: "west")

  // ================= (b) 粒径散点 =================
  tag(516, 26, "b")
  draw.rect(P(567, 65), P(881, 318), fill: none, stroke: stroke(paint: ink, thickness: lw(1.8)))
  // 纵轴 4–20（步长 2）
  let yb(v) = 318 - (v - 4) / 16 * 253
  for k in range(0, 9) {
    let v = 4 + k * 2
    let yy = yb(v)
    draw.line(P(567, yy), P(574, yy), stroke: stroke(paint: ink, thickness: lw(1.3)))
    draw.line(P(874, yy), P(881, yy), stroke: stroke(paint: ink, thickness: lw(1.3)))
    draw.content(P(560, yy), text(size: 11pt)[#v], anchor: "east")
  }
  // 虚线参考线（y≈13.1）
  draw.line(P(580, 176), P(876, 176), stroke: stroke(paint: ink, thickness: lw(1.6), dash: (lw(9), lw(6))))
  // 四个数据点：小方块 + 误差棒（±16 px）
  for (x, y) in ((601, 174), (685, 172), (763, 164), (848, 188)) {
    draw.line(P(x, y - 16), P(x, y + 16), stroke: stroke(paint: ink, thickness: lw(1.5)))
    draw.line(P(x - 6, y - 16), P(x + 6, y - 16), stroke: stroke(paint: ink, thickness: lw(1.5)))
    draw.line(P(x - 6, y + 16), P(x + 6, y + 16), stroke: stroke(paint: ink, thickness: lw(1.5)))
    draw.rect(P(x - 4, y - 4), P(x + 4, y + 4), fill: ink, stroke: none)
  }
  rot-y(516, 190, text(size: 10.5pt)[Sauter mean diameter [µm]])
  // 横轴四组文字标签（多行）
  let xlabs = (
    (601, ("before", "run 1")),
    (685, ("after", "run 1 /", "before", "filtration")),
    (763, ("after", "filtration")),
    (848, ("after", "run 2")),
  )
  for (x, lines) in xlabs {
    for (i, line) in lines.enumerate() {
      draw.content(P(x, 335 + i * 16), text(size: 9.5pt, weight: "bold", line), anchor: "center")
    }
  }

  // ================= (c) 样品瓶照片（矢量重绘，原图位置 x≈962–1050, y≈12–326） =================
  // 照片背景：下部深灰
  draw.rect(P(962, 46), P(1050, 326), fill: rgb("#3C3E3E"), stroke: none)
  // 瓶盖（白色，伸出照片灰底上方）
  draw.rect(P(966, 14), P(1048, 54), radius: 3 * u, fill: rgb("#F4F4F4"), stroke: stroke(paint: rgb("#A8A8A8"), thickness: lw(1.2)))
  draw.rect(P(968, 46), P(1046, 56), fill: rgb("#D8D8D8"), stroke: none)
  // 玻璃瓶身
  draw.rect(P(971, 54), P(1043, 322), radius: 4 * u, fill: rgb("#8E9396"), stroke: none)
  draw.rect(P(977, 60), P(1037, 318), fill: rgb("#7E8589"), stroke: none)
  // 液面与琥珀色反应液
  draw.rect(P(977, 244), P(1037, 318), fill: rgb("#C89A46"), stroke: none)
  draw.rect(P(977, 244), P(1037, 256), fill: rgb("#E0C27A"), stroke: none)
  draw.rect(P(977, 300), P(1037, 318), fill: rgb("#A97B2E"), stroke: none)
  // 高光与阴影
  draw.rect(P(986, 66), P(996, 316), fill: rgb("#B5B5B5"), stroke: none)
  draw.rect(P(1022, 70), P(1030, 316), fill: rgb("#9E9E9E"), stroke: none)
  // 底部磁子/沉淀
  draw.circle(P(1007, 314), radius: (15 * u, 5 * u), fill: rgb("#F5F0DC"), stroke: none)
  // 面板标记 c
  tag(924, 28, "c")
})
