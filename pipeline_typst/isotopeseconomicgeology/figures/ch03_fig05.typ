// 图 3.5 LA-ICPMS/SIMS 与 CA-ID-TIMS 锆石 U-Pb 定年典型不确定度
#import "iso_lib.typ": *
#set page(width: 12cm, height: 12cm * 2200 / 989, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 989
#let H = 2200
#let u = 12cm / W

#let band(pts_hi, pts_lo, fill) = {
  let pts = pts_hi + pts_lo.rev()
  pg(u, pts, fill: fill, stroke: none, sw: 0pt)
}
#let logx(v, x0) = x0 + (calc.log(v) + 0.05) * 170

#context canvas({
  bg(u, W, H)
  // 图例
  rc(u, 150, 30, 640, 190, fill: white, stroke: black, sw: 0.8pt)
  rc(u, 520, 55, 55, 25, fill: rgb("#e86a5a"), stroke: none); txt(u, 590, 67, [$""^(206)"Pb"$/$""^(238)"U"$], size: 8pt, anchor: "west")
  rc(u, 520, 95, 55, 25, fill: rgb("#4aa3d8"), stroke: none); txt(u, 590, 107, [$""^(207)"Pb"$/$""^(235)"U"$], size: 8pt, anchor: "west")
  rc(u, 520, 135, 55, 25, fill: rgb("#bcbcbc"), stroke: none); txt(u, 590, 147, [$""^(207)"Pb"$/$""^(206)"Pb"$], size: 8pt, anchor: "west")
  rc(u, 520, 175, 55, 25, fill: rgb("#444444"), stroke: none); txt(u, 590, 187, [加权平均], size: 8pt, anchor: "west")
  lines(u, 300, 55, ([单次], [测点/颗粒]), size: 8pt, lh: 18, anchor: "east")
  lines(u, 300, 135, ([年龄总体], [测点/颗粒年龄]), size: 8pt, lh: 18, anchor: "east")
  // 面板 A/B 框
  frame(u, 100, 285, 850, 860, sw: 1pt)
  frame(u, 100, 1225, 850, 860, sw: 1pt)
  txt(u, 130, 340, [A · LA-ICPMS / SIMS], size: 14pt, weight: "bold")
  txt(u, 130, 1280, [B · CA-ID-TIMS], size: 14pt, weight: "bold")
  txt(u, 45, 720, [锆石典型 2σ 不确定度 (Ma)], size: 9pt, rot: -90deg)
  txt(u, 45, 1660, [锆石典型 2σ 不确定度 (Ma)], size: 9pt, rot: -90deg)
  txt(u, 525, 2140, [年龄 (Ma)], size: 11pt)
  // 对数刻度与网格
  for (i, v) in (1, 10, 100, 1000).enumerate() {
    let x = 150 + i * 250
    for y in (285, 1225) {
      ln(u, x, y, x, y + 860, c: rgb("#bbbbbb"), w: 0.5pt, dash: "dashed")
      txt(u, x, y + 880, [#v], size: 8pt)
    }
  }
  for (y0, vals) in ((285, ("100", "10", "1", "0.1", "0.01")), (1225, ("100", "10", "1", "0.1", "0.01", "0.001"))) {
    for (i, v) in vals.enumerate() { txt(u, 82, y0 + 60 + i * 190, v, size: 8pt, anchor: "east") }
  }
  // A 面板带状区
  band(((160, 860), (300, 760), (500, 640), (700, 540), (930, 400)),
       ((160, 1020), (300, 950), (500, 830), (700, 700), (930, 530)), rgb("#8ec5e8"))
  band(((160, 1010), (300, 940), (500, 850), (700, 720), (930, 540)),
       ((160, 1080), (300, 1020), (500, 920), (700, 800), (930, 640)), rgb("#f29a8e"))
  band(((400, 360), (500, 400), (650, 500), (800, 620), (930, 720)),
       ((360, 520), (480, 600), (650, 680), (800, 760), (930, 850)), rgb("#bdbdbd"))
  band(((160, 1080), (300, 1020), (500, 950), (700, 870), (930, 760)),
       ((160, 1120), (300, 1090), (500, 1040), (700, 980), (930, 880)), rgb("#444444"))
  // B 面板带状区
  band(((160, 1600), (350, 1540), (550, 1510), (750, 1450), (930, 1440)),
       ((160, 1760), (350, 1680), (550, 1620), (750, 1580), (930, 1540)), rgb("#8ec5e8"))
  band(((160, 1660), (350, 1640), (550, 1620), (750, 1540), (930, 1450)),
       ((160, 1740), (350, 1720), (550, 1700), (750, 1650), (930, 1600)), rgb("#f29a8e"))
  band(((300, 1225), (500, 1320), (700, 1460), (850, 1580), (930, 1680)),
       ((220, 1300), (420, 1400), (650, 1540), (820, 1650), (930, 1740)), rgb("#bdbdbd"))
  band(((160, 1930), (350, 1900), (550, 1820), (750, 1730), (930, 1650)),
       ((160, 2010), (350, 1970), (550, 1900), (750, 1830), (930, 1750)), rgb("#444444"))
})
