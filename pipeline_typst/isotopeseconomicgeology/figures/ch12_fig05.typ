// 图 12.5 Yilgarn 克拉通 Koolyanobbing、Beebyn、Windarling 热液碳酸盐 δ13C-δ18O
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1110 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1110
#let u = 15cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 120; let y0 = 15; let w = 1330; let h = 760
  frame(u, x0, y0, w, h, sw: 1.8pt)
  let fx(v) = x0 + (v + 16) / 20 * w
  let fy(v) = y0 + h - (v - 6) / 22 * h
  for v in range(-16, 5, step: 4) { ln(u, fx(v), y0 + h, fx(v), y0 + h - 14, w: 1.5pt); txt(u, fx(v), y0 + h + 26, str(v), size: 9.5pt) }
  for v in range(8, 29, step: 4) { ln(u, x0, fy(v), x0 + 14, fy(v), w: 1.5pt); txt(u, x0 - 10, fy(v), str(v), size: 9.5pt, anchor: "east") }
  txt(u, x0 - 48, y0 + h/2, [$δ^(18)"O"_("V-SMOW")$ (‰)], size: 10.5pt, rot: -90deg)
  txt(u, x0 + w/2, y0 + h + 58, [$δ^(13)"C"_("PDB")$ (‰)], size: 10.5pt)
  // 灰色趋势带
  let band(pts) = pg(u, pts.map(p => (fx(p.at(0)), fy(p.at(1)))), fill: rgb("#b8b8b8"), stroke: black, sw: 2pt)
  band(((-13.0,25.7),(-12.8,26.2),(-12.0,25.5),(-10.0,24.2),(-8.0,22.8),(-6.0,21.2),(-4.0,19.8),(-2.0,18.5),(0.0,17.5),(1.0,16.5),(2.2,15.0),(2.3,14.0),(1.6,13.5),(0.0,14.0),(-2.0,15.0),(-4.0,16.2),(-6.0,17.6),(-8.0,19.0),(-10.0,21.0),(-12.0,23.4)))
  band(((-9.6,13.8),(-9.4,15.4),(-9.0,15.8),(-8.7,15.3),(-8.8,13.8),(-9.0,12.0),(-9.3,11.6)))
  band(((-7.0,14.8),(-7.2,15.6),(-7.0,16.2),(-6.0,16.4),(-5.0,16.2),(-4.4,15.8),(-5.0,15.2),(-6.0,14.8)))
  band(((-5.6,11.2),(-5.4,10.5),(-4.0,10.0),(-2.0,9.8),(-1.0,10.2),(0.0,11.0),(0.6,12.0),(1.2,12.6),(1.6,12.4),(1.0,11.5),(0.0,10.0),(-1.0,9.2),(-2.0,8.8),(-4.0,8.8),(-5.0,9.2),(-5.6,10.0)))
  // 数据点
  let k(x, y) = el(u, fx(x), fy(y), 11, 11, fill: white, stroke: black, sw: 2pt)
  let b(x, y) = el(u, fx(x), fy(y), 11, 11, fill: rgb("#707070"), stroke: black, sw: 2pt)
  let w(x, y) = el(u, fx(x), fy(y), 11, 11, fill: black, stroke: black)
  k(-8.8, 15.4); k(-7.4, 15.8); k(-6.8, 15.3); k(-6.0, 15.8)
  b(-9.4, 12.8); b(-9.1, 14.0); b(-9.0, 13.2); b(-8.9, 12.5); b(-9.2, 11.8)
  w(-12.8, 25.7); w(-12.4, 24.8); w(-4.0, 17.5); w(0.1, 15.4); w(2.2, 13.3)
  // 方块/菱形
  let sq(x, y) = rc(u, fx(x) - 10, fy(y) - 10, 20, 20, fill: black)
  let dmd(x, y) = pg(u, ((fx(x), fy(y) - 12),(fx(x) + 12, fy(y)),(fx(x), fy(y) + 12),(fx(x) - 12, fy(y))), fill: black)
  let dmo(x, y) = pg(u, ((fx(x), fy(y) - 12),(fx(x) + 12, fy(y)),(fx(x), fy(y) + 12),(fx(x) - 12, fy(y))), fill: white, stroke: black, sw: 2pt)
  sq(-4.0, 16.0)
  for x in (-1.8, -1.6, -1.2, -1.0, -0.8, -0.6, -0.4) { dmd(x, 9.6 + (x + 1.8) * 0.5) }
  for x in (-0.2, 0.0, 0.2, 0.4, 0.6) { dmd(x, 12.2 + (x) * 0.3) }
  for x in (-4.9, -4.6, -3.7, -3.3, -2.8, -2.4) { dmo(x, 9.5 + (x + 4.9) * 0.3) }
  // 虚线框与标注
  rc(u, fx(-10.7), fy(25.0), fx(-8.1) - fx(-10.7), fy(15.4) - fy(25.0), stroke: black, sw: 2pt)
  rc(u, fx(-10.8), fy(16.0), fx(-2.8) - fx(-10.8), fy(12.8) - fy(16.0), stroke: black, sw: 2pt)
  rc(u, fx(-8.2), fy(14.0), fx(-2.4) - fx(-8.2), fy(12.6) - fy(14.0), stroke: black, sw: 2pt)
  rc(u, fx(-8.5), fy(12.8), fx(-3.0) - fx(-8.5), fy(8.2) - fy(12.8), stroke: black, sw: 2pt)
  txt(u, fx(-8.2), fy(12.2), [造山金矿相关碳酸盐脉], size: 8pt, anchor: "west"); txt(u, fx(-8.2), fy(11.3), [(Ridley 1997)], size: 8pt, anchor: "west")
  // 图例（底部横向）
  rc(u, 110, 900, 1280, 190, fill: white, stroke: black, sw: 1.2pt)
  txt(u, 130, 922, [K], size: 8pt); txt(u, 200, 922, [B], size: 8pt); txt(u, 270, 922, [W], size: 8pt)
  el(u, 140, 950, 8, 8, fill: white, stroke: black, sw: 1.4pt)
  el(u, 210, 950, 8, 8, fill: rgb("#707070"), stroke: black, sw: 1.4pt)
  el(u, 280, 950, 8, 8, fill: black, stroke: black)
  txt(u, 310, 950, [铁白云石-菱铁矿-菱镁矿], size: 9pt, anchor: "west")
  pg(u, ((140, 990 - 9),(149, 990),(140, 990 + 9),(131, 990)), fill: white, stroke: black, sw: 1.4pt)
  pg(u, ((210, 990 - 9),(219, 990),(210, 990 + 9),(201, 990)), fill: rgb("#707070"), stroke: black, sw: 1.4pt)
  el(u, 280, 990, 8, 8, fill: black, stroke: black)
  txt(u, 310, 990, [晚期亮晶铁白云石], size: 9pt, anchor: "west")
  rc(u, 132, 1020, 16, 16, fill: black); txt(u, 310, 1028, [晚期亮晶铁方解石], size: 9pt, anchor: "west")
  ln(u, 132, 1060, 180, 1060, w: 1pt, dash: "dashed"); txt(u, 310, 1060, [虚线框：成岩（Dales Gorge）／阶段 1a、1b（Tom Price）／造山金矿脉], size: 8.5pt, anchor: "west")
  // 竖条 Wittenoom 与海水
  rc(u, fx(-1.4), fy(25.5), fx(0.2) - fx(-1.4), fy(15.8) - fy(25.5), fill: rgb("#909090"), stroke: black, sw: 1.5pt)
  for i in range(18) { ln(u, fx(-1.4), fy(25.5) + i * 12, fx(0.2), fy(25.5) + i * 12 - 4, c: rgb("#606060"), w: 0.6pt) }
  txt(u, fx(-0.75), fy(22.5), [Wittenoom], size: 7.5pt); txt(u, fx(-0.75), fy(21.6), [白云石], size: 8pt)
  ln(u, fx(0), fy(25.5), fx(0), fy(6), c: rgb("#3a6ab0"), w: 2pt)
  txt(u, fx(0) + 8, fy(9.5), [太古宙？], size: 8pt, anchor: "west"); txt(u, fx(0) + 8, fy(8.6), [海水], size: 8pt, anchor: "west")
  txt(u, fx(1.9), fy(18.6), [混合], size: 8pt); txt(u, fx(1.9), fy(17.7), [模式], size: 8pt)
  ar(u, fx(1.9), fy(17.5), fx(1.7), fy(16.2), w: 1.5pt)
})
