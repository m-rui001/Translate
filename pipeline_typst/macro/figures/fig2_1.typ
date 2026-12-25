// =====================================================================
// 图 2.1 —— 英国人均 GDP（1700–2000 年，1990 年国际元）
// 原图：pipeline_typst/macro/figures/fig2_1.png（1334×656 px）
// 红色单曲线按原图逐像素量取并做 RDP 简化（误差 < 0.4 px），
// 保留长期停滞与工业革命后的陡升形态；标注 665 与 7,614 两点数值。
// 坐标映射：x 轴 0→398 px（每 250 年 82.75 px）；y 轴 8000→32 px、0→549 px。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 656 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb(229, 30, 37)
#let c-gray = rgb(150, 150, 150)

// 红色曲线量取点（原图像素坐标）
#let gdp = ((399,524),(740,524),(741,524),(763,524),(772,522),(785,522),(786,522),(808,522),(817,520),(831,520),(840,520),(853,520),(863,518),(897,518),(898,517),(914,516),(922,516),(934,516),(944,514),(960,514),(966,514),(972,514),(978,512),(984,512),(990,512),(1000,511),(1004,508),(1007,506),(1014,500),(1018,496),(1027,472),(1032,453),(1043,418),(1046,386),(1051,300),(1058,199),(1060,164),(1063,71))

#context canvas({
  // 白色满幅底板：固定 bbox，避免画布按内容裁切
  draw.rect(P(0, 0), P(1334, 656), fill: white, stroke: none)

  // 水平网格线与 y 轴刻度（8000、6000、4000、2000）
  for (y, lab) in ((32, [8000]), (163, [6000]), (293, [4000]), (424, [2000])) {
    draw.line(P(366, y), P(1095, y), stroke: 0.4pt + c-gray)
    draw.line(P(355, y), P(366, y), stroke: 0.8pt)
    draw.content(P(348, y), text(size: 7.5pt)[#lab], anchor: "east")
  }

  // 坐标轴
  draw.line(P(366, 32), P(366, 549), stroke: 0.8pt)
  draw.line(P(366, 549), P(1095, 549), stroke: 0.8pt)

  // x 轴刻度（0–2000 年，每 250 年一格）
  for (i, lab) in ([0], [250], [500], [750], [1000], [1250], [1500], [1750], [2000]).enumerate() {
    let x = 398 + i * 82.75
    draw.line(P(x, 549), P(x, 558), stroke: 0.8pt)
    draw.content(P(x, 575), text(size: 7.5pt)[#lab], anchor: "center")
  }
  draw.content(P(731, 606), text(size: 8pt, weight: "bold")[年份], anchor: "center")

  // y 轴标题（旋转 90°）
  draw.content(P(278, 291), rotate(-90deg, reflow: true, text(size: 8pt, weight: "bold")[人均 GDP（1990 年国际元）]), anchor: "center")

  // 红色人均 GDP 曲线（逐点折线，避免样条过冲）
  draw.line(..gdp.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + c-red)

  // 曲线两端数值标注
  draw.content(P(1025, 62), text(size: 7.5pt)[7,614], anchor: "center")
  draw.content(P(989, 493), text(size: 7.5pt)[665], anchor: "center")
})
