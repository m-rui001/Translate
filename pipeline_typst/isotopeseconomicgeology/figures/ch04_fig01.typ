// 图 4.1 地球各储层的时间与 187Os/188Os 比值
#import "iso_lib.typ": *
#set page(width: 14cm, height: 14cm * 525 / 827, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 827
#let H = 525
#let u = 14cm / W

#context canvas({
  bg(u, W, H)
  frame(u, 100, 15, 690, 435, sw: 1pt)
  txt(u, 40, 460, [$""^(187)"Os"$/$""^(188)"Os"$], size: 12pt, rot: -90deg)
  txt(u, 445, 505, [年龄 (Ga)], size: 12pt)
  for (v, y) in ((0.08, 440), (0.10, 340), (0.12, 240), (0.14, 140), (0.16, 40)) {
    ln(u, 92, y, 108, y, w: 1pt); txt(u, 78, y, [#v], size: 10pt, anchor: "east")
    ln(u, 100, y, 790, y, c: rgb("#dddddd"), w: 0.5pt)
  }
  for (v, x) in ((0, 106), (1, 300), (2, 500), (3, 700)) { ln(u, x, 442, x, 458, w: 1pt); txt(u, x, 482, str(v), size: 11pt) }
  // 原始地幔演化线
  ln(u, 106, 295, 790, 340, c: black, w: 2pt)
  txt(u, 520, 260, [原始地幔], size: 11pt, rot: 6deg, weight: "bold")
  // 大陆地壳箭头
  ln(u, 105, 300, 420, 18, c: black, w: 1.8pt)
  txt(u, 440, 110, [地壳], size: 11pt, weight: "bold")
  txt(u, 120, 38, [CC-IAB 至 ≥ 1.5], size: 10pt)
  // MORB / OIB 黑箱
  rc(u, 106, 70, 24, 130, fill: black, stroke: none)
  rc(u, 106, 205, 24, 90, fill: black, stroke: none)
  txt(u, 170, 130, [MORB], size: 11pt)
  txt(u, 170, 185, [OIB], size: 11pt)
  // 岩石圈地幔阴影区
  let upper = ((106, 295), (300, 318), (500, 335), (790, 340))
  let lower = ((106, 355), (300, 360), (500, 362), (790, 354))
  pg(u, upper + lower.rev(), fill: rgb("#c9c9c9"), stroke: none, sw: 0pt)
  ln(u, 106, 295, 790, 340, c: black, w: 1.8pt)
  ln(u, 106, 355, 790, 354, c: black, w: 1pt)
  ln(u, 106, 348, 790, 347, c: black, w: 1.4pt, dash: "dashed")
  txt(u, 470, 392, [岩石圈地幔], size: 11pt)
  // T_RD 虚线
  ln(u, 620, 190, 620, 445, c: black, w: 1.5pt, dash: "dashed")
  txt(u, 620, 462, [$T_("RD")$], size: 12pt)
})
