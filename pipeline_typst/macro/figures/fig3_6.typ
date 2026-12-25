// =====================================================================
// 图 3.6 —— 拉姆齐–卡斯–库普曼斯模型的相图：平衡增长路径与鞍点路径
// 原图：pipeline_typst/macro/figures/fig3_6.png（1334×589 px）
// 红色 k̇ = 0 曲线、黄色 ċ = 0 直线、绿色 k(0) 直线；
// A–F 为绿色直线上的初始点，带箭头的黑色曲线表示各点的动态轨迹。
// 所有曲线按原图像素逐点量取（RDP 简化），坐标沿用原图像素。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 589 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb(237, 28, 36)
#let c-yellow = rgb(247, 191, 19)
#let c-green = rgb(38, 179, 74)
#let c-ink = rgb(34, 31, 31)

// ---- 各轨迹量取点（原图像素坐标）----
// k̇ = 0 的红色倒 U 形曲线
#let red-curve = ((457,492),(473,450),(486,424),(499,400),(508,386),(527,360),(553,333),(572,318),(584,310),(607,298),(617,294),(630,290),(647,286),(656,285),(679,285),(697,288),(709,290),(731,298),(741,304),(753,310),(770,322),(782,332),(798,348),(806,358),(824,381),(844,413),(858,440),(866,458),(880,495))
// 从 A 出发向左上方的轨迹
#let traj-A = ((550,143),(542,138),(533,132),(526,126),(520,120),(516,114),(512,108),(510,102),(507,96),(505,90),(503,84),(500,78),(498,72),(497,66),(496,62))
// 从 B 出发向上的短轨迹
#let traj-B = ((549,332),(549,324),(548,318),(547,312),(546,306),(545,302),(543,299),(541,296),(537,293),(534,292))
// 从 C 出发的轨迹（先向右上方弯曲，再折向左上方）
#let traj-C = ((552,362),(555,360),(557,355),(560,350),(564,343),(566,337),(568,331),(569,323),(569,315),(568,307),(567,299),(566,295),(565,291),(563,283),(560,275),(557,267),(554,259),(550,251),(546,243),(541,235),(537,227),(532,219),(527,211),(524,207),(522,204))
// 从 F 出发、沿鞍点路径上行至 E 的轨迹
#let traj-F = ((552,386),(556,381),(560,376),(563,371),(567,365),(570,359),(573,353),(577,347),(581,341),(585,335),(589,329),(592,323),(594,317),(596,311),(597,306))
// 从 D 出发向右下方的轨迹
#let traj-D = ((552,447),(560,430),(570,419),(580,413),(590,409),(600,408),(610,407),(620,408),(630,409),(640,410),(650,412),(660,415),(670,417),(680,420),(690,423),(700,426),(710,429),(720,432),(730,435),(740,439),(750,442),(760,445),(770,449),(780,453),(790,456),(800,460),(810,463),(820,467),(830,471))

// 实心三角形箭头：tip 为尖端、from 为进入方向参考点
#let head(tip, from, len: 13, half: 5.5) = {
  let (tx, ty) = tip
  let (fx, fy) = from
  let dx = tx - fx
  let dy = ty - fy
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  let bx = tx - len * ux
  let by = ty - len * uy
  let px = -uy
  let py = ux
  draw.line(P(tx, ty), P(bx + half * px, by + half * py), P(bx - half * px, by - half * py), close: true, fill: c-ink, stroke: none)
}

// 实心圆点（初始点 / 均衡点）
#let dot(x, y) = draw.circle(P(x, y), radius: 5 * u * 1cm, fill: c-ink, stroke: none)

#context canvas({
  // 白色满幅底板：固定 bbox，避免画布按内容裁切
  draw.rect(P(0, 0), P(1334, 589), fill: white, stroke: none)

  // 绿色 k(0) 直线与黄色 ċ = 0 直线
  draw.line(P(549.5, 49), P(549.5, 496), stroke: 0.9pt + c-green)
  draw.line(P(597, 49), P(597, 496), stroke: 0.9pt + c-yellow)

  // 红色 k̇ = 0 曲线
  draw.hobby(..red-curve.map(p => P(p.at(0), p.at(1))), stroke: 0.9pt + c-red)

  // 坐标轴（带实心箭头：纵轴上端、横轴右端）
  draw.line(P(455, 497), P(455, 40), stroke: 0.8pt + c-ink)
  head((455, 29), (455, 45), len: 13, half: 6.5)
  draw.line(P(455, 497), P(918, 497), stroke: 0.8pt + c-ink)
  head((927, 497), (912, 497), len: 13, half: 6.5)

  // ---- 动态轨迹与箭头 ----
  draw.hobby(..traj-A.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + c-ink)
  head((489, 52), (498, 68), len: 15, half: 7)

  draw.hobby(..traj-B.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + c-ink)
  head((528, 284), (537, 294), len: 13, half: 5.5)

  draw.hobby(..traj-C.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + c-ink)
  head((515, 193), (524, 208), len: 14, half: 6)

  draw.hobby(..traj-F.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + c-ink)
  // 沿 F→E 轨迹的三个方向箭头
  head((593, 323), (589, 331), len: 11, half: 4.5)
  head((582, 344), (578, 352), len: 11, half: 4.5)
  head((571, 366), (567, 373), len: 11, half: 4.5)

  draw.hobby(..traj-D.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + c-ink)
  head((843, 478), (826, 470), len: 15, half: 6.5)

  // ---- 初始点与均衡点 ----
  dot(549.5, 143.5)  // A
  dot(549.5, 335.5)  // B
  dot(549.5, 369)    // C
  dot(549.5, 388)    // F
  dot(550, 449)      // D
  dot(597.5, 301.5)  // E

  // ---- 文字标注 ----
  // 轴标
  draw.content(P(440, 34), text(size: 11pt, style: "italic")[c], anchor: "center")
  draw.content(P(918, 517), text(size: 11pt, style: "italic")[k], anchor: "center")
  draw.content(P(633, 48), text(size: 9pt)[#text(style: "italic")[ċ] = 0], anchor: "center")
  draw.content(P(837, 332), text(size: 9pt)[#text(style: "italic")[k̇] = 0], anchor: "center")
  // 横轴上的 k(0) 与 k*
  draw.content(P(553, 517), text(size: 10pt)[#text(style: "italic")[k]\(0\)], anchor: "center")
  draw.content(P(600, 516), text(size: 10pt)[#text(style: "italic")[k]#super[#sym.ast]], anchor: "center")

  // 相点标签 A–F（衬线粗体，与原图一致）
  let lab(x, y, s) = draw.content(P(x, y), text(font: "Times New Roman", weight: "bold", size: 10pt)[#s], anchor: "center")
  lab(568, 144, [A])
  lab(529, 334, [B])
  lab(532, 370, [C])
  lab(532, 389, [F])
  lab(532, 448, [D])
  lab(582, 292, [E])
})
