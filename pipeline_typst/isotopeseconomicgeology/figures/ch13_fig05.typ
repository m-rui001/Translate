// 图 13.5 铁氧化物 δ56Fe-δ18O 与成矿/改造过程（含图例表）
#import "iso_lib.typ": *
#set page(width: 12cm, height: 12cm * 1120 / 1058, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")
#let W = 1058
#let H = 1120
#let u = 12cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 160; let y0 = 15; let w = 740; let h = 730
  frame(u, x0, y0, w, h, sw: 2pt)
  let fx(v) = x0 + (v + 2.5) / 3.5 * w
  let fy(v) = y0 + h - (v + 4) / 16 * h
  for v in (-2, -1, 0, 1) { ln(u, fx(v), y0 + h, fx(v), y0 + h - 12, w: 1.8pt); txt(u, fx(v), y0 + h + 40, str(v), size: 22pt) }
  for v in (-4, 0, 4, 8, 12) { ln(u, x0, fy(v), x0 + 12, fy(v), w: 1.8pt); txt(u, x0 - 14, fy(v), str(v), size: 22pt, anchor: "east") }
  txt(u, 55, y0 + h/2, [δ¹⁸O（赤铁矿，水）], size: 22pt, rot: -90deg)
  txt(u, x0 + w/2, y0 + h + 95, [赤铁矿 δ⁵⁶Fe], size: 26pt)
  // 说明框
  rc(u, 730, 15, 315, 290, fill: rgb("#c8c8c8"), stroke: black, sw: 1.5pt)
  txt(u, 750, 32, [(0) 施肥海水], size: 18pt, anchor: "west")
  txt(u, 750, 68, [(1) 微生物氧化], size: 18pt, anchor: "west")
  txt(u, 750, 104, [(2) 非平衡], size: 18pt, anchor: "west"); txt(u, 750, 126, [成岩 @ 99–173°C], size: 18pt, anchor: "west")
  txt(u, 750, 162, [(3) 溶解/重结晶], size: 18pt, anchor: "west"); txt(u, 750, 184, [（晚期或后], size: 18pt, anchor: "west"); txt(u, 750, 206, [成岩流体流动）], size: 18pt, anchor: "west")
  txt(u, 750, 242, [(4) 风化 @ 25°C], size: 18pt, anchor: "west")
  // 数据点
  let sqO(x, y, s: 17) = rc(u, fx(x) - s/2, fy(y) - s/2, s, s, fill: white, stroke: black, sw: 2pt)
  let sqG(x, y) = rc(u, fx(x) - 14, fy(y) - 14, 28, 28, fill: rgb("#707070"), stroke: black, sw: 2pt)
  let dmG(x, y) = pg(u, ((fx(x), fy(y) - 16),(fx(x) + 16, fy(y)),(fx(x), fy(y) + 16),(fx(x) - 16, fy(y))), fill: rgb("#707070"), stroke: black, sw: 2pt)
  let circO(x, y) = el(u, fx(x), fy(y), 11, 11, fill: white, stroke: black, sw: 2pt)
  let triD(x, y) = pg(u, ((fx(x), fy(y) - 14),(fx(x) + 13, fy(y) + 11),(fx(x) - 13, fy(y) + 11)), fill: white, stroke: black, sw: 2pt)
  let triDd(x, y) = pg(u, ((fx(x), fy(y) + 14),(fx(x) + 13, fy(y) - 11),(fx(x) - 13, fy(y) - 11)), fill: white, stroke: black, sw: 2pt)
  let plusB(x, y) = { rc(u, fx(x) - 17, fy(y) - 12, 34, 24, fill: rgb("#707070"), stroke: black, sw: 2pt); ln(u, fx(x) - 17, fy(y), fx(x) + 17, fy(y), w: 7pt); ln(u, fx(x), fy(y) - 12, fx(x), fy(y) + 12, w: 7pt) }
  // C-6
  ln(u, fx(-1.82), fy(1.0), fx(-1.82), fy(5.5), w: 2pt); dmG(-1.82, 1.4); circO(-1.82, 3.0); sqO(-1.82, 5.5)
  txt(u, fx(-1.82) - 80, fy(0.2), [C-6], size: 22pt, anchor: "west")
  ar(u, fx(-1.9), fy(-0.4), fx(-1.8), fy(1.4), w: 2pt, dash: "dashed"); txt(u, fx(-2.1), fy(1.6), [(2)], size: 22pt)
  ln(u, fx(-1.5), fy(0.0), fx(-0.6), fy(0.0), w: 2pt, dash: "dotted"); txt(u, fx(-1.0), fy(0.4), [(1)], size: 22pt)
  // C-11
  ln(u, fx(-0.85), fy(3.3), fx(-0.85), fy(4.0), w: 2pt); dmG(-0.85, 3.4); triDd(-0.85, 4.0)
  txt(u, fx(-0.85) - 10, fy(2.6), [C-11\*], size: 22pt, anchor: "east")
  // C-14
  ln(u, fx(-0.45), fy(-4), fx(-0.45), fy(12), w: 2pt, dash: "dashed"); sqO(-0.45, 8.8); circO(-0.45, 6.3); sqG(-0.45, 4.8)
  txt(u, fx(-0.45) + 55, fy(3.8), [C-14], size: 22pt, anchor: "west")
  ln(u, fx(0.0), fy(-4), fx(0.0), fy(12), w: 2pt, dash: "dashed")
  // H-14, H-15, C-19
  ln(u, fx(-0.1), fy(-3.4), fx(-0.1), fy(4.0), w: 2pt); triD(-0.1, 4.0); sqO(-0.1, 1.8); circO(-0.1, -0.5); triDd(-0.1, -1.5); plusB(-0.1, -2.8)
  txt(u, fx(-0.1) - 30, fy(-3.2), [H-14,H-15,C-19], size: 22pt, anchor: "east")
  // H-17 柱
  rc(u, fx(0.72), fy(0), fx(0.8) - fx(0.72), fy(-4) - fy(0), fill: rgb("#606060"), stroke: black, sw: 2pt)
  txt(u, fx(0.86), fy(0), [H-17\*], size: 22pt)
  for (x, y, c) in ((0.45, 0.5, (3)), (0.75, -1.2, (4))) {}
  txt(u, fx(0.1), fy(0.4), [(3)], size: 22pt); txt(u, fx(0.52), fy(0.5), [(4)], size: 22pt)
  for (x, y) in ((0.5,0.2),(0.6,-0.5),(0.75,-1.5)) { ar(u, fx(0.45), fy(1.0), fx(x), fy(y), w: 2pt) }
  ar(u, fx(-0.1), fy(-2.2), fx(0.62), fy(-2.2), w: 2pt)
  // 下方图例框
  rc(u, 5, 590, 1048, 480, stroke: black, sw: 2pt)
  ln(u, 730, 590, 730, 1070, w: 2pt)
  // 左列标识
  rc(u, 28, 660, 34, 75, fill: rgb("#606060"), stroke: black, sw: 2pt)
  txt(u, 100, 700, [H17\*], size: 20pt)
  // 文字
  rc(u, 30, 742, 28, 28, fill: rgb("#707070"), stroke: black, sw: 2pt); txt(u, 75, 756, [C14], size: 20pt)
  dmG(48, 820); txt(u, 75, 805, [C6,C11], size: 20pt)
  plusB(45, 900); txt(u, 75, 880, [H14, H15], size: 20pt); txt(u, 100, 920, [C19], size: 20pt)
  txt(u, 230, 640, [燧石-针铁矿-赤铁矿 BIF (51 wt.% Fe)], size: 21pt)
  txt(u, 230, 675, [（继燧石-(白云石)-赤铁矿 BIF 之后）], size: 21pt)
  txt(u, 230, 710, [（\*假定 δ¹⁸O < 0，无数据）], size: 20pt)
  txt(u, 230, 755, [燧石-赤铁矿 BIF (46 wt.% Fe)], size: 21pt)
  txt(u, 230, 810, [白云石-燧石-赤铁矿 BIF (43–44 wt.% Fe)], size: 21pt)
  txt(u, 230, 845, [（\*C-11：燧石-赤铁矿温度计：99°C）], size: 20pt)
  txt(u, 230, 900, [纹层状赤铁矿“泥” (66 wt.% Fe)], size: 21pt)
  txt(u, 230, 935, [（重结晶赤铁矿矿石）], size: 21pt)
  // 右列
  txt(u, 760, 650, [计算值], size: 25pt); txt(u, 760, 688, [$δ^(18)"O"_("water")$], size: 25pt)
  rc(u, 990, 690, 40, 40, stroke: black, sw: 2pt, dash: "dotted"); txt(u, 1000, 760, [@ 25 °C\*], size: 20pt)
  let tl(x, y) = pg(u, ((x, y - 10),(x + 10, y + 8),(x - 10, y + 8)), fill: white, stroke: black, sw: 2pt)
  let cl(x, y) = el(u, x, y, 9, 9, fill: white, stroke: black, sw: 2pt)
  let sl(x, y) = rc(u, x - 9, y - 9, 18, 18, fill: white, stroke: black, sw: 2pt)
  let vl(x, y) = pg(u, ((x, y + 10),(x + 10, y - 8),(x - 10, y - 8)), fill: white, stroke: black, sw: 2pt)
  tl(770, 780); txt(u, 795, 780, [@ 250 °C], size: 21pt, anchor: "west")
  cl(770, 820); txt(u, 795, 820, [@ 173 °C], size: 21pt, anchor: "west")
  sl(770, 860); txt(u, 795, 860, [@ 118 °C], size: 21pt, anchor: "west")
  vl(770, 900); txt(u, 795, 900, [@ 99 °C], size: 21pt, anchor: "west")
})
