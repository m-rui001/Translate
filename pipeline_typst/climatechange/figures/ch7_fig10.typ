// =====================================================================
// 图 7-10 —— 地球平均表面温度与太阳光度随时间的演化（45 亿年至今）
// 原图：figures/ch7_fig10.png（1065×541）
// 黄色带为地表温度可能范围；蓝灰带为“现有大气”与“无大气”两条
// 平衡温度曲线之间的区间；黑实线为太阳光度相对现今的增长。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1065
#let H = 541
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, ln, txt, pl, curve) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.curve)
#let u = kit.u

#set page(width: 14.07cm, height: 7.31cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let xL = 150
#let xR = 995
#let X(ga) = xL + (4.5 - ga) * (xR - xL) / 4.5
#let Yl(T) = 470 - (T + 40) * 5.0
#let Yr(v) = 470 - (v - 0.7) * 1333.3

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 黄色温度可能范围带
  rect(xL, 30, 905, 190, fill: rgb("#f6dfa0"), stroke: st(luma(70), 0.8pt))
  txt(527, 56, [全球平均的可能范围], size: 10pt)
  txt(527, 80, [地表温度], size: 10pt)

  // 蓝灰色大气平衡温度带
  let upper = ((150, 372), (260, 360), (420, 342), (600, 322), (760, 302), (870, 288), (908, 262))
  let lower = ((150, 432), (260, 424), (420, 412), (600, 398), (760, 384), (870, 370), (908, 350))
  pl(upper + lower.rev(), fill: rgb("#a9c4dc"), stroke: none, close: true)
  pl(upper, stroke: st(ink, 0.8pt, dash: "dashed"))
  pl(lower, stroke: st(ink, 0.8pt, dash: "dashed"))

  // 太阳光度增长曲线（黑实线）
  curve(((150, 462), (300, 415), (450, 360), (600, 295), (750, 195), (850, 125), (908, 78)), stroke: st(ink, 1.6pt))

  // 0°C 冰点虚线
  ln((150, Yl(0)), (908, Yl(0)), stroke: st(ink, 0.8pt, dash: "dotted"))
  txt(445, Yl(0) - 12, [水的冰点], size: 9pt)

  // 晚期（近 0.5 Ga）冰期波动黄色/黑色锯齿
  let late = ((868, 190), (874, 60), (880, 215), (886, 45), (892, 200), (897, 95), (902, 175), (906, 150))
  pl(late, stroke: st(rgb("#e8c020"), 2.6pt))
  let late2 = ((872, 250), (878, 180), (884, 235), (890, 165), (895, 225), (900, 195), (906, 210))
  pl(late2, stroke: st(ink, 1.2pt))

  // 曲线文字标注
  txt(200, 385, [地球现今大气下的温度], size: 8.4pt, angle: -8deg, anchor: "west")
  txt(420, 445, [地球无大气时的温度], size: 8.4pt, angle: -6deg, anchor: "west")
  txt(390, 400, [太阳光度增加], size: 8.4pt, angle: -24deg, anchor: "west")

  // 坐标轴
  ln((xL, 30), (xL, 470), stroke: st(ink, 0.9pt))
  ln((xL, 470), (xR, 470), stroke: st(ink, 0.9pt))
  ln((908, 30), (908, 470), stroke: st(ink, 0.9pt))
  ln((xL, 30), (908, 30), stroke: st(ink, 0.9pt))
  // 左轴温度刻度
  for T in (-40, -20, 0, 20) {
    ln((xL, Yl(T)), (xL + 14, Yl(T)), stroke: st(ink, 0.8pt))
    txt(xL - 6, Yl(T), str(T) + "°C", size: 11pt, anchor: "east")
  }
  // 右轴太阳光度刻度
  for (v, lab) in ((0.7, ".7"), (0.8, ".8"), (0.9, ".9"), (1.0, "1")) {
    ln((908, Yr(v)), (920, Yr(v)), stroke: st(ink, 0.8pt))
    txt(930, Yr(v), lab, size: 11pt, anchor: "west")
  }
  // 横轴年代刻度
  for ga in range(0, 5) {
    ln((X(ga), 470), (X(ga), 458), stroke: st(ink, 0.8pt))
    txt(X(ga), 505, str(ga), size: 11pt)
  }
  txt(560, 530, [十亿年前], size: 12pt)
  txt(30, 250, [全球平均地表温度], size: 12pt, angle: 90deg)
  txt(1040, 250, [相对于现今的太阳光度], size: 12pt, angle: 90deg)
})
