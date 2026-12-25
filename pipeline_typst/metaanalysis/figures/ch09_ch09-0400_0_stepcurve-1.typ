// ============================================================
// 图 9.11 基于阶跃函数的选择模型（selection model step curve）
// 原图：ch09_ch09-0400_0_stepcurve-1.png（1152×864）
// 选择概率 ω 随 p 值分段下降：1 → 0.8 → 0.6 → 0.35，断点 a1..a4。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1152
#let H = 864
#let k = kit(W, H, wcm: 11.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// y 映射：概率 0→740，1→75
#let py(w) = 740 - w * 665

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 竖直点线 ----
  for x in (128, 152, 183, 608, 1097) {
    draw.line(P(x, 20), P(x, 740), stroke: st(ink, 1.0pt), dash: (1.5pt, 4pt))
  }

  // ---- 坐标轴 ----
  ln((128, 20), (128, 740), stroke: st(ink, 1.2pt))
  ln((128, 740), (1136, 740), stroke: st(ink, 1.2pt))

  // ---- 阶跃曲线 ----
  let step = ((128, 1.0), (152, 1.0), (152, 0.8), (183, 0.8), (183, 0.6), (608, 0.6), (608, 0.35), (1097, 0.35), (1097, 0.0))
  draw.line(..step.map(q => P(q.at(0), py(q.at(1)))), stroke: st(ink, 3.6pt))

  // ---- y 轴刻度 ----
  for (w, lab) in ((0.0, "0%"), (0.25, "25%"), (0.5, "50%"), (0.75, "75%"), (1.0, "100%")) {
    ln((118, py(w)), (128, py(w)), stroke: st(ink, 1.0pt))
    txt(108, py(w), lab, size: 11pt, anchor: "east")
  }
  // ---- x 轴刻度（竖排文字） ----
  for (x, lab) in ((128, "0"), (152, "0.025"), (183, "0.05"), (608, "0.5"), (1097, "1")) {
    ln((x, 740), (x, 750), stroke: st(ink, 1.0pt))
    txt(x, 766, lab, size: 9pt, angle: -90deg, anchor: "east")
  }
  txt(30, 400, [Probability of Selection ( $omega$ )], size: 14pt, angle: -90deg)
  txt(620, 838, [p-value], size: 15pt)

  // ---- 断点标注与弯曲箭头 ----
  txt(225, 55, [$a_1 = 0.025$], size: 15pt, anchor: "west")
  draw.catmull(P(215, 55), P(195, 42), P(175, 40), P(152, 48), stroke: st(ink, 1.4pt))
  ln((166, 42), (148, 48), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.5, fill: ink))

  txt(270, 238, [$a_2 = 0.05$], size: 15pt, anchor: "west")
  draw.catmull(P(265, 232), P(235, 205), P(208, 188), P(186, 186), stroke: st(ink, 1.4pt))
  ln((200, 188), (180, 184), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.5, fill: ink))

  txt(700, 215, [$a_3 = 0.5$], size: 15pt, anchor: "west")
  draw.catmull(P(695, 222), P(660, 240), P(630, 252), P(612, 258), stroke: st(ink, 1.4pt))
  ln((625, 252), (606, 260), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.5, fill: ink))

  txt(880, 335, [$a_4 = 1$], size: 15pt, anchor: "west")
  draw.catmull(P(965, 340), P(1020, 362), P(1065, 372), P(1094, 378), stroke: st(ink, 1.4pt))
  ln((1080, 374), (1099, 380), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.5, fill: ink))
})
