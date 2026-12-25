// ============================================================
// 图 12.8 森林图：Therapy Formats vs. Care As Usual（抑郁症状）
// 原图：ch12_ch12-0185_0_unnamed-chunk-373-1.png（1152×768）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1152
#let H = 768
#let k = kit(W, H, wcm: 12.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// (治疗, 效应量, CI 下限, CI 上限, CI 文本)
#let rows = (
  ([Individual], -0.64, -0.69, -0.59, "[-0.69; -0.59]"),
  ([Group], -0.58, -0.63, -0.52, "[-0.63; -0.52]"),
  ([Telephone], -0.51, -0.61, -0.42, "[-0.61; -0.42]"),
  ([Guided Self-Help], -0.39, -0.46, -0.33, "[-0.46; -0.33]"),
  ([Unguided Self-Help], -0.13, -0.21, -0.04, "[-0.21; -0.04]"),
  ([Waitlist], 0.26, 0.20, 0.32, "[ 0.20;  0.32]"),
)
#let x0 = 682
#let xs = 251

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题与表头 ----
  txt(640, 210, [Therapy Formats vs. Care As Usual\ (Depressive Symptoms)], size: 13pt, weight: "bold")
  txt(60, 250, [Treatment], size: 13pt, weight: "bold", anchor: "west")
  txt(816, 250, [SMD], size: 13pt, weight: "bold")
  txt(1070, 250, [95%-CI], size: 13pt, weight: "bold", anchor: "east")

  // ---- 行 ----
  for i in range(rows.len()) {
    let (name, est, lo, hi, ci) = rows.at(i)
    let y = 326 + i * 38.5
    txt(60, y, name, size: 12pt, anchor: "west")
    txt(910, y, str(est), size: 12pt, anchor: "east")
    txt(1070, y, ci, size: 12pt, anchor: "east")
    // 置信区间线
    ln((x0 + lo * xs, y), (x0 + hi * xs, y), stroke: st(ink, 1.0pt))
    // 灰色方块 + 白色十字
    draw.rect(P(x0 + est * xs - 13, y - 13), P(x0 + est * xs + 13, y + 13),
      fill: rgb("#a8a8a8"), stroke: st(rgb("#555555"), 0.6pt))
    ln((x0 + est * xs - 7, y), (x0 + est * xs + 7, y), stroke: st(white, 1.3pt))
    ln((x0 + est * xs, y - 7), (x0 + est * xs, y + 7), stroke: st(white, 1.3pt))
  }

  // ---- 坐标轴与零线 ----
  ln((x0, 300), (x0, 540), stroke: st(ink, 1.2pt))
  ln((430, 540), (807, 540), stroke: st(ink, 1.2pt))
  for (v, lab) in ((-1, "-1"), (-0.5, "-0.5"), (0, "0"), (0.5, "0.5")) {
    ln((x0 + v * xs, 540), (x0 + v * xs, 552), stroke: st(ink, 1.2pt))
    txt(x0 + v * xs, 592, lab, size: 13pt)
  }
  txt(540, 635, [Favors Intervention], size: 13pt)
  txt(855, 635, [Favors Care As Usual], size: 13pt)
})
