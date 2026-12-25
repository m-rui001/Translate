// ============================================================
// 图 15.x 风险偏倚汇总图（RevMan 风格，各偏倚条目判断的加权百分比）
// 原图：ch15_ch15-0012_0_robsummaryrevman.jpg（1873×1299）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1568
#let H = 1087
#let k = kit(W, H, wcm: 16.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 16.0cm, height: 16.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let rows = (
  ("Random sequence generation (selection bias)", (0.58, 0.42, 0.0)),
  ("Allocation concealment (selection bias)", (0.28, 0.585, 0.135)),
  ("Blinding of outcome assessment (Participants)", (0.095, 0.04, 0.865)),
  ("Blinding of outcome assessment (Personnel)", (0.035, 0.06, 0.905)),
  ("Blinding of Outcome Assessment (Outcome Assessors)", (0.075, 0.07, 0.855)),
  ("Incomplete outcome data (attrition bias)", (0.585, 0.035, 0.38)),
  ("Incomplete data (ITT Analyses)", (0.50, 0.095, 0.405)),
  ("Selective reporting (reporting bias)", (0.105, 0.815, 0.08)),
  ("Similar Groups", (0.61, 0.23, 0.16)),
  ("Compliance", (0.545, 0.28, 0.175)),
  ("Identical Post-Assessment Timing", (0.875, 0, 0.125)),
  ("Cointerventions", (0.97, 0, 0.03)),
)
#let cols = (rgb("#00c000"), rgb("#f0f000"), rgb("#cc1010"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部图题 ----
  txt(12, 24, [Figure 2. Risk of bias summary: authors' judgements broken down for each risk of bias criterion across all included studies], size: 14pt, style: "italic", anchor: "west", font: "Times New Roman")

  // ---- 外框 ----
  draw.rect(P(8, 90), P(1552, 1058), fill: none, stroke: st(ink, 1.6pt))

  // ---- 各行 ----
  let x0 = 860
  let x1 = 1526
  let bh = 40
  for (i, r) in rows.enumerate() {
    let (lab, vals) = r
    let y = 138 + i * 61.4
    txt(838, y, lab, size: 15.5pt, anchor: "east")
    let cx = x0
    for (j, v) in vals.enumerate() {
      let w = v * (x1 - x0)
      if w > 0.5 {
        draw.rect(P(cx, y - bh / 2), P(cx + w, y + bh / 2), fill: cols.at(j), stroke: st(ink, 1.2pt))
      }
      cx += w
    }
    draw.rect(P(x0, y - bh / 2), P(x1, y + bh / 2), fill: none, stroke: st(ink, 1.2pt))
  }

  // ---- 百分比坐标轴 ----
  let axisY = 880
  ln((x0, axisY), (x1, axisY), stroke: st(ink, 1.6pt))
  for j in range(5) {
    let x = x0 + j * (x1 - x0) / 4
    ln((x, axisY), (x, axisY + 10), stroke: st(ink, 1.4pt))
    txt(x, axisY + 36, [#(j * 25)%], size: 17pt)
  }

  // ---- 图例 ----
  draw.rect(P(22, 940), P(1545, 1040), fill: none, stroke: st(ink, 1.6pt))
  let legends = (("Low risk of bias", 55), ("Unclear risk of bias", 530), ("High risk of bias", 1000))
  for (i, item) in legends.enumerate() {
    let (lab, x) = item
    draw.rect(P(x, 964), P(x + 36, 1002), fill: cols.at(i), stroke: st(ink, 1.2pt))
    txt(x + 52, 984, lab, size: 17pt, anchor: "west")
  }
})
