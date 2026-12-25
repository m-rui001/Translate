// ============================================================
// 图 9.7 p 曲线二项检验图（Observed p-curve / Null of no effect / Null of 33% power）
// 原图：ch09_ch09-0303_0_unnamed-chunk-247-1.png（1344×1152）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1344
#let H = 1152
#let k = kit(W, H, wcm: 12.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 12.5cm, height: 12.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#1a7ae0")
#let green = rgb("#1a7a30")
#let redc = rgb("#e02020")

// 数据映射：x=0.01→248，每 0.01 为 230px；y=0%→889，每 1% 为 7.62px
#let xp(p) = 248 + (p - 0.01) / 0.01 * 230
#let yp(pct) = 889 - pct * 7.62

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  ln((211, 110), (211, 921), stroke: st(ink, 1.2pt))
  ln((211, 921), (1225, 921), stroke: st(ink, 1.2pt))
  for (y, lab) in ((127, "100%"), (318, "75%"), (508, "50%"), (698, "25%"), (889, "0%")) {
    ln((192, y), (211, y), stroke: st(ink, 1.1pt))
    txt(176, y, lab, size: 14pt, anchor: "east")
  }
  for (x, lab) in ((248, ".01"), (478, ".02"), (708, ".03"), (938, ".04"), (1168, ".05")) {
    ln((x, 921), (x, 945), stroke: st(ink, 1.1pt))
    txt(x, 986, lab, size: 14pt)
  }
  txt(60, 520, [Percentage of test results], size: 15pt, weight: "bold", angle: -90deg)
  txt(770, 1040, [$bold(p)$-value], size: 17pt)

  // ---- 图例框 ----
  draw.rect(P(260, 103), P(1150, 310), fill: none, stroke: st(rgb("#999999"), 0.9pt))
  // 观测 p 曲线
  ln((294, 135), (390, 135), stroke: st(blue, 3.0pt))
  txt(410, 135, [Observed $p$-curve], size: 15pt, anchor: "west")
  txt(410, 167, [Power estimate: 84%, CI(63%,95%)], size: 12pt, fill: rgb("#666666"), anchor: "west")
  // 无效应零假设
  ln((294, 199), (390, 199), stroke: st(redc, 2.2pt, dash: (2pt, 3pt)))
  txt(410, 199, [Null of no effect], size: 15pt, anchor: "west")
  txt(410, 232, [Tests for right-skewness: $p_("Full") < .0001$, $p_("Half") < .0001$], size: 12pt, fill: rgb("#666666"), anchor: "west")
  // 33% 功效零假设
  ln((294, 263), (390, 263), stroke: st(green, 2.2pt, dash: (5pt, 4pt)))
  txt(410, 263, [Null of 33% power], size: 15pt, anchor: "west")
  txt(410, 295, [Tests for flatness: $p_("Full") = .9994$, $p_("half") > .9999$, $p_("Binomial") = .9754$], size: 12pt, fill: rgb("#666666"), anchor: "west")

  // ---- 红色点线：无效应（22%） ----
  draw.line(P(240, yp(22)), P(1165, yp(22)), stroke: st(redc, 2.2pt), dash: (2pt, 3pt))
  // ---- 绿色虚线：33% power ----
  let gpts = ((0.01, 45), (0.02, 23), (0.03, 14.5), (0.04, 10.5), (0.05, 9))
  let gline = gpts.map(q => (xp(q.at(0)), yp(q.at(1))))
  draw.line(..gline.map(q => P(q.at(0), q.at(1))), stroke: st(green, 2.2pt), dash: (6pt, 5pt))

  // ---- 蓝色观测折线 ----
  let opts = ((0.01, 73), (0.02, 18), (0.03, 9), (0.04, 0), (0.05, 0))
  let oline = opts.map(q => (xp(q.at(0)), yp(q.at(1))))
  draw.line(..oline.map(q => P(q.at(0), q.at(1))), stroke: st(blue, 3.0pt))
  for q in oline { dot(q.at(0), q.at(1), 7, fill: blue) }
  // 数据点标注
  txt(240, 300, [73%], size: 13pt, anchor: "west")
  txt(486, 738, [18%], size: 13pt, anchor: "west")
  txt(714, 806, [9%], size: 13pt, anchor: "west")
  txt(938, 870, [0%], size: 13pt)
  txt(1168, 870, [0%], size: 13pt)

  // ---- 底部注释 ----
  txt(205, 1095, [Note: The observed $p$-curve includes 11 statistically significant ($p < .05$) results, of which 10 are $p < .025$.], size: 11pt, anchor: "west")
  txt(205, 1128, [There were 7 additional results entered but excluded from $p$-curve because they were $p > .05$.], size: 11pt, anchor: "west")
})
