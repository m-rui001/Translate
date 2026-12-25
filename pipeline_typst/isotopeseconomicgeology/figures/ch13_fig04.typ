// 图 13.4 铁氧化物 δ56Fe 与 δ18O 及成矿/改造过程
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 1004 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 1004
#let u = 13cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 130; let y0 = 15; let w = 880; let h = 580
  frame(u, x0, y0, w, h, sw: 2pt)
  let fx(v) = x0 + (v + 2.5) / 4.0 * w
  let fy(v) = y0 + h - (v + 4.5) / 17 * h
  for v in (-2, -1, 0, 1) { ln(u, fx(v), y0 + h, fx(v), y0 + h - 12, w: 1.8pt); txt(u, fx(v), y0 + h + 32, str(v), size: 20pt) }
  for v in (-4, 0, 4, 8, 12) { ln(u, x0, fy(v), x0 + 12, fy(v), w: 1.8pt); txt(u, x0 - 14, fy(v), str(v), size: 20pt, anchor: "east") }
  txt(u, 45, y0 + h/2, [δ¹⁸O（赤铁矿，水）], size: 22pt, rot: -90deg)
  txt(u, x0 + w/2, y0 + h + 90, [赤铁矿 δ⁵⁶Fe], size: 24pt)
  // 灰色说明框
  rc(u, 800, 15, 235, 240, fill: rgb("#d0d0d0"), stroke: black, sw: 1.5pt)
  txt(u, 812, 28, [(0) 施肥海水], size: 14pt, anchor: "west")
  txt(u, 812, 75, [(1) 微生物氧化], size: 14pt, anchor: "west")
  txt(u, 812, 122, [(2) 非平衡], size: 14pt, anchor: "west"); txt(u, 812, 142, [成岩 @ 99–173°C], size: 14pt, anchor: "west")
  txt(u, 812, 190, [(3) 溶解/重结晶], size: 14pt, anchor: "west"); txt(u, 812, 210, [（晚期或后], size: 14pt, anchor: "west"); txt(u, 812, 230, [成岩流体流动）], size: 14pt, anchor: "west")
  // 数据点与竖线
  let sqO(x, y, s) = rc(u, fx(x) - s/2, fy(y) - s/2, s, s, fill: white, stroke: black, sw: 2pt)
  let dmG(x, y) = pg(u, ((fx(x), fy(y) - 14),(fx(x) + 14, fy(y)),(fx(x), fy(y) + 14),(fx(x) - 14, fy(y))), fill: rgb("#606060"), stroke: black, sw: 1.5pt)
  let circO(x, y) = el(u, fx(x), fy(y), 10, 10, fill: white, stroke: black, sw: 2pt)
  let triO(x, y) = pg(u, ((fx(x), fy(y) - 12),(fx(x) + 11, fy(y) + 9),(fx(x) - 11, fy(y) + 9)), fill: white, stroke: black, sw: 2pt)
  let plusB(x, y) = { rc(u, fx(x) - 16, fy(y) - 12, 32, 24, fill: rgb("#707070"), stroke: black, sw: 2pt); ln(u, fx(x) - 16, fy(y), fx(x) + 16, fy(y), w: 6pt); ln(u, fx(x), fy(y) - 12, fx(x), fy(y) + 12, w: 6pt) }
  // C-6
  ln(u, fx(-1.82), fy(2.0), fx(-1.82), fy(5.6), w: 2pt); dmG(-1.82, 1.0); circO(-1.82, 3.0); sqO(-1.82, 5.6, 16)
  txt(u, fx(-1.82) - 50, fy(-0.2), [C-6], size: 20pt)
  // C-11
  ln(u, fx(-0.85), fy(3.3), fx(-0.85), fy(4.0), w: 2pt); dmG(-0.85, 3.4); triO(-0.85, 4.0)
  txt(u, fx(-0.85) - 45, fy(2.2), [C-11\*], size: 20pt)
  // C-14
  ln(u, fx(-0.45), fy(-4), fx(-0.45), fy(12), w: 2pt, dash: "dashed")
  sqO(-0.45, 8.8, 16); circO(-0.45, 6.3); rc(u, fx(-0.45) - 14, fy(4.8) - 14, 28, 28, fill: rgb("#707070"), stroke: black, sw: 2pt)
  txt(u, fx(-0.45) - 35, fy(3.6), [C-14], size: 20pt)
  // H-14/H-15/C-19
  ln(u, fx(-0.1), fy(-3.2), fx(-0.1), fy(4.0), w: 2pt); triO(-0.1, 4.0); sqO(-0.1, 1.5, 16); circO(-0.1, -0.5); triO(-0.1, -1.5); plusB(-0.1, -2.4)
  txt(u, fx(-0.1) - 120, fy(-3.0), [H-14,H-15,C-19], size: 18pt)
  // H-17 竖条
  ln(u, fx(0.0), fy(-3), fx(0.0), fy(12), w: 2pt, dash: "dashed")
  rc(u, fx(0.72), fy(0), fx(0.78) - fx(0.72), fy(-4) - fy(0), fill: rgb("#606060"), stroke: black, sw: 1.5pt)
  txt(u, fx(0.82), fy(0.5), [H-17\*], size: 20pt)
  // 过程箭头与标签
  ar(u, fx(-1.7), fy(2.0), fx(-1.7), fy(4.7), w: 2pt, dash: "dashed")
  txt(u, fx(-1.8), fy(3.0), [(2)], size: 20pt)
  ln(u, fx(-1.7), fy(0.0), fx(-0.6), fy(0.0), w: 2pt, dash: "dotted")
  txt(u, fx(-1.2), fy(0.5), [(1)], size: 20pt)
  ar(u, fx(-0.5), fy(8.0), fx(-0.3), fy(10.5), w: 2pt)
  txt(u, fx(-0.2), fy(2.0), [(3)], size: 20pt)
  ar(u, fx(-0.2), fy(-1.5), fx(0.35), fy(-0.5), w: 2pt)
  for (x, y) in ((0.35,-0.6),(0.55,-0.9),(0.7,-1.2)) { ar(u, fx(0.35), fy(0.9), fx(x), fy(y), w: 2pt) }
  txt(u, fx(0.4), fy(1.0), [(4)], size: 20pt)
  // 下方图例框
  rc(u, 5, 625, 1050, 370, stroke: black, sw: 2pt)
  rc(u, 910, 625, 145, 370, stroke: black, sw: 2pt)
  txt(u, 922, 648, [计算值], size: 18pt); txt(u, 930, 672, [δ¹⁸O 水], size: 18pt)
  let triL(x, y) = pg(u, ((x, y - 12),(x + 12, y + 10),(x - 12, y + 10)), fill: white, stroke: black, sw: 2pt)
  let circL(x, y) = el(u, x, y, 10, 10, fill: white, stroke: black, sw: 2pt)
  let sqL(x, y) = rc(u, x - 10, y - 10, 20, 20, fill: white, stroke: black, sw: 2pt)
  let dmL(x, y) = pg(u, ((x, y - 13),(x + 13, y),(x, y + 13),(x - 13, y)), fill: white, stroke: black, sw: 2pt)
  let dmGL(x, y) = pg(u, ((x, y - 16),(x + 16, y),(x, y + 16),(x - 16, y)), fill: rgb("#606060"), stroke: black, sw: 2pt)
  triL(930, 725); txt(u, 960, 725, [@ 250 °C], size: 17pt, anchor: "west")
  circL(930, 775); txt(u, 960, 775, [@ 173 °C], size: 17pt, anchor: "west")
  sqL(930, 825); txt(u, 960, 825, [@ 118 °C], size: 17pt, anchor: "west")
  dmL(930, 875); txt(u, 960, 875, [@ 99 °C], size: 17pt, anchor: "west")
  rc(u, 918, 918, 22, 22, stroke: black, sw: 2pt, dash: "dotted"); txt(u, 960, 930, [@ 25 °C\*], size: 17pt, anchor: "west")
  // 左侧图例项
  rc(u, 20, 650, 24, 50, fill: rgb("#606060"), stroke: black, sw: 1.5pt); txt(u, 60, 665, [H17\*], size: 16pt)
  txt(u, 160, 645, [燧石-针铁矿-赤铁矿 BIF (51 wt.% Fe)], size: 15pt); txt(u, 160, 668, [（继燧石-(白云石)-赤铁矿 BIF 之后）], size: 15pt); txt(u, 160, 691, [（\*假定 δ¹⁸O < 0，无数据）], size: 14pt)
  rc(u, 25, 725, 22, 22, fill: rgb("#707070"), stroke: black, sw: 2pt); txt(u, 60, 736, [C14], size: 16pt)
  txt(u, 160, 720, [燧石-赤铁矿 BIF (46 wt.% Fe)], size: 15pt)
  dmGL(35, 785); txt(u, 400, 780, [C6,C11], size: 16pt, anchor: "east")
  txt(u, 160, 770, [白云石-燧石-赤铁矿 BIF (43–44 wt.% Fe)], size: 15pt); txt(u, 160, 793, [（\*C-11：燧石-赤铁矿温度计：99°C）], size: 14pt)
  plusB(35, 855); txt(u, 160, 845, [纹层状赤铁矿“泥” (66 wt.% Fe)], size: 15pt); txt(u, 160, 870, [（重结晶赤铁矿矿石）], size: 15pt); txt(u, 60, 865, [C19], size: 15pt)
})
