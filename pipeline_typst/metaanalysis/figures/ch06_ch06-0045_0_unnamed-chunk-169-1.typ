// ============================================================
// 图 6.4 森林图（按作者字母排序，蓝色权重方块）
// 原图：ch06_ch06-0045_0_unnamed-chunk-169-1.png（1536×1152）
// 表头 Source | SMD (95% CI)，底部 Total 与 Prediction interval。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1536
#let H = 1152
#let k = kit(W, H, wcm: 13.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 13.5cm, height: 13.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")

// (作者, g, SE, SMD, CI, 权重) —— 按作者字母序
#let rows = (
  ("Call et al.", 0.7091, 0.2608, "0.71", "[ 0.20; 1.22]", 5.0),
  ("Cavanagh et al.", 0.3549, 0.1964, "0.35", "[-0.03; 0.74]", 6.3),
  ("DanitzOrsillo", 1.7912, 0.3456, "1.79", "[ 1.11; 2.47]", 3.8),
  ("de Vibe et al.", 0.1825, 0.1178, "0.18", "[-0.05; 0.41]", 7.9),
  ("Frazier et al.", 0.4219, 0.1448, "0.42", "[ 0.14; 0.71]", 7.3),
  ("Frogeli et al.", 0.6300, 0.1960, "0.63", "[ 0.25; 1.01]", 6.3),
  ("Gallego et al.", 0.7249, 0.2247, "0.72", "[ 0.28; 1.17]", 5.7),
  ("Hazlett-Stevens & Oren", 0.5287, 0.2105, "0.53", "[ 0.12; 0.94]", 6.0),
  ("Hintz et al.", 0.2840, 0.1680, "0.28", "[-0.05; 0.61]", 6.9),
  ("Kang et al.", 1.2751, 0.3372, "1.28", "[ 0.61; 1.94]", 3.9),
  ("Kuhlmann et al.", 0.1036, 0.1947, "0.10", "[-0.28; 0.49]", 6.3),
  ("Lever Taylor et al.", 0.3884, 0.2308, "0.39", "[-0.06; 0.84]", 5.6),
  ("Phang et al.", 0.5407, 0.2443, "0.54", "[ 0.06; 1.02]", 5.3),
  ("Rasanen et al.", 0.4262, 0.2579, "0.43", "[-0.08; 0.93]", 5.1),
  ("Ratanasiripong", 0.5154, 0.3513, "0.52", "[-0.17; 1.20]", 3.7),
  ("Shapiro et al.", 1.4797, 0.3153, "1.48", "[ 0.86; 2.10]", 4.2),
  ("Song & Lindquist", 0.6126, 0.2267, "0.61", "[ 0.17; 1.06]", 5.7),
  ("Warnecke et al.", 0.6000, 0.2490, "0.60", "[ 0.11; 1.09]", 5.2),
)
#let x0 = 1069
#let xs = 120

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 表头 ----
  txt(163, 115, [Source], size: 8.4pt, weight: "bold", anchor: "west")
  txt(660, 115, [SMD (95% CI)], size: 8.4pt, weight: "bold", anchor: "east")
  ln((163, 126), (765, 126), stroke: st(ink, 0.7pt))

  // ---- 研究行 ----
  let dy = 46.4
  for i in range(rows.len()) {
    let (name, g, se, smd, ci, wt) = rows.at(i)
    let y = 148 + i * dy
    let yb = y + dy / 2
    ln((163, yb), (765, yb), stroke: st(rgb("#999999"), 0.5pt))
    txt(163, y, name, size: 7.8pt, anchor: "west")
    txt(660, y, [#smd #ci], size: 7.8pt, anchor: "east")
    let lo = g - 1.96 * se
    let hi = g + 1.96 * se
    ln((x0 + lo * xs, y), (x0 + hi * xs, y), stroke: st(ink, 0.7pt))
    let side = 3.5 + calc.sqrt(wt) * 3.0
    draw.rect(P(x0 + g * xs - side, y - side), P(x0 + g * xs + side, y + side),
      fill: rgb("#14207a"), stroke: none)
  }
  // ---- 合计与预测区间行 ----
  let yt = 148 + rows.len() * dy
  ln((163, yt - dy / 2), (765, yt - dy / 2), stroke: st(rgb("#999999"), 0.5pt))
  ln((163, yt + dy / 2), (765, yt + dy / 2), stroke: st(rgb("#999999"), 0.5pt))
  txt(163, yt, [Total], size: 7.8pt, anchor: "west")
  txt(660, yt, [0.58 [ 0.38; 0.78]], size: 7.8pt, anchor: "east")
  let yq = yt + dy
  txt(163, yq, [Prediction interval], size: 7.8pt, anchor: "west")
  txt(660, yq, [[-0.05; 1.21]], size: 7.8pt, anchor: "east")
  ln((163, yq + dy / 2), (765, yq + dy / 2), stroke: st(rgb("#999999"), 0.5pt))

  // ---- 菱形、预测区间 ----
  draw.line(P(x0 + 0.38 * xs, yt + 2), P(x0 + 0.58 * xs, yt - 11), P(x0 + 0.78 * xs, yt + 2), P(x0 + 0.58 * xs, yt + 15), close: true,
    fill: rgb("#bde0ea"), stroke: st(ink, 0.8pt))
  ln((x0 + 0.38 * xs, yq + 2), (x0 + 1.21 * xs, yq + 2), stroke: st(rgb("#c00000"), 2.2pt))
  ln((x0 + 0.38 * xs, yq - 4), (x0 + 0.38 * xs, yq + 8), stroke: st(ink, 0.8pt))
  ln((x0 + 1.21 * xs, yq - 4), (x0 + 1.21 * xs, yq + 8), stroke: st(ink, 0.8pt))

  // ---- 坐标轴 ----
  ln((x0, 120), (x0, yq - 2), stroke: st(ink, 0.7pt))
  ln((x0 + 0.58 * xs, 120), (x0 + 0.58 * xs, yq - 2), stroke: st(ink, 0.7pt, dash: (2pt, 2pt)))
  ln((820, 962), (1320, 962), stroke: st(ink, 0.8pt))
  for v in (-2, -1, 0, 1, 2) {
    ln((x0 + v * xs, 962), (x0 + v * xs, 974), stroke: st(ink, 0.8pt))
    txt(x0 + v * xs, 1010, str(v), size: 9pt)
  }
  txt(1069, 1036, [SMD (95% CI)], size: 10pt)

  // ---- 异质性说明 ----
  txt(163, 1072, [Heterogeneity: $chi^2_(17) = 45.50$ ($P < .001$), $I^2 = 62.6%$], size: 8.0pt, anchor: "west")
})
