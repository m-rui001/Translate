// 图 2.45 —— 特征空间中的概念网络图（颜色、形状、规模三个维度）
// 原图：figures/2.45.png（638×586）
// 说明：圆圈节点内含几何样例，蓝色连线表示样例之间的关系，
// 蓝字标注三个维度：颜色、形状、规模；右缘节点被画布裁切。
#import "hug13_kit.typ": *

#fig(638, 586, wcm: 10.0, (u, P) => {
  let nodec = rgb("#bbbbbb")
  let edgec = rgb("#4a4aff")
  let redc = red
  let grnc = rgb("#00e000")

  // 节点圆圈
  let node(x, y, r: 44) = {
    circle(u, x, y, r, fill: white, color: nodec, w: 1.5pt)
  }
  node(90, 88); node(438, 88); node(347, 270)
  node(90, 525); node(438, 525); node(347, 525)
  node(638, 250); node(638, 525)

  // 节点内几何样例
  poly(u, ((90, 50), (56, 108), (124, 108)), fill: redc, color: redc, w: 0pt)
  poly(u, ((438, 52), (409, 105), (467, 105)), fill: none, color: grnc, w: 2.4pt)
  poly(u, ((347, 250), (327, 282), (367, 282)), fill: redc, color: redc, w: 0pt)
  rect(u, 68, 503, 112, 547, fill: redc, color: redc, w: 0pt)
  rect(u, 416, 503, 460, 547, fill: none, color: grnc, w: 2.4pt)
  rect(u, 336, 514, 358, 536, fill: redc, color: redc, w: 0pt)

  // 蓝色连接线
  let ed = rgb("#3a3aff")
  line(u, ((134, 88), (394, 88)), color: ed, w: 1.4pt)
  line(u, ((120, 118), (310, 245)), color: ed, w: 1.4pt)
  line(u, ((475, 110), (594, 215)), color: ed, w: 1.4pt)
  line(u, ((438, 132), (438, 481)), color: ed, w: 1.4pt)
  line(u, ((390, 270), (594, 270)), color: ed, w: 1.4pt)
  line(u, ((347, 314), (347, 481)), color: ed, w: 1.4pt)
  line(u, ((134, 525), (394, 525)), color: ed, w: 1.4pt)
  line(u, ((125, 555), (300, 480)), color: ed, w: 1.4pt)
  line(u, ((480, 545), (594, 505)), color: ed, w: 1.4pt)
  line(u, ((390, 525), (594, 525)), color: ed, w: 1.4pt)
  // 左侧竖线（中间被“形状”文字分开）
  line(u, ((90, 132), (90, 205)), color: ed, w: 1.4pt)
  line(u, ((90, 250), (90, 481)), color: ed, w: 1.4pt)

  // 维度文字标注
  txt(u, 265, 40, [颜色], size: 9.5pt, color: blue)
  txt(u, 50, 228, [形状], size: 9.5pt, color: blue)
  txt(u, 188, 482, [规模], size: 9.5pt, color: blue)
})
