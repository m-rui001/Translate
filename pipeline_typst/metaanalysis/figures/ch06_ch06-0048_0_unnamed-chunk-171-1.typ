// ============================================================
// 图 6.5 森林图（含 SMD/SE/Weight 明细表与红色权重方块）
// 原图：ch06_ch06-0048_0_unnamed-chunk-171-1.png（1728×1152）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1728
#let H = 1152
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")

// (作者, g, SE, SMD, CI, 权重)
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
#let x0 = 1385
#let xs = 95

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 表头 ----
  txt(120, 152, [Study], size: 8.6pt, weight: "bold", anchor: "west")
  txt(535, 152, [SMD], size: 8.6pt, weight: "bold", anchor: "east")
  txt(675, 152, [SE], size: 8.6pt, weight: "bold", anchor: "east")
  txt(800, 152, [Weight], size: 8.6pt, weight: "bold", anchor: "east")
  txt(1040, 152, [Std. Mean Difference\ IV, Random, 95% CI], size: 8.6pt, weight: "bold")
  txt(1385, 152, [Std. Mean Difference\ IV, Random, 95% CI], size: 8.6pt, weight: "bold")
  ln((120, 194), (1605, 194), stroke: st(ink, 0.8pt))

  // ---- 研究行 ----
  let dy = 46.4
  for i in range(rows.len()) {
    let (name, g, se, smd, ci, wt) = rows.at(i)
    let y = 222 + i * dy
    txt(120, y, name, size: 8.0pt, anchor: "west")
    txt(535, y, str(g), size: 8.0pt, anchor: "east")
    txt(675, y, str(se), size: 8.0pt, anchor: "east")
    txt(800, y, [#(wt)%], size: 8.0pt, anchor: "east")
    txt(645, y + 2, [#smd #ci], size: 8.0pt, anchor: "east")
    let lo = g - 1.96 * se
    let hi = g + 1.96 * se
    ln((x0 + lo * xs, y), (x0 + hi * xs, y), stroke: st(ink, 0.7pt))
    let side = 4 + calc.sqrt(wt) * 3.4
    draw.rect(P(x0 + g * xs - side, y - side), P(x0 + g * xs + side, y + side),
      fill: rgb("#e01010"), stroke: none)
  }
  // ---- 合计与预测区间 ----
  let yt = 222 + rows.len() * dy
  txt(120, yt, [Total (95% CI)], size: 8.2pt, weight: "bold", anchor: "west")
  txt(800, yt, [100.0%], size: 8.2pt, weight: "bold", anchor: "east")
  draw.line(P(x0 + 0.38 * xs, yt), P(x0 + 0.58 * xs, yt - 12), P(x0 + 0.78 * xs, yt), P(x0 + 0.58 * xs, yt + 12), close: true,
    fill: rgb("#111111"), stroke: st(ink, 0.8pt))
  let yq = yt + dy
  txt(120, yq, [Prediction interval], size: 8.2pt, weight: "bold", anchor: "west")
  ln((x0 + 0.38 * xs, yq), (x0 + 1.21 * xs, yq), stroke: st(rgb("#c00000"), 2.4pt))
  ln((x0 + 0.38 * xs, yq - 6), (x0 + 0.38 * xs, yq + 6), stroke: st(ink, 0.8pt))
  ln((x0 + 1.21 * xs, yq - 6), (x0 + 1.21 * xs, yq + 6), stroke: st(ink, 0.8pt))
  txt(1265, yt + 2, [0.58 [ 0.38; 0.78]], size: 8.0pt, weight: "bold", anchor: "east")
  txt(1265, yq + 2, [[-0.05; 1.21]], size: 8.0pt, weight: "bold", anchor: "east")

  // ---- 异质性说明 ----
  txt(120, 1075, [Heterogeneity: $"Tau"^2 = 0.0820; "Chi"^2 = 45.50, "df" = 17 (P = 0.0002); I^2 = 62.6%$], size: 8.0pt, anchor: "west")

  // ---- 坐标轴与参考线 ----
  ln((x0, 180), (x0, 1030), stroke: st(ink, 0.7pt))
  ln((x0 + 0.58 * xs, 180), (x0 + 0.58 * xs, 1030), stroke: st(ink, 0.7pt, dash: (2pt, 2pt)))
  ln((1195, 1018), (1590, 1018), stroke: st(ink, 0.8pt))
  for v in (-2, -1, 0, 1, 2) {
    ln((x0 + v * xs, 1018), (x0 + v * xs, 1030), stroke: st(ink, 0.8pt))
    txt(x0 + v * xs, 1052, str(v), size: 9pt)
  }
})
