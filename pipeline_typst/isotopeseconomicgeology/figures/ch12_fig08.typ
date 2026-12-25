// 图 12.8 Serra Norte 与 Tom Price 南脊石英/流体 δ18O-δD 及水类型
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 830 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 830
#let u = 15cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 115; let y0 = 15; let w = 1330; let h = 700
  frame(u, x0, y0, w, h, sw: 1.4pt)
  let fx(v) = x0 + (v + 10) / 30 * w
  let fy(v) = y0 + h - (v + 120) / 140 * h
  for v in range(-10, 21, step: 5) {
    ln(u, fx(v), y0 + h, fx(v), y0 + h - 11, w: 1.2pt)
    txt(u, fx(v), y0 + h + 26, str(v), size: 9.5pt)
  }
  for v in range(-120, 21, step: 20) {
    ln(u, x0, fy(v), x0 + 11, fy(v), w: 1.2pt)
    txt(u, x0 - 10, fy(v), str(v), size: 9.5pt, anchor: "east")
  }
  txt(u, x0 - 48, y0 + h / 2, [$δ "D"_("fluid")$ (‰)], size: 10.5pt, rot: -90deg)
  txt(u, x0 + w / 2, y0 + h + 60, [$δ^(18)"O"_("fluid")$ (‰)], size: 10.5pt)
  // 大气降水线
  ln(u, fx(-10), fy(-70), fx(-4.0), fy(20), w: 2.5pt)
  txt(u, 320, 185, [大气降水线], size: 10pt, rot: 62deg)
  // 参考框
  rc(u, fx(0), fy(5), fx(0.9) - fx(0), fy(-5) - fy(5), fill: rgb("#b0b0b0"), stroke: black, sw: 1.2pt)
  txt(u, fx(0.45), fy(10), [标准平均大洋水], size: 8.5pt)
  rc(u, fx(3.7), fy(-18), fx(20) - fx(3.7), fy(-20) - fy(-18), stroke: black, sw: 1.2pt)
  txt(u, 1150, 250, [变质水], size: 9.5pt)
  rc(u, fx(5.2), fy(-40), fx(9.2) - fx(5.2), fy(-80) - fy(-40), stroke: black, sw: 1.2pt)
  txt(u, fx(7.2), fy(-60), [岩浆水], size: 9.5pt)
  // 数据点
  let sq(x, y) = rc(u, fx(x) - 9, fy(y) - 9, 18, 18, fill: rgb("#7a5ab0"), stroke: black, sw: 1.2pt)
  let triu(x, y, fill) = pg(u, ((fx(x), fy(y) - 10),(fx(x) + 10, fy(y) + 7),(fx(x) - 10, fy(y) + 7)), fill: fill, stroke: black, sw: 1.2pt)
  sq(0.2, -32); sq(2.7, -67); sq(2.8, -57); sq(2.9, -51); sq(3.1, -48); sq(3.2, -85); sq(3.3, -47); sq(3.4, -50); sq(3.6, -45); sq(3.8, -32); sq(3.9, -49); sq(4.3, -50); sq(4.8, -50)
  triu(3.3, -9, white); triu(3.3, -42, white); triu(6.5, -4, rgb("#3a6ab0")); triu(6.7, -17, white); triu(6.7, -43, rgb("#3a6ab0"))
  triu(7.0, -53, white); triu(7.9, -31, white); triu(8.1, -26, white); triu(8.1, -17, white); triu(8.1, -41, white); triu(8.4, -42, white); triu(8.1, -100, white)
  // 图例（右侧空白区）
  let lx = 1060; let ly = 380
  txt(u, lx, ly, [Serra Norte 卡拉加斯], size: 9.5pt, anchor: "west")
  let triu2(x, y, fill) = pg(u, ((x, y - 10),(x + 10, y + 7),(x - 10, y + 7)), fill: fill, stroke: black, sw: 1.2pt)
  triu2(lx + 12, ly + 38, white); txt(u, lx + 34, ly + 38, [V1a 石英脉], size: 9pt, anchor: "west")
  triu2(lx + 12, ly + 72, white); txt(u, lx + 34, ly + 72, [V2b 石英脉], size: 9pt, anchor: "west")
  triu2(lx + 12, ly + 106, rgb("#3a6ab0")); txt(u, lx + 34, ly + 106, [V3 石英脉], size: 9pt, anchor: "west")
  txt(u, lx, ly + 150, [Tom Price — 南脊], size: 9.5pt, anchor: "west")
  rc(u, lx, ly + 174, 18, 18, fill: rgb("#7a5ab0"), stroke: black, sw: 1.2pt); txt(u, lx + 34, ly + 184, [石英脉], size: 9pt, anchor: "west")
})
