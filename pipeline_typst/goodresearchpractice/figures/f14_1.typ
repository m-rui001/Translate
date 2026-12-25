// 图 14.1  传统数据流（a）与现代数据流（b）
#set page(width: 12.5cm, height: 16.26cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.5
#let PXW = 1401
#let PXH = 1822
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let box(x0, y0, x1, y1, body, sz: 27) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: black, thickness: 1.0pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), align(center, text(size: fs(sz))[#body]))
}
#let oval(cx, cy, rx, ry, body, sz: 27) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: white, stroke: (paint: black, thickness: 1.0pt))
  draw.content(P(cx, cy), align(center, text(size: fs(sz))[#body]))
}
#let arr(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 1.0pt))
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let px = -uy
  let py = ux
  draw.line(P(x1, y1), P(x1 - ux * 15 + px * 8, y1 - uy * 15 + py * 8),
    P(x1 - ux * 15 - px * 8, y1 - uy * 15 - py * 8), close: true, fill: black, stroke: none)
}
#let darr(x0, y0, x1, y1) = {
  arr(x0, y0, x1, y1)
  arr(x1, y1, x0, y0)
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // ================= 面板 a：传统数据流 =================
  content(P(60, 40), text(size: fs(36), weight: "bold")[a])
  box(330, 8, 558, 78, "实验设备\n原始数据")
  box(110, 128, 336, 188, "分析软件\n一级数据")
  box(452, 130, 597, 185, "实验记录本")
  box(635, 132, 746, 183, "归档")
  oval(345, 300, 65, 46, "报告\n演示\n论文")
  box(240, 388, 470, 455, "科学共同体")

  arr(430, 78, 336, 128)
  arr(430, 78, 452, 130)
  arr(336, 157, 452, 157)
  arr(597, 157, 635, 157)
  arr(336, 188, 345, 254)
  arr(452, 188, 385, 258)
  arr(345, 346, 345, 388)

  // ================= 面板 b：现代数据流 =================
  content(P(45, 520), text(size: fs(36), weight: "bold")[b])
  box(216, 468, 400, 530, "实验设备\n大体量原始数据")
  box(550, 468, 712, 530, "实验设备\n原始数据")
  box(190, 558, 445, 626, "专用分析软件\n一级数据")
  box(528, 558, 760, 626, "分析软件\n一级数据")
  box(810, 563, 925, 606, "实验记录本")
  box(810, 632, 925, 675, "归档")
  box(330, 640, 540, 700, "分析软件\n二级数据")
  oval(700, 688, 35, 23, "pdf", sz: 26)
  box(815, 712, 940, 755, "ELN")
  box(65, 734, 230, 800, "应用\n数据库")
  oval(460, 760, 105, 55, "报告\n演示\n论文")
  box(610, 742, 800, 798, "机构\n数据库")
  box(320, 890, 580, 945, "科学共同体")

  arr(308, 530, 317, 558)
  arr(631, 530, 644, 558)
  arr(760, 584, 810, 590)
  arr(867, 606, 867, 632)
  // 应用专用分析软件 → 应用数据库（左侧竖线）
  draw.line(P(190, 592), P(147, 592), stroke: (paint: black, thickness: 1.0pt))
  arr(147, 592, 147, 734)
  // 应用专用分析软件 → 二级数据
  arr(380, 626, 360, 640)
  arr(644, 626, 500, 640)
  // 一级分析软件 → pdf
  arr(700, 626, 700, 665)
  // 二级数据 → 报告
  arr(435, 700, 450, 705)
  // 应用数据库 → 报告；报告 → 数据库
  arr(230, 767, 355, 760)
  arr(565, 760, 610, 765)
  // 报告 → pdf / pdf → ELN
  arr(555, 740, 672, 700)
  arr(735, 692, 815, 725)
  // ELN → 机构数据库
  arr(877, 755, 800, 770)
  // 报告 → 科学共同体
  arr(460, 815, 460, 890)
  // 虚线：应用数据库 ←→ 机构数据库（底部）
  draw.line(P(145, 800), P(145, 835), P(705, 835), P(705, 798),
    stroke: (paint: black, thickness: 1.1pt, dash: (5pt, 3pt)))
  arr(705, 835, 705, 798)
})
