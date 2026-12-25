// 图 11.19 Selwyn 盆地 Multi Lake 组 5 段 δ34S 黄铁矿地层变化
#import "iso_lib.typ": *
#set page(width: 10cm, height: 10cm * 1080 / 1000, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1000
#let H = 1080
#let u = 10cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 180; let w = 760
  // 上图
  let y0 = 20; let h = 500
  frame(u, x0, y0, w, h, sw: 1.5pt)
  let fx(v) = x0 + (v + 20) / 60 * w
  let fy(v) = y0 + h - (v - 180) / 220 * h
  for v in (-20, 0, 20, 40) { txt(u, fx(v), y0 + h + 26, str(v), size: 9pt) }
  for v in (180, 220, 260, 300, 340, 380) { ln(u, x0, fy(v), x0 + 10, fy(v), w: 1.2pt); txt(u, x0 - 10, fy(v), str(v), size: 9pt, anchor: "east") }
  txt(u, 75, 300, [AM], size: 9pt); txt(u, 75, 435, [USM], size: 9pt); txt(u, 75, 810, [LCM], size: 9pt)
  rc(u, x0, fy(366), w, fy(320) - fy(366), fill: rgb("#f08080"), stroke: none)
  txt(u, 760, fy(342), [矿化带], size: 9pt)
  txt(u, x0 + 30, y0 + 35, [XYC-116 孔], size: 10pt, anchor: "west")
  txt(u, 520, 300, [$R^2 = 0.4883$], size: 9pt, c: rgb("#808080"))
  let h1 = ((30, 205), (35, 215), (38, 220), (36, 228), (28, 250), (24, 270), (33, 285), (27, 297), (24, 305), (30, 310), (22, 330), (28, 335), (26, 345), (20, 360), (18, 370), (28, 368), (30, 372), (10, 385), (12, 390))
  for i in range(h1.len() - 1) { ln(u, fx(h1.at(i).at(0)), fy(h1.at(i).at(1)), fx(h1.at(i+1).at(0)), fy(h1.at(i+1).at(1)), w: 2pt) }
  for (x, y) in h1 { dk(u, fx(x), fy(y), 7, fill: black) }
  // 拟合虚线
  ln(u, fx(12), fy(386), fx(38), fy(224), w: 1.5pt, dash: "dotted")
  // 下图
  let y1 = 610; let h2 = 380
  frame(u, x0, y1, w, h2, sw: 1.5pt)
  let fy2(v) = y1 + h2 - (v - 260) / 120 * h2
  for v in (-20, 0, 20, 40) { txt(u, fx(v), y1 + h2 + 26, str(v), size: 9pt) }
  for v in (280, 320, 360) { ln(u, x0, fy2(v), x0 + 10, fy2(v), w: 1.2pt); txt(u, x0 - 10, fy2(v), str(v), size: 9pt, anchor: "east") }
  rc(u, x0, fy2(300), w, fy2(270) - fy2(300), fill: rgb("#a8d8a8"), stroke: black, sw: 1pt)
  txt(u, 230, fy2(284), [CCM], size: 9pt); txt(u, 230, fy2(320), [PSM], size: 9pt)
  txt(u, x0 + 440, y1 + 35, [XYC-167 孔], size: 10pt, anchor: "west")
  txt(u, 500, y1 + 150, [$R^2 = 0.5714$], size: 9pt, c: rgb("#808080"))
  let h2p = ((-4, 282), (-5, 281), (-6, 294), (-7, 304), (-8, 311), (-6, 315), (-8, 335), (-9, 341), (-8, 349), (-17, 361), (-16, 363))
  for i in range(h2p.len() - 1) { ln(u, fx(h2p.at(i).at(0)), fy2(h2p.at(i).at(1)), fx(h2p.at(i+1).at(0)), fy2(h2p.at(i+1).at(1)), w: 2pt) }
  for (x, y) in h2p { dk(u, fx(x), fy2(y), 7, fill: black) }
  ln(u, fx(-16), fy2(360), fx(-5), fy2(285), w: 1.5pt, dash: "dotted")
  txt(u, x0 + w/2, 1062, [$δ^(34)"S"_("pyrite")$ (‰)], size: 11pt)
})
