// =====================================================================
// 图 4.27 —— 硬件在环（HiL）试验台与软件仿真框图
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-27.png（952×557 px）
// 左侧（仿真/软件）：四分之一车辆模型（带阻尼器）、两个 ZQC 控制器、
//   带预览的控制器与性能指标；右侧（实验/硬件）：执行器、试验台、
//   600 mm 作动器行程标注、力传感器 F 与位移传感器 z，反馈信号
//   Δz_measured、F_measured 返回左侧软件。
// 右侧照片以灰阶矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 952
#set page(width: 14cm, height: 557 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-ph = rgb("#d4d4d4")
#let c-ph2 = rgb("#e8e8e8")
#let c-ph3 = rgb("#b8b8b8")
#let c-box = rgb("#e4e4e4")

// 细线箭头（水平/竖直/折线末端）
#let arrow-head(x, y, dir) = {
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

// 水平箭头线
#let hline(x0, x1, y, lw: 1.0pt) = {
  let dir = if x1 > x0 { "r" } else { "l" }
  draw.line(P(x0, y), P(x1 - (if x1 > x0 { 9 } else { -9 }), y), stroke: lw + c-ink)
  arrow-head(x1, y, dir)
}

// 块
#let block(x0, y0, x1, y1, fill: white, r: 4) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: fill, stroke: 1.0pt + c-ink)
}

#canvas({
  draw.rect(P(0, 0), P(952, 557), fill: white, stroke: none)

  // 软件/硬件分隔虚线
  draw.line(P(606, 5), P(606, 535), stroke: (paint: c-ink, thickness: 0.9pt, dash: (8pt, 5pt)))
  draw.content(P(16, 542), text(size: 11pt)[仿真/软件], anchor: "west")
  draw.content(P(640, 542), text(size: 11pt)[实验/硬件], anchor: "west")

  // ===================== 右侧照片（试验台，示意） =====================
  // 立柱与底座
  draw.rect(P(735, 55), P(765, 420), fill: c-ph, stroke: 1.0pt + c-ph3)
  draw.rect(P(845, 55), P(880, 420), fill: c-ph, stroke: 1.0pt + c-ph3)
  draw.rect(P(700, 30), P(900, 85), fill: c-ph2, stroke: 1.0pt + c-ph3)
  draw.rect(P(720, 395), P(930, 470), fill: c-ph, stroke: 1.0pt + c-ph3)
  draw.rect(P(725, 405), P(930, 430), fill: c-ph2, stroke: 0.8pt + c-ph3)
  // 作动器/试件（竖直圆筒）
  draw.rect(P(790, 110), P(830, 180), fill: c-ph2, stroke: 1.0pt + c-ph3)
  draw.rect(P(780, 180), P(840, 200), fill: c-ph, stroke: 1.0pt + c-ph3)
  draw.rect(P(790, 200), P(830, 300), fill: c-ph2, stroke: 1.0pt + c-ph3)
  draw.rect(P(780, 300), P(840, 320), fill: c-ph, stroke: 1.0pt + c-ph3)
  draw.rect(P(800, 320), P(820, 390), fill: c-ph2, stroke: 1.0pt + c-ph3)
  draw.line(P(810, 110), P(810, 390), stroke: 0.8pt + c-ph3)

  // F 力传感器框（顶部）与向下箭头
  draw.rect(P(800, 82), P(844, 112), fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(822, 97), text(size: 10pt, style: "italic")[$F$], anchor: "center")
  for i in range(4) {
    draw.line(P(802 + i * 10, 82), P(796 + i * 10, 76), stroke: 0.8pt + c-ink)
  }
  // 640 mm 行程尺寸
  draw.line(P(862, 125), P(862, 310), stroke: 1.0pt + c-ink)
  draw.line(P(862, 125), P(857, 138), P(867, 138), close: true, fill: c-ink, stroke: none)
  draw.line(P(862, 310), P(857, 297), P(867, 297), close: true, fill: c-ink, stroke: none)
  draw.line(P(852, 125), P(866, 125), stroke: 0.8pt + c-ink)
  draw.line(P(852, 310), P(866, 310), stroke: 0.8pt + c-ink)
  draw.content(P(880, 218), text(size: 9.5pt, rotate(-90deg, reflow: true)[640 mm]), anchor: "center")

  // 位移 Δz 与 z 传感器框
  draw.line(P(822, 345), P(822, 388), stroke: 1.2pt + c-ink)
  draw.line(P(822, 345), P(816, 358), P(828, 358), close: true, fill: c-ink, stroke: none)
  draw.content(P(804, 375), text(size: 9.5pt)[$Delta z$], anchor: "center")
  draw.rect(P(805, 438), P(838, 468), fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(821, 453), text(size: 10pt, style: "italic")[$z$], anchor: "center")
  // 从试件向下到 z 传感器框的竖直箭头
  draw.line(P(821, 390), P(821, 428), stroke: 1.0pt + c-ink)
  arrow-head(821, 436, "d")

  // ===================== 左侧：simulation 框图 =====================
  // 四分之一车辆模型块
  block(220, 260, 342, 460, r: 6)
  draw.content(P(281, 318), text(size: 10pt)[四分之一], anchor: "center")
  draw.content(P(281, 352), text(size: 10pt)[车辆模型], anchor: "center")
  draw.content(P(281, 386), text(size: 10pt)[带], anchor: "center")
  draw.content(P(281, 420), text(size: 10pt)[阻尼器], anchor: "center")

  // 左侧输入 z̈r、żr、zr
  for (lab, yy) in (($dot(dot(z))_r$, 298), ($dot(z)_r$, 325), ($z_r$, 352)) {
    draw.content(P(106, yy), text(size: 10pt)[#lab], anchor: "east")
    hline(112, 220, yy)
  }

  // 两个 ZQC 控制器及其输出
  block(109, 360, 173, 392)
  draw.content(P(141, 376), text(size: 10pt, style: "italic")[ZQC], anchor: "center")
  block(109, 408, 173, 440)
  draw.content(P(141, 424), text(size: 10pt, style: "italic")[ZQC], anchor: "center")
  hline(173, 220, 376)
  hline(173, 220, 424)
  draw.content(P(191, 346), text(size: 9.5pt)[$F^*$], anchor: "center")
  draw.content(P(191, 392), text(size: 9.5pt)[$Delta z^*$], anchor: "center")
  draw.content(P(191, 440), text(size: 9.5pt)[$Delta dot(z)^*$], anchor: "center")

  // 带预览的控制器块
  block(464, 152, 578, 346, r: 6)
  draw.content(P(521, 200), text(size: 10pt)[控制器], anchor: "center")
  draw.content(P(521, 245), text(size: 10pt)[带], anchor: "center")
  draw.content(P(521, 290), text(size: 10pt)[预览], anchor: "center")

  // 左侧路面输入 z̈r、żr、zr 分支向上进入控制器顶部三输入
  draw.line(P(140, 298), P(140, 170), P(464, 170), stroke: 1.0pt + c-ink)
  arrow-head(464, 170, "r")
  draw.line(P(165, 325), P(165, 195), P(464, 195), stroke: 1.0pt + c-ink)
  arrow-head(464, 195, "r")
  draw.line(P(190, 352), P(190, 220), P(464, 220), stroke: 1.0pt + c-ink)
  arrow-head(464, 220, "r")

  // 控制器下三输入 z̈b、Δż、Δz
  draw.line(P(342, 330), P(435, 330), P(435, 250), P(464, 250), stroke: 1.0pt + c-ink)
  arrow-head(464, 250, "r")
  draw.line(P(342, 350), P(425, 350), P(425, 276), P(464, 276), stroke: 1.0pt + c-ink)
  arrow-head(464, 276, "r")
  draw.line(P(342, 370), P(415, 370), P(415, 302), P(464, 302), stroke: 1.0pt + c-ink)
  arrow-head(464, 302, "r")
  // 标签置于各自输入线上方，避开箭头与走线
  for (lab, yy) in (($dot(dot(z))_b$, 236), ($Delta dot(z)$, 262), ($Delta z$, 288)) {
    draw.content(P(402, yy), text(size: 9pt)[#lab], anchor: "center")
  }

  // 模型右侧性能指标
  draw.line(P(342, 400), P(398, 400), stroke: 1.0pt + c-ink)
  arrow-head(398, 400, "r")
  draw.line(P(342, 440), P(398, 440), stroke: 1.0pt + c-ink)
  arrow-head(398, 440, "r")
  draw.content(P(362, 386), text(size: 9.5pt)[$dot(dot(z))_b$], anchor: "center")
  draw.content(P(362, 426), text(size: 9.5pt)[$F_w$], anchor: "center")
  // 花括号（用折线近似）
  draw.line(P(410, 384), P(416, 392), P(416, 436), P(422, 444), P(416, 452), P(416, 460), P(410, 464), stroke: 1.0pt + c-ink)
  draw.content(P(434, 408), text(size: 10pt)[性能], anchor: "west")
  draw.content(P(434, 444), text(size: 10pt)[指标], anchor: "west")

  // 控制器输出 u_act
  hline(578, 640, 246)
  draw.content(P(600, 230), text(size: 10pt)[$u_"act"$], anchor: "center")

  // ===================== 右侧硬件块 =====================
  // 执行器
  block(643, 220, 760, 272, fill: c-box, r: 3)
  draw.content(P(701, 246), text(size: 10.5pt)[执行器], anchor: "center")
  hline(760, 805, 246)
  // 试验台
  block(643, 330, 770, 378, fill: c-box, r: 3)
  draw.content(P(706, 354), text(size: 10.5pt)[试验台], anchor: "center")
  // 模型 → 试验台 的 z 信号
  hline(464, 640, 355)
  draw.content(P(588, 338), text(size: 10pt, style: "italic")[$z$], anchor: "center")

  // ===================== 反馈线 =====================
  // Δz_measured：z 框 → 下方（y=472）→ 左侧
  draw.line(P(821, 468), P(821, 472), P(58, 472), stroke: 1.0pt + c-ink)
  // 接入 ZQC 的两条竖直反馈
  draw.line(P(58, 472), P(58, 376), P(109, 376), stroke: 1.0pt + c-ink)
  draw.line(P(78, 472), P(78, 424), P(109, 424), stroke: 1.0pt + c-ink)
  draw.content(P(640, 453), text(size: 8.5pt)[$Delta z_"measured"$], anchor: "west")

  // F_measured：从顶部 F 框 → 右侧竖线 → 底部（y=496）→ 左侧
  draw.line(P(844, 97), P(931, 97), P(931, 496), P(58, 496), stroke: 1.0pt + c-ink)
  draw.line(P(58, 496), P(58, 472), stroke: 1.0pt + c-ink)
  draw.content(P(640, 481), text(size: 8.5pt)[$F_"measured"$], anchor: "west")
})
