// 图 6.4 Cumming-Richards 模型计算的过量放射性铅 Δ206Pb/204Pb
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 966 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 966
#let u = 13cm / W

#context canvas({
  bg(u, W, H)
  frame(u, 90, 20, 920, 830, sw: 1.2pt)
  txt(u, 35, 430, [$Δ^(206)"Pb"$/$""^(204)"Pb"$], size: 14pt, rot: -90deg, weight: "bold")
  txt(u, 545, 900, [ΔT (Myr)], size: 14pt, weight: "bold")
  for (v, y) in ((0, 850), (1, 755), (2, 650), (3, 540), (4, 445), (5, 335), (6, 220), (7, 115), (8, 35)) {
    ln(u, 80, y, 100, y, w: 1pt); txt(u, 68, y, str(v), size: 9.5pt, anchor: "east")
  }
  for (v, x) in ((0, 100), (250, 250), (500, 400), (750, 550), (1000, 700), (1250, 850), (1500, 970)) {
    ln(u, x, 850, x, 838, w: 1pt); txt(u, x, 878, str(v), size: 9.5pt)
  }
  // 数据标记 +
  let crosses = ((60, 858, "东", "阿尔卑斯"), (125, 850, "爱尔兰", ""), (195, 852, "西里西亚", ""), (420, 578, "Sorby Hills", ""),
    (1030, 738, "Pillara", ""), (1440, 802, "Pine Point", ""), (420, 740, "阿巴拉契亚", "谷地"))
  for (x, y, n1, n2) in crosses {
    ln(u, x - 10, y, x + 10, y, c: black, w: 1pt); ln(u, x, y - 9, x, y + 9, c: black, w: 1pt)
    if n2 != "" { lines(u, x + 28, y - 14, (n1, n2), size: 9.5pt, lh: 26, anchor: "west") }
    else { txt(u, x + 28, y, n1, size: 9.5pt, anchor: "west") }
  }
  // 垂直线与标签
  let verts = ((1000, 890, 205, "东南", "密苏里"), (1025, 900, 125, "三州", ""), (1005, 740, 95, "Wagon", "Pass"), (430, 740, 600, "", ""))
  ln(u, 1000, 230, 1000, 740, c: black, w: 2pt)
  ln(u, 1005, 230, 1005, 260, w: 2pt); ln(u, 1025, 125, 1025, 765, c: black, w: 2pt)
  ln(u, 1035, 230, 1035, 900, c: black, w: 1.2pt)
  ln(u, 430, 600, 430, 740, c: black, w: 2pt)
  lines(u, 910, 105, ([上密西西比谷],), size: 9.5pt, lh: 26)
  lines(u, 700, 185, ([东南], [密苏里]), size: 9.5pt, lh: 26)
  txt(u, 1000, 165, [三州], size: 9.5pt)
  lines(u, 1030, 330, ([Wagon], [Pass]), size: 9.5pt, lh: 26)
  lines(u, 1050, 600, ([Pillara],), size: 9.5pt)
  txt(u, 875, 640, [阿巴拉契亚], size: 9.5pt); txt(u, 875, 668, [谷地], size: 9.5pt)
  lines(u, 60, 780, ([东], [阿尔卑斯]), size: 9.5pt, lh: 26, anchor: "west")
  txt(u, 130, 810, [爱尔兰], size: 9.5pt)
  txt(u, 205, 830, [西里西亚], size: 9.5pt)
  lines(u, 450, 535, ([Sorby Hills],), size: 9.5pt)
  txt(u, 1455, 850, [Pine], size: 9.5pt); txt(u, 1455, 874, [Point], size: 9.5pt)
})
