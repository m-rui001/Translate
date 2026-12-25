// 图 14.2  以电子实验记录本/实验室信息管理系统（eLN/LIMS）为中心的实验室工作流程
#set page(width: 14cm, height: 9.25cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PXW = 1401
#let PXH = 926
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt
#let vtext = text(size: fs(28), fill: white, weight: "bold", rotate(-90deg, reflow: true)[自建 ELN / 专用 ELN / LIMS])

#let box(x0, y0, x1, y1, body, sz: 25) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: black, thickness: 1.0pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), align(center, text(size: fs(sz))[#body]))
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

// 左侧“实验记录”透视堆叠框
#let slab(x0, y0, x1, y1, body) = {
  draw.line(P(x0 + 15, y0), P(x1, y0), P(x1, y1 - 12), P(x1 - 15, y1), P(x0, y1), P(x0, y0 + 12), close: true,
    fill: white, stroke: (paint: black, thickness: 1.0pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), align(center, text(size: fs(25))[#body]))
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  content(P(190, 22), text(size: fs(34))[实验记录])

  // 左侧实验记录堆叠
  box(25, 55, 215, 115, "实验目录\n研究编号", sz: 22)
  slab(38, 130, 215, 195, "实验\n规划")
  slab(38, 215, 215, 280, "实验\n实施")
  slab(38, 300, 215, 365, "数据\n分析")
  slab(38, 385, 215, 445, "数据核验 /\n讨论")
  slab(38, 465, 215, 520, "数据全景\n地图")
  // pdf 圆与底部数据仓库
  circle(P(300, 675), radius: 28 * u, fill: white, stroke: (paint: black, thickness: 1.0pt))
  content(P(300, 675), text(size: fs(24))[pdf])
  box(15, 780, 260, 850, "机构数据仓库\n数据服务器/云", sz: 20)

  // 中央竖条：电子实验记录本 / LIMS
  rect(P(355, 45), P(405, 850), fill: rgb(120, 120, 120), stroke: (paint: black, thickness: 1.0pt))
  content(P(380, 448), vtext)

  // 左侧到中央竖条的连线
  arr(215, 85, 355, 85)
  darr(215, 162, 355, 162)
  darr(215, 247, 355, 247)
  darr(215, 332, 355, 332)
  darr(215, 415, 355, 415)
  darr(215, 492, 355, 492)
  draw.line(P(280, 520), P(280, 647), stroke: (paint: black, thickness: 1.0pt))
  arr(280, 520, 300, 647)
  darr(328, 678, 355, 678)
  arr(260, 815, 355, 815)

  // 右侧虚线框（Experiment Portal）
  rect(P(505, 30), P(1290, 565), fill: none,
    stroke: (paint: black, thickness: 1.2pt, dash: (6pt, 4pt)), radius: 0.12)

  box(520, 55, 1010, 115, "科学数据采集系统\n一级数据")
  box(980, 95, 1260, 165, "应用\n数据库")
  box(520, 160, 780, 220, "分析软件\n一级数据")
  box(530, 250, 790, 310, "分析软件\n二级数据")

  // Portal 内部与竖条连线
  arr(405, 85, 520, 85)
  arr(405, 185, 520, 185)
  arr(405, 280, 530, 280)
  arr(620, 115, 560, 160)
  arr(1010, 85, 980, 110)
  arr(1100, 165, 1100, 235)
  arr(1100, 235, 790, 235)
  arr(780, 190, 1100, 190)
  arr(630, 220, 620, 250)
  arr(790, 270, 980, 270)
  arr(980, 270, 980, 165)
  // 二级数据 → 报告
  draw.line(P(650, 310), P(670, 655), stroke: (paint: black, thickness: 1.0pt))
  arr(650, 310, 670, 655)

  // 报告椭圆与科学共同体
  circle(P(690, 710), radius: (100 * u, 52 * u), fill: white, stroke: (paint: black, thickness: 1.0pt))
  content(P(690, 710), align(center, text(size: fs(26))[报告 \ 演示 \ 论文]))
  darr(405, 712, 590, 710)
  arr(790, 720, 1100, 720)
  box(1100, 695, 1380, 755, "科学共同体")

  // 覆盖在虚线框顶部的“实验门户”标签
  rect(P(940, 4), P(1130, 44), fill: white, stroke: none)
  content(P(1035, 24), text(size: fs(30))[实验门户])
})
