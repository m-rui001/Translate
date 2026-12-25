// 图 7.1 Lu-Hf 同位素体系原理：(a) Hf 同位素比值，(b) εHf 随时间演化
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 1383 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 1383
#let u = 13cm / W

#let zircon(x, y, s: 26) = {
  pg(u, ((x, y - s), (x + s*0.55, y - s*0.55), (x + s*0.55, y + s*0.55), (x, y + s), (x - s*0.55, y + s*0.55), (x - s*0.55, y - s*0.55)),
    fill: rgb("#d8d67a"), stroke: black, sw: 1pt)
  pg(u, ((x, y - s*0.6), (x + s*0.28, y), (x, y + s*0.6), (x - s*0.28, y)), fill: rgb("#b5b35a"), stroke: black, sw: 0.8pt)
}

#context canvas({
  bg(u, W, H)
  // (a)
  txt(u, 45, 250, [$""^(176)"Hf"$/$""^(177)"Hf"$], size: 13pt, rot: -90deg, weight: "bold")
  txt(u, 600, 700, [年龄 (Ma)], size: 15pt, weight: "bold")
  txt(u, 1000, 45, [a], size: 18pt, weight: "bold")
  ln(u, 170, 30, 170, 620, w: 1.2pt); ln(u, 170, 620, 1040, 620, w: 1.2pt)
  // 亏损地幔线
  ln(u, 170, 35, 1040, 620, c: black, w: 1.5pt, dash: "dashed")
  txt(u, 210, 65, [亏损地幔], size: 12pt, rot: 32deg)
  // CHUR 红线
  ln(u, 170, 120, 1040, 620, c: rgb("#d63a3a"), w: 2pt)
  txt(u, 205, 120, [CHUR], size: 12pt, c: rgb("#d63a3a"))
  // 水平线与锆石
  ln(u, 170, 310, 620, 310, c: black, w: 2pt)
  ln(u, 170, 318, 620, 318, c: black, w: 0.8pt)
  zircon(430, 285)
  txt(u, 300, 345, [Lu/Hf = 0], size: 10pt, c: gray)
  // 演化线
  ln(u, 430, 310, 760, 380, c: black, w: 1.5pt, dash: "dash-dotted")
  ln(u, 430, 310, 1040, 620, c: black, w: 1.2pt, dash: "dashed")
  // 竖直虚线
  for (x, name) in ((430, "zircon crystallisation age"), (760, "TDM"), (850, "T2DM")) {
    ln(u, x, 310, x, 620, c: black, w: 1.2pt, dash: "dotted")
    txt(u, x, 645, name, size: 10pt)
  }
  lines(u, 760, 670, ([（单阶段）模式年龄],), size: 10pt, lh: 17)
  lines(u, 880, 670, ([（两阶段）模式年龄],), size: 10pt, lh: 17)
  // 坐标轴刻度
  txt(u, 165, 645, [0], size: 10pt); txt(u, 1010, 645, [4000], size: 10pt)
  // 左侧标记
  txt(u, 150, 42, [$(""^176 "Hf/"^177 "Hf")_("DM,0")$], size: 10pt, anchor: "east")
  txt(u, 150, 118, [$(""^176 "Hf/"^177 "Hf")_("CHUR,0")$], size: 10pt, anchor: "east")
  txt(u, 150, 285, [$(""^176 "Hf/"^177 "Hf")_("zrn,0")$], size: 10pt, anchor: "east")
  txt(u, 150, 315, [$(""^176 "Hf/"^177 "Hf")_("zrn,t")$], size: 10pt, anchor: "east")
  // 右下箭头
  ar(u, 990, 490, 880, 565, c: black, w: 1.2pt)
  txt(u, 900, 530, [地壳演化], size: 9pt, rot: -25deg)
  // (b)
  txt(u, 70, 900, [εHf], size: 14pt, weight: "bold")
  txt(u, 600, 1330, [年龄 (Ma)], size: 15pt, weight: "bold")
  txt(u, 1000, 720, [b], size: 18pt, weight: "bold")
  ln(u, 170, 750, 170, 1300, w: 1.2pt); ln(u, 170, 1300, 1040, 1300, w: 1.2pt)
  ln(u, 170, 1010, 1040, 1010, c: rgb("#d63a3a"), w: 2pt)
  txt(u, 185, 985, [CHUR], size: 12pt, c: rgb("#d63a3a"))
  ln(u, 170, 960, 1040, 1300, c: black, w: 1.5pt, dash: "dashed")
  txt(u, 235, 780, [亏损地幔], size: 12pt, rot: 24deg)
  ln(u, 170, 1300, 620, 900, c: black, w: 2pt)
  ln(u, 620, 900, 760, 880, c: black, w: 1.5pt)
  ln(u, 620, 900, 1040, 1010, c: black, w: 1.2pt, dash: "dashed")
  zircon(430, 1075)
  txt(u, 400, 1030, [εHf_i], size: 13pt)
  for (x, name) in ((430, "zircon crystallisation age"), (760, "TDM"), (850, "T2DM")) {
    ln(u, x, 870, x, 1300, c: black, w: 1.2pt, dash: "dotted")
    txt(u, x, 1325, name, size: 10pt)
  }
  lines(u, 880, 1350, ([（单阶段）模式年龄],), size: 10pt, lh: 17)
  lines(u, 985, 1350, ([（两阶段）模式年龄],), size: 10pt, lh: 17)
  txt(u, 165, 1325, [0], size: 10pt); txt(u, 1000, 1325, [4000], size: 10pt)
  ar(u, 990, 1160, 880, 1240, c: black, w: 1.2pt)
  txt(u, 900, 1205, [地壳演化], size: 9pt, rot: -22deg)
})
