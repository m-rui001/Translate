// =====================================================================
// 图 3.9 —— DNA 错配修复（MMR）通路的分步机制
// 原图：pipeline_typst/radiobiology/figures/fig_3.9.png（1246×1207 px）
// 自上而下：错配识别（MLH1/PMS2、MSH2/MSH6、RFC/PCNA）→
// 切口形成（Nicking ATP → ADP+Pi）→ EXO1 切除（RPA 覆盖）→
// 再合成（Pol δ、RFC/PCNA）→ 连接（Ligase）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1246
#set page(width: W * 1cm, height: 1207 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-grey = rgb(165, 165, 165)
#let c-purp = rgb(95, 50, 125)
#let c-red = rgb(215, 55, 55)

// 绘制一条 DNA 梯（x0..x1，中心线 cy，半高 hh）；gap 为缺失区间 (a,b) 或 none
#let dna-row(cy, x0: 160, x1: 1060, hh: 26, gap: none, top-seg: none) = {
  // 上下骨架
  draw.line(P(x0, cy - hh), P(x1, cy - hh), stroke: 2.2pt + c-grey)
  draw.line(P(x0, cy + hh), P(x1, cy + hh), stroke: 2.2pt + c-grey)
  // 碱基对横档
  let x = x0 + 8
  while x < x1 {
    let skip = if gap != none and x > gap.at(0) and x < gap.at(1) { true } else { false }
    if not skip {
      draw.line(P(x, cy - hh), P(x, cy + hh), stroke: 1.6pt + c-grey)
    }
    x += 13
  }
  // 5' 标注
  draw.content(P(x0 - 28, cy - hh), text(size: 12pt)[5'], anchor: "center")
  draw.content(P(x1 + 28, cy + hh), text(size: 12pt)[5'], anchor: "center")
}
// 不规则蛋白团块（几个圆叠加）+ 标签
#let protein(cx, cy, r, col, txt, size: 11pt) = {
  draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: none)
  draw.circle(P(cx - r * 0.55, cy - r * 0.25), radius: r * 0.62 * u, fill: col, stroke: none)
  draw.circle(P(cx + r * 0.5, cy + r * 0.2), radius: r * 0.58 * u, fill: col, stroke: none)
  draw.content(P(cx, cy), text(size: size, weight: "bold")[#txt], anchor: "center")
}
// 向下流程箭头
#let down(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: 1.8pt + black)
  draw.line(P(x, y1), P(x - 7, y1 - 12), stroke: 1.8pt + black)
  draw.line(P(x, y1), P(x + 7, y1 - 12), stroke: 1.8pt + black)
}
// 左侧步骤标题
#let step_label(x, y, txt) = {
  draw.content(P(x, y), text(size: 13pt, fill: c-purp, weight: "bold")[#txt], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(1246, 1207), fill: white, stroke: none)

  // ================= 第 1 行：错配识别 =================
  dna-row(88)
  draw.circle(P(865, 66), radius: (40 * u, 14 * u), fill: none, stroke: 2pt + c-red)
  step_label(165, 155, [错配识别])
  down(745, 130, 195)

  // ================= 第 2 行：识别蛋白复合物 =================
  // DNA 下链在蛋白处缺失（缺口）
  dna-row(290, gap: (730, 1015))
  protein(520, 235, 40, rgb(155, 205, 235), [MLH1])
  protein(505, 300, 42, rgb(95, 135, 190), [PMS2])
  // MSH6（浅橙弧）+ MSH2（紫弧）
  draw.circle(P(548, 168), radius: 34 * u, fill: rgb(245, 215, 150), stroke: none)
  draw.content(P(548, 168), text(size: 11pt, weight: "bold")[MSH6], anchor: "center")
  draw.circle(P(555, 268), radius: 48 * u, fill: rgb(175, 145, 195), stroke: none)
  draw.content(P(555, 285), text(size: 11pt, weight: "bold")[MSH2], anchor: "center")
  protein(870, 268, 30, rgb(225, 120, 120), [RFC], size: 10pt)
  protein(905, 315, 36, rgb(190, 160, 205), [PCNA], size: 10pt)
  down(745, 340, 400)

  // ================= 第 3 行：切口形成 =================
  // 左侧标注 Nicking ATP → ADP+Pi
  draw.content(P(30, 385), text(size: 12pt, fill: c-purp, weight: "bold")[切口形成 ATP], anchor: "mid-west")
  draw.line(P(165, 385), P(225, 385), stroke: 1.6pt + black)
  draw.line(P(225, 385), P(213, 379), stroke: 1.6pt + black)
  draw.line(P(225, 385), P(213, 391), stroke: 1.6pt + black)
  draw.content(P(280, 385), text(size: 12pt, fill: c-purp, weight: "bold")[ADP+Pi], anchor: "center")

  dna-row(500, gap: (730, 1015))
  // 上链切口（左侧上链断开一小段）
  draw.rect(P(560, 462), P(600, 480), fill: white, stroke: none)
  protein(520, 445, 40, rgb(155, 205, 235), [MLH1])
  protein(505, 510, 42, rgb(95, 135, 190), [PMS2])
  draw.circle(P(548, 380), radius: 34 * u, fill: rgb(245, 215, 150), stroke: none)
  draw.content(P(548, 380), text(size: 11pt, weight: "bold")[MSH6], anchor: "center")
  draw.circle(P(555, 478), radius: 48 * u, fill: rgb(175, 145, 195), stroke: none)
  draw.content(P(555, 495), text(size: 11pt, weight: "bold")[MSH2], anchor: "center")
  protein(870, 478, 30, rgb(225, 120, 120), [RFC], size: 10pt)
  protein(905, 525, 36, rgb(190, 160, 205), [PCNA], size: 10pt)
  step_label(165, 610, [切除 EXO1])
  down(745, 550, 615)

  // ================= 第 4 行：EXO1 切除，RPA 覆盖单链 =================
  dna-row(700, gap: (405, 1015))
  // 单链上链（RPA 结合）
  draw.line(P(405, 674), P(1015, 674), stroke: 2.2pt + c-grey)
  // RPA（绿色小团，沿单链排布）
  for i in range(6) {
    let rx = 640 + i * 56
    draw.circle(P(rx, 690), radius: 30 * u, fill: rgb(195, 210, 175), stroke: none)
    draw.circle(P(rx - 10, 685), radius: 20 * u, fill: rgb(195, 210, 175), stroke: none)
  }
  draw.content(P(700, 690), text(size: 11pt, weight: "bold")[RPA], anchor: "center")
  down(745, 760, 825)

  // ================= 第 5 行：再合成 =================
  step_label(165, 755, [再合成])
  dna-row(910, gap: (405, 1015))
  // 新合成链起始段（浅灰）
  draw.line(P(405, 884), P(610, 884), stroke: 2.2pt + c-grey)
  // 蓝色虚箭头（合成方向）
  draw.line(P(495, 862), P(590, 862), stroke: (paint: rgb(50, 90, 170), thickness: 1.8pt, dash: "dashed"))
  draw.line(P(590, 862), P(578, 856), stroke: 1.8pt + rgb(50, 90, 170))
  draw.line(P(590, 862), P(578, 868), stroke: 1.8pt + rgb(50, 90, 170))
  protein(650, 900, 38, rgb(140, 195, 230), [Pol δ], size: 11pt)
  protein(765, 885, 32, rgb(225, 120, 120), [RFC], size: 10pt)
  protein(810, 938, 40, rgb(190, 160, 205), [PCNA], size: 10pt)
  // RPA（右侧未切除区）
  for i in range(4) {
    let rx = 900 + i * 50
    draw.circle(P(rx, 700 + 210), radius: 30 * u, fill: rgb(195, 210, 175), stroke: none)
    draw.circle(P(rx - 10, 905), radius: 20 * u, fill: rgb(195, 210, 175), stroke: none)
  }
  draw.content(P(970, 910), text(size: 11pt, weight: "bold")[RPA], anchor: "center")
  down(745, 980, 1045)

  // ================= 第 6 行：连接 =================
  step_label(165, 970, [连接])
  dna-row(1120)
  // 新合成 DNA 片段（深蓝粗线）
  draw.line(P(520, 1085), P(645, 1085), stroke: 4pt + rgb(45, 65, 130))
  for i in range(10) {
    let x = 528 + i * 12
    draw.line(P(x, 1085), P(x, 1112), stroke: 2pt + rgb(45, 65, 130))
  }
  // 蓝色虚线箭头 → Ligase
  draw.line(P(655, 1088), P(900, 1088), stroke: (paint: rgb(50, 90, 170), thickness: 1.8pt, dash: "dashed"))
  draw.line(P(900, 1088), P(888, 1082), stroke: 1.8pt + rgb(50, 90, 170))
  draw.line(P(900, 1088), P(888, 1094), stroke: 1.8pt + rgb(50, 90, 170))
  protein(940, 1065, 50, rgb(165, 195, 230), [连接酶], size: 11.5pt)
})
