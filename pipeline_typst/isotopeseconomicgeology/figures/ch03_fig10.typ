// 图 3.10 全球斑岩铜矿床铜含量概率密度与矿化持续时间的关系
#import "iso_lib.typ": *
#set page(width: 14cm, height: 14cm * 1111 / 944, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 944
#let H = 1111
#let u = 14cm / W

#context canvas({
  bg(u, W, H)
  txt(u, 40, 35, [A], size: 16pt, weight: "bold")
  // 面板 A 概率密度
  ln(u, 100, 230, 900, 230, w: 1pt)
  // 对数正态密度曲线
  let dens = ((110, 228), (140, 224), (170, 215), (200, 195), (230, 155), (260, 110), (290, 70), (320, 48),
    (350, 38), (390, 32), (430, 30), (460, 38), (490, 62), (520, 100), (550, 135), (580, 165), (620, 190),
    (670, 210), (730, 220), (800, 226), (880, 228))
  pg(u, dens + ((880, 230), (110, 230)), fill: rgb("#b8b8b8"), stroke: none, sw: 0pt)
  for i in range(dens.len()-1) { ln(u, dens.at(i).at(0), dens.at(i).at(1), dens.at(i+1).at(0), dens.at(i+1).at(1), w: 1pt) }
  txt(u, 420, 120, [*全球斑岩铜矿床*], size: 16pt, c: white, style: "italic")
  txt(u, 820, 160, [n = 422], size: 14pt, style: "italic")
  for (v, x) in (("0.01", 180), ("0.1", 310), ("1", 440), ("10", 570), ("100", 700), ("1000", 830)) {
    ln(u, x, 230, x, 240, w: 1pt)
    txt(u, x, 260, v, size: 11pt)
  }
  txt(u, 490, 300, [*矿床含铜量 (Mt)*], size: 13pt)
  // 面板 B 散点
  txt(u, 30, 350, [B], size: 16pt, weight: "bold")
  frame(u, 110, 390, 800, 640, sw: 1pt)
  txt(u, 35, 700, [*含铜量 (Mt)*], size: 12pt, rot: -90deg)
  txt(u, 490, 1060, [*成矿事件持续时间 (Ma)*], size: 12pt)
  for (v, y) in ((0, 1030), (20, 925), (40, 820), (60, 715), (80, 610), (100, 505)) {
    ln(u, 102, y, 118, y, w: 1pt); txt(u, 88, y, str(v), size: 10pt, anchor: "east")
    ln(u, 110, y, 910, y, c: rgb("#dddddd"), w: 0.5pt)
  }
  for (v, x) in ((0.0, 120), (0.5, 270), (1.0, 420), (1.5, 565), (2.0, 710), (2.5, 860)) {
    ln(u, x, 1030, x, 1018, w: 1pt); txt(u, x, 1052, [#v], size: 10pt)
  }
  // 回归线 40 Mt/Ma
  ln(u, 120, 1025, 890, 410, c: black, w: 0.8pt, dash: "dashed")
  txt(u, 720, 520, [*40 Mt/Ma*], size: 12pt, rot: -38deg)
  txt(u, 760, 610, [*(R² = 0.91)*], size: 12pt, rot: -38deg)
  // 数据点与水平范围线
  let pts = ((105, 1010, "Bi"), (125, 1020, "BH"), (140, 995, "Co"), (155, 980, "EA"), (215, 992, "BB"), (270, 935, "Bh"),
    (310, 995, "Cha"), (335, 960, "Ju"), (360, 940, "ES"), (380, 950, "RD"), (415, 910, "RD"), (455, 862, "Es"),
    (520, 820, "Chu"), (610, 650, "RB"), (650, 755, "Bt"), (750, 735, "LP"), (720, 475, "ET"))
  for (x, y, lab) in pts {
    dk(u, x, y, 6, fill: black)
    txt(u, x, y - 18, lab, size: 10pt)
  }
  // 水平误差线
  for (x1, x2, y) in ((105, 170, 1015), (140, 230, 992), (270, 340, 935), (380, 430, 950), (580, 730, 680), (650, 820, 755), (700, 820, 735)) {
    ln(u, x1, y, x2, y, c: black, w: 0.8pt)
  }
  // Chu 长误差线
  ln(u, 360, 575, 740, 575, c: black, w: 0.8pt)
})
