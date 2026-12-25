// ============================================================
// 图 6.3 森林图（带偏倚风险列，随机效应模型，HK 校正）
// 原图：ch06_ch06-0038_0_unnamed-chunk-167-1.png（1728×1152）
// 左表：Author / g / SE / Risk of Bias；右表：SMD / 95%-CI / Weight；中部为森林图。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1728
#let H = 1152
#let k = kit(W, H, wcm: 13.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 13.5cm, height: 13.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.4pt, lang: "zh", region: "cn")

// (作者, g, SE, SMD, 95%-CI, 权重)
#let rows = (
  ("Kuhlmann et al.", "0.1036", "0.1947", "0.10", "[-0.28; 0.49]", "6.3%"),
  ("de Vibe et al.", "0.1825", "0.1178", "0.18", "[-0.05; 0.41]", "7.9%"),
  ("Hintz et al.", "0.2840", "0.1680", "0.28", "[-0.05; 0.61]", "6.9%"),
  ("Cavanagh et al.", "0.3549", "0.1964", "0.35", "[-0.03; 0.74]", "6.3%"),
  ("Lever Taylor et al.", "0.3884", "0.2308", "0.39", "[-0.06; 0.84]", "5.6%"),
  ("Frazier et al.", "0.4219", "0.1448", "0.42", "[0.14; 0.71]", "7.3%"),
  ("Rasanen et al.", "0.4262", "0.2579", "0.43", "[-0.08; 0.93]", "5.1%"),
  ("Ratanasiripong", "0.5154", "0.3513", "0.52", "[-0.17; 1.20]", "3.7%"),
  ("Hazlett-Stevens & Oren", "0.5287", "0.2105", "0.53", "[0.12; 0.94]", "6.0%"),
  ("Phang et al.", "0.5407", "0.2443", "0.54", "[0.06; 1.02]", "5.3%"),
  ("Warnecke et al.", "0.6000", "0.2490", "0.60", "[0.11; 1.09]", "5.2%"),
  ("Song & Lindquist", "0.6126", "0.2267", "0.61", "[0.17; 1.06]", "5.7%"),
  ("Frogeli et al.", "0.6300", "0.1960", "0.63", "[0.25; 1.01]", "6.3%"),
  ("Call et al.", "0.7091", "0.2608", "0.71", "[0.20; 1.22]", "5.0%"),
  ("Gallego et al.", "0.7249", "0.2247", "0.72", "[0.28; 1.17]", "5.7%"),
  ("Kang et al.", "1.2751", "0.3372", "1.28", "[0.61; 1.94]", "3.9%"),
  ("Shapiro et al.", "1.4797", "0.3153", "1.48", "[0.86; 2.10]", "4.2%"),
  ("DanitzOrsillo", "1.7912", "0.3456", "1.79", "[1.11; 2.47]", "3.8%"),
)
#let parse-weight(s) = float(s.replace("%", ""))
#let risk = ("high","low","low","low","low","low","low","high","low","low","low","high","low","high","high","low","high","high")
#let x0 = 1035
#let xs = 122

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 表头 ----
  txt(14, 120, [Author], size: 8.2pt, weight: "bold", anchor: "west")
  txt(535, 120, [g], size: 8.2pt, weight: "bold", anchor: "east")
  txt(670, 120, [SE], size: 8.2pt, weight: "bold", anchor: "east")
  txt(790, 120, [Risk of Bias], size: 8.2pt, weight: "bold")
  txt(1020, 86, [Standardised Mean\ Difference], size: 8.2pt, weight: "bold")
  txt(1330, 121, [SMD], size: 8.2pt, weight: "bold", anchor: "east")
  txt(1310, 121, [95%-CI], size: 8.2pt, weight: "bold")
  txt(1712, 121, [Weight], size: 8.2pt, weight: "bold", anchor: "east")

  // ---- 研究行 ----
  for i in range(rows.len()) {
    let (name, g, se, smd, ci, wt) = rows.at(i)
    let y = 204 + i * 47.0
    let gv = float(g)
    let sev = float(se)
    txt(14, y, name, size: 7.6pt, anchor: "west")
    txt(535, y, g, size: 7.6pt, anchor: "east")
    txt(670, y, se, size: 7.6pt, anchor: "east")
    txt(790, y, risk.at(i), size: 7.6pt)
    txt(1330, y, smd, size: 7.6pt, anchor: "east")
    txt(1310, y, ci, size: 7.6pt)
    txt(1712, y, wt, size: 7.6pt, anchor: "east")
    // 置信区间线（±1.96 SE）与灰色权重方块
    let lo = gv - 1.96 * sev
    let hi = gv + 1.96 * sev
    ln((x0 + lo * xs, y), (x0 + hi * xs, y), stroke: st(ink, 0.7pt))
    let side = 4 + calc.sqrt(parse-weight(wt)) * 3.2
    draw.rect(P(x0 + gv * xs - side, y - side), P(x0 + gv * xs + side, y + side),
      fill: rgb("#8c8c8c"), stroke: none)
  }

  // ---- 合并效应菱形与预测区间 ----
  txt(14, 945, [Random effects model (HK)], size: 8.0pt, weight: "bold", anchor: "west")
  txt(14, 995, [Prediction interval], size: 8.0pt, weight: "bold", anchor: "west")
  draw.line(P(x0 + 0.38 * xs, 1003), P(x0 + 0.58 * xs, 994), P(x0 + 0.78 * xs, 1003), P(x0 + 0.58 * xs, 1012), close: true,
    fill: rgb("#bdbdbd"), stroke: st(ink, 0.8pt))
  ln((x0 + 0.38 * xs, 1050), (x0 + 1.21 * xs, 1050), stroke: st(rgb("#c00000"), 2.2pt))
  ln((x0 + 0.38 * xs, 1044), (x0 + 0.38 * xs, 1056), stroke: st(ink, 0.8pt))
  ln((x0 + 1.21 * xs, 1044), (x0 + 1.21 * xs, 1056), stroke: st(ink, 0.8pt))
  txt(1330, 950, [0.58 [ 0.38; 0.78]], size: 8.2pt, weight: "bold", anchor: "east")
  txt(1710, 950, [100.0%], size: 8.2pt, weight: "bold", anchor: "east")
  txt(1330, 995, [[-0.05; 1.21]], size: 8.0pt, weight: "bold", anchor: "east")

  // ---- 异质性说明 ----
  txt(14, 1108, [Heterogeneity: $I^2 = 62.6%$, $p = 0.0002$], size: 8.0pt, anchor: "west", font: "Arial")

  // ---- 坐标轴与参考线 ----
  ln((x0, 180), (x0, 1060), stroke: st(ink, 0.7pt))
  ln((x0 + 0.58 * xs, 180), (x0 + 0.58 * xs, 1060), stroke: st(ink, 0.7pt, dash: (2pt, 2pt)))
  ln((795, 1078), (1255, 1078), stroke: st(ink, 0.8pt))
  for v in (-2, -1, 0, 1, 2) {
    ln((x0 + v * xs, 1078), (x0 + v * xs, 1088), stroke: st(ink, 0.8pt))
    txt(x0 + v * xs, 1112, str(v), size: 8.2pt)
  }
})
