// 图 4.4 Ruby Creek 矿床 Re-Os 等时线
#import "iso_lib.typ": *
#set page(width: 14cm, height: 14cm * 883 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 883
#let u = 14cm / W

#context canvas({
  bg(u, W, H)
  frame(u, 120, 35, 850, 700, sw: 1pt)
  txt(u, 50, 390, [$""^(187)"Os"$/$""^(188)"Os"$], size: 13pt, rot: -90deg, weight: "bold")
  txt(u, 545, 805, [$""^(187)"Re"$/$""^(188)"Os"$], size: 13pt, weight: "bold")
  for (v, x) in ((0, 130), (20, 300), (40, 480), (60, 650), (80, 830), (100, 960)) {
    ln(u, x, 735, x, 720, w: 1pt); txt(u, x, 762, str(v), size: 10pt)
  }
  for (v, y) in ((0, 700), (1, 600), (2, 500), (3, 400), (4, 300), (5, 200), (6, 100), (7, 50)) {
    ln(u, 110, y, 128, y, w: 1pt); txt(u, 98, y, str(v), size: 10pt, anchor: "east")
  }
  // 回归线
  ln(u, 130, 700, 960, 110, c: black, w: 1.2pt)
  // 数据点（pyrite 黑、chalcopyrite 空心、bornite 斜线；示意）
  let pts = ((6, 0.35), (12, 0.55), (18, 0.72), (25, 0.92), (32, 1.1), (42, 1.35), (55, 1.62), (62, 1.8), (70, 2.0), (75, 2.15),
    (8, 0.3), (14, 0.6), (22, 0.9), (30, 1.05), (38, 1.25), (48, 1.5), (58, 1.75), (66, 1.9), (72, 2.1), (80, 2.3), (20, 0.8), (45, 1.42), (64, 1.85))
  for (i, (x, v)) in pts.enumerate() {
    let px = 130 + x / 100 * 830; let py = 700 - v / 7 * 650
    if calc.rem(i, 3) == 0 { dk(u, px, py, 7, fill: white, stroke: black, sw: 1.5pt) }
    else if calc.rem(i, 3) == 1 { dk(u, px, py, 8, fill: black) }
    else { dk(u, px, py, 8, fill: rgb("#999999"), stroke: black, sw: 1pt) }
  }
  // 拟合框
  rc(u, 720, 130, 320, 170, fill: white, stroke: black, sw: 1pt, radius: 14pt)
  lines(u, 880, 160, ([Age = 101.4 ± 1.6 Ma], [Initial $""^(187)"Os"$/$""^(188)"Os"$ = 0.201 ± 0.014], [MSWD = 4.2], [(n = 12)]), size: 11pt, lh: 28)
  // 图例
  rc(u, 145, 405, 270, 160, fill: white, stroke: black, sw: 1pt)
  dk(u, 180, 440, 8, fill: black); txt(u, 215, 440, [黄铁矿], size: 10pt, anchor: "west")
  dk(u, 180, 480, 8, fill: white, stroke: black, sw: 1.5pt); txt(u, 215, 480, [黄铜矿], size: 10pt, anchor: "west")
  dk(u, 180, 520, 8, fill: rgb("#999999"), stroke: black, sw: 1pt); txt(u, 215, 520, [斑铜矿], size: 10pt, anchor: "west")
  // 标注线
  ln(u, 380, 690, 620, 430, c: rgb("#555555"), w: 0.8pt, dash: "dashed")
  txt(u, 620, 390, [黄铁矿 + 黄铜矿], size: 9pt, anchor: "west")
})
