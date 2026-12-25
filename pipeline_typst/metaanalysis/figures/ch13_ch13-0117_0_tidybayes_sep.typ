// ============================================================
// 图 13.5 tidybayes 后验分布与区间图（18 项研究 + 合并效应）
// 原图：ch13_ch13-0117_0_tidybayes_sep.png（4000×3000）
// 每行：灰色后验密度、黑色 95% 区间条与点估计，右侧为数值 [下限, 上限]。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1568
#let H = 1176
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// (标签, 点估计, 下限, 上限, 文本)
#let rows = (
  ("DanitzOrsillo", 1.05, 0.52, 1.68, "1.05 [0.52, 1.68]"),
  ("Shapiro et al", 0.97, 0.49, 1.52, "0.97 [0.49, 1.52]"),
  ("Kang et al", 0.86, 0.42, 1.4, "0.86 [0.42, 1.4]"),
  ("Gallego et al", 0.66, 0.32, 1.03, "0.66 [0.32, 1.03]"),
  ("Call et al", 0.64, 0.25, 1.05, "0.64 [0.25, 1.05]"),
  ("Frogeli et al", 0.61, 0.3, 0.93, "0.61 [0.3, 0.93]"),
  ("Song & Lindquist", 0.59, 0.24, 0.95, "0.59 [0.24, 0.95]"),
  ("Warnecke et al", 0.58, 0.21, 0.97, "0.58 [0.21, 0.97]"),
  ("Phang et al", 0.55, 0.18, 0.92, "0.55 [0.18, 0.92]"),
  ("Ratanasiripong", 0.54, 0.11, 0.99, "0.54 [0.11, 0.99]"),
  ("Hazlett-Stevens & Oren", 0.54, 0.21, 0.88, "0.54 [0.21, 0.88]"),
  ("Rasanen et al", 0.49, 0.1, 0.87, "0.49 [0.1, 0.87]"),
  ("Lever Taylor et al", 0.46, 0.1, 0.81, "0.46 [0.1, 0.81]"),
  ("Frazier et al", 0.45, 0.2, 0.71, "0.45 [0.2, 0.71]"),
  ("Cavanagh et al", 0.43, 0.1, 0.74, "0.43 [0.1, 0.74]"),
  ("Hintz et al", 0.36, 0.07, 0.65, "0.36 [0.07, 0.65]"),
  ("Kuhlmann et al", 0.26, -0.09, 0.59, "0.26 [-0.09, 0.59]"),
  ("de Vibe et al", 0.25, 0.03, 0.47, "0.25 [0.03, 0.47]"),
  ("Pooled Effect", 0.57, 0.39, 0.76, "0.57 [0.39, 0.76]"),
)
#let x0 = 588
#let xs = 284

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 参考竖线与灰带 ----
  for x in (-0.5, 0.0) {
    ln((x0 + x * xs, 8), (x0 + x * xs, 1130), stroke: st(rgb("#dcdcdc"), 1.0pt))
  }
  ln((x0, 8), (x0, 1130), stroke: st(ink, 4.0pt))
  // 灰色竖带（区间参考）
  draw.rect(P(x0 + 0.70 * xs, 8), P(x0 + 0.76 * xs, 1130), fill: rgb("#b8b8b8"), stroke: none)
  draw.rect(P(x0 + 0.95 * xs, 8), P(x0 + 1.03 * xs, 1130), fill: rgb("#b8b8b8"), stroke: none)
  // 虚线
  draw.line(P(x0 + 0.46 * xs, 8), P(x0 + 0.46 * xs, 1130), stroke: st(rgb("#9a9a9a"), 1.2pt), dash: (6pt, 5pt))
  draw.line(P(x0 + 0.60 * xs, 8), P(x0 + 0.60 * xs, 1130), stroke: st(rgb("#9a9a9a"), 1.2pt), dash: (6pt, 5pt))

  // ---- 行 ----
  for i in range(rows.len()) {
    let (nm, est, lo, hi, t2) = rows.at(i)
    let y = 52 + i * 60.4
    let sd = (hi - lo) / 3.92
    let top = 27
    // 密度轮廓
    let pts = range(0, 90).map(j => {
      let x = est - 2.6 * sd + j * 5.2 * sd / 89
      let v = calc.exp(-((x - est) * (x - est)) / (2 * sd * sd))
      (x0 + x * xs, y - v * top)
    })
    let poly = ((x0 + (est - 2.6 * sd) * xs, y),) + pts + ((x0 + (est + 2.6 * sd) * xs, y),)
    draw.line(..poly.map(q => P(q.at(0), q.at(1))), fill: rgb("#7e7e7e"), stroke: st(rgb("#555555"), 0.8pt), close: true)
    // 区间条
    ln((x0 + lo * xs, y), (x0 + hi * xs, y), stroke: st(ink, 2.6pt))
    dot(x0 + est * xs, y, 6, fill: ink)
    // 标签
    txt(343, y, nm, size: 13pt, anchor: "east")
    txt(1520, y, t2, size: 13pt, anchor: "east")
  }

  // ---- 坐标轴 ----
  for (x, lab) in ((-0.5, "-0.5"), (0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0"), (1.5, "1.5"), (2.0, "2.0")) {
    ln((x0 + x * xs, 1130), (x0 + x * xs, 1140), stroke: st(ink, 1.2pt))
    txt(x0 + x * xs, 1158, lab, size: 13pt)
  }
  txt(855, 1148, [Standardized Mean Difference], size: 15pt)
})
