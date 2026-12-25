// 图 3.10 —— 两产品竞争决策树（决策节点/不确定节点）
// 原图：figures/3.10.png（607×660）
#import "hug13_kit.typ": *

#fig(607, 660, wcm: 9.0, (u, P) => {
  let redc = rgb("#e02020")
  let grnc = rgb("#00c000")
  let bluc = rgb("#2040d0")
  // 矩形节点
  rect(u, 30, 30, 130, 80, fill: none, color: bluc, w: 1.8pt)
  txt(u, 80, 55, [决策], size: 11pt, color: bluc)
  rect(u, 30, 250, 140, 310, fill: none, color: bluc, w: 1.8pt)
  txt(u, 85, 280, [开发], size: 11pt, color: bluc)
  rect(u, 250, 250, 370, 310, fill: none, color: bluc, w: 1.8pt)
  txt(u, 310, 280, [不开发], size: 11pt, color: bluc)
  // 连线（蓝）
  line(u, ((130, 55), (195, 55), (195, 200), (80, 200), (80, 250)), color: bluc, w: 1.8pt)
  line(u, ((195, 55), (280, 55), (280, 180), (310, 180), (310, 250)), color: bluc, w: 1.8pt)
  // 下方结果分支
  line(u, ((80, 310), (80, 370), (40, 370), (40, 420)), color: redc, w: 1.8pt)
  line(u, ((80, 370), (110, 370), (110, 420)), color: redc, w: 1.8pt)
  line(u, ((310, 310), (310, 370), (260, 370), (260, 420)), color: grnc, w: 1.8pt)
  line(u, ((310, 370), (350, 370), (350, 420)), color: grnc, w: 1.8pt)
  // 文本标签
  txt(u, 185, 42, [竞争产品], size: 8.5pt)
  txt(u, 390, 90, [竞争产品], size: 11pt)
  txt(u, 390, 120, [不竞争], size: 11pt)
  txt(u, 470, 160, [竞争], size: 11pt, color: redc)
  txt(u, 470, 195, [不竞争], size: 11pt, color: grnc)
  txt(u, 190, 360, [进入], size: 8.5pt)
  txt(u, 60, 460, [市场份额], size: 8.5pt)
  txt(u, 330, 460, [市场份额], size: 8.5pt)
  txt(u, 60, 540, [利润], size: 8.5pt)
  txt(u, 330, 540, [利润], size: 8.5pt)
  // 底部两个矩形
  rect(u, 20, 480, 150, 530, fill: none, color: bluc, w: 1.8pt)
  rect(u, 280, 480, 410, 530, fill: none, color: bluc, w: 1.8pt)
  txt(u, 85, 505, [高/低], size: 8.5pt, color: bluc)
  txt(u, 345, 505, [高/低], size: 8.5pt, color: bluc)
})
