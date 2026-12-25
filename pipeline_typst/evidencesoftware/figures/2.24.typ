// 图 2.24 —— 视觉特征相似性示例（上）与简单/复杂图形的回忆成绩（下）
// 原图：figures/2.24.png（745×1538）
// 说明：上方 4 行给出三角形、菱形、加号、圆与方形的大小/颜色对比；
// 下方折线图为不可分块与可分块条件下的回忆成绩及误差棒。
#import "hug13_kit.typ": *

#fig(745, 1538, wcm: 10.0, (u, P) => {
  let pur = rgb("#7a00e6")
  let redc = rgb("#ff0000")
  let cyanc = rgb("#00ffff")
  let grnc = rgb("#66ff00")

  // 行编号
  for i in range(4) {
    txt(u, 125, 68 + i * 195, str(i + 1), size: 8.5pt)
  }
  // 第 1 行：紫色三角与圆（小/大）
  poly(u, ((225, 82), (203, 42), (247, 42)), fill: pur, color: pur, w: 0pt)
  poly(u, ((375, 82), (340, 14), (410, 14)), fill: pur, color: pur, w: 0pt)
  dot(u, 512, 62, r: 14, color: pur)
  dot(u, 670, 60, r: 27, color: pur)
  // 第 2 行：菱形与方块（红/青）
  mark(u, "diamond", 225, 260, s: 20, color: redc, fill: redc, w: 0pt)
  mark(u, "diamond", 372, 260, s: 19, color: cyanc, fill: cyanc, w: 0pt)
  rect(u, 489, 237, 537, 285, fill: redc, color: redc, w: 0pt)
  rect(u, 645, 234, 695, 286, fill: cyanc, color: cyanc, w: 0pt)
  // 第 3 行：加号与圆
  mark(u, "plus", 225, 455, s: 20, color: grnc, w: 5pt)
  dot(u, 375, 455, r: 28, color: pur)
  mark(u, "plus", 512, 455, s: 16, color: pur, w: 4pt)
  mark(u, "plus", 670, 455, s: 24, color: grnc, w: 6pt)
  // 第 4 行：三角形与方块（红/青）
  poly(u, ((225, 675), (188, 595), (262, 595)), fill: redc, color: redc, w: 0pt)
  poly(u, ((372, 668), (350, 624), (394, 624)), fill: cyanc, color: cyanc, w: 0pt)
  rect(u, 502, 645, 522, 665, fill: redc, color: redc, w: 0pt)
  rect(u, 646, 628, 694, 676, fill: cyanc, color: cyanc, w: 0pt)

  // ============ 下方折线图 ============
  let Y(v) = 1430 - (v - 1) * 125
  let xa = 214
  let xb = 635
  // 左轴与底轴
  line(u, ((98, 800), (98, 1435)), color: ink, w: 1.6pt)
  line(u, ((98, 1435), (730, 1435)), color: ink, w: 1.6pt)
  for v in (1, 2, 3, 4, 5) {
    line(u, ((98, Y(v)), (108, Y(v))), color: ink, w: 1.4pt)
    txt(u, 88, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 46, 1120, [回忆成绩], size: 9.75pt, rot: -90deg)
  txt(u, xa, 1480, [不可分块], size: 11pt)
  txt(u, xb, 1480, [可分块], size: 11pt)

  // 简单（红）
  let simple = ((xa, 2.6), (xb, 4.25))
  line(u, ((xa, Y(2.6)), (xb, Y(4.25))), color: red, w: 1.8pt)
  mark(u, "plus", xa, Y(2.6), s: 8, color: red, w: 2.0pt)
  mark(u, "plus", xb, Y(4.25), s: 8, color: red, w: 2.0pt)
  for e in ((xa, 2.2, 3.15), (xb, 3.15, 5.3)) {
    line(u, ((e.at(0), Y(e.at(1))), (e.at(0), Y(e.at(2)))), color: red, w: 1.6pt)
    line(u, ((e.at(0) - 22, Y(e.at(1))), (e.at(0) + 22, Y(e.at(1)))), color: red, w: 1.6pt)
    line(u, ((e.at(0) - 22, Y(e.at(2))), (e.at(0) + 22, Y(e.at(2)))), color: red, w: 1.6pt)
  }
  // 复杂（青）
  line(u, ((xa, Y(1.62)), (xb, Y(2.5))), color: cyan, w: 1.8pt)
  mark(u, "plus", xa, Y(1.62), s: 8, color: cyan, w: 2.0pt)
  mark(u, "plus", xb, Y(2.5), s: 8, color: cyan, w: 2.0pt)
  for e in ((xa, 1.0, 2.2), (xb, 1.6, 3.35)) {
    line(u, ((e.at(0), Y(e.at(1))), (e.at(0), Y(e.at(2)))), color: cyan, w: 1.6pt)
    line(u, ((e.at(0) - 22, Y(e.at(1))), (e.at(0) + 22, Y(e.at(1)))), color: cyan, w: 1.6pt)
    line(u, ((e.at(0) - 22, Y(e.at(2))), (e.at(0) + 22, Y(e.at(2)))), color: cyan, w: 1.6pt)
  }

  // 图例
  swatch(u, 125, 845, 25, fill: red, color: ink, w: 1.6pt)
  txt(u, 190, 858, [简单], size: 8.5pt, anchor: "west")
  swatch(u, 125, 882, 25, fill: cyan, color: ink, w: 1.6pt)
  txt(u, 190, 895, [复杂], size: 8.5pt, anchor: "west")
})
