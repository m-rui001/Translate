// 图 2.10 —— 格式塔/规则推理的 5 个测试图与颜色图例
// 原图：figures/2.10.png（750×749）
// 说明：A 为红色，E 为绿色，S 为蓝色；灰色方框内的圆表示两个对象的包含/相交关系。
#import "hug13_kit.typ": *

#fig(750, 749, wcm: 11.0, (u, P) => {
  let boxc = rgb("#222222")
  let circ = rgb("#999999")
  let grn = rgb("#00e600")
  let blu = rgb("#0000ee")
  let redc = rgb("#ee0000")
  // 5 个测试框
  let boxes = ((18, 22, 330, 188), (18, 251, 330, 415), (18, 480, 330, 646), (410, 22, 723, 188), (410, 251, 723, 415))
  for b in boxes {
    rect(u, b.at(0), b.at(1), b.at(2), b.at(3), fill: none, color: boxc, w: 1.5pt)
  }
  // 编号 1—5
  txt(u, 171, 210, [1], size: 8.5pt)
  txt(u, 171, 443, [2], size: 8.5pt)
  txt(u, 171, 676, [3], size: 8.5pt)
  txt(u, 567, 210, [4], size: 8.5pt)
  txt(u, 567, 443, [5], size: 8.5pt)

  // 图 1：大圆包含 E 与 S
  circle(u, 171, 110, 68, fill: none, color: circ, w: 1.5pt)
  txt(u, 125, 108, [E], size: 11pt, color: grn, weight: "bold")
  txt(u, 196, 108, [S], size: 11pt, color: blu, weight: "bold")
  txt(u, 292, 42, [A], size: 10.17pt, color: redc)

  // 图 2：大圆包含 E，小圆包含 S
  circle(u, 170, 330, 66, fill: none, color: circ, w: 1.5pt)
  circle(u, 192, 333, 24, fill: none, color: circ, w: 1.5pt)
  txt(u, 127, 330, [E], size: 11pt, color: grn, weight: "bold")
  txt(u, 190, 330, [S], size: 11pt, color: blu, weight: "bold")
  txt(u, 292, 272, [A], size: 10.17pt, color: redc)

  // 图 3：大圆包含 S，小圆包含 E
  circle(u, 171, 567, 65, fill: none, color: circ, w: 1.5pt)
  circle(u, 131, 567, 23, fill: none, color: circ, w: 1.5pt)
  txt(u, 131, 565, [E], size: 9.33pt, color: grn, weight: "bold")
  txt(u, 194, 565, [S], size: 11pt, color: blu, weight: "bold")
  txt(u, 292, 502, [A], size: 10.17pt, color: redc)

  // 图 4：两个相交圆
  circle(u, 510, 110, 68, fill: none, color: circ, w: 1.5pt)
  circle(u, 600, 110, 68, fill: none, color: circ, w: 1.5pt)
  txt(u, 528, 108, [E], size: 11pt, color: grn, weight: "bold")
  txt(u, 600, 108, [S], size: 11pt, color: blu, weight: "bold")
  txt(u, 688, 44, [A], size: 10.17pt, color: redc)

  // 图 5：两个分离圆
  circle(u, 505, 330, 63, fill: none, color: circ, w: 1.5pt)
  circle(u, 598, 330, 63, fill: none, color: circ, w: 1.5pt)
  txt(u, 520, 330, [E], size: 11pt, color: grn, weight: "bold")
  txt(u, 600, 330, [S], size: 11pt, color: blu, weight: "bold")
  txt(u, 688, 272, [A], size: 10.17pt, color: redc)

  // 右下颜色图例文字
  txt(u, 440, 522, [所有可能规则], size: 9.33pt, color: redc, anchor: "west")
  txt(u, 440, 560, [实验者规则], size: 9.33pt, color: grn, anchor: "west")
  txt(u, 440, 598, [受试者假设], size: 9.33pt, color: blu, anchor: "west")
})
