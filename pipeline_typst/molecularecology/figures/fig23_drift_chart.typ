// =====================================================================
// 图 23  种群大小对遗传漂变的影响
// 原图：pipeline_typst/molecularecology/figures/fig23_drift_chart.png（612×1047 px）
// 三个面板分别模拟种群大小 n=20、n=200、n=2000：
// 每个面板中 10 条等位基因频率轨迹在 50 代内随机漂变（起始频率 0.5）。
// =====================================================================
#import "../figkit.typ": *

#let W = 10
#let u = W / 612
#let H = 1047 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#let palette = (
  rgb("#4c78a8"), rgb("#f58518"), rgb("#54a24b"), rgb("#e45756"), rgb("#72b7b2"),
  rgb("#eeca3b"), rgb("#b279a2"), rgb("#ff9da6"), rgb("#9d755d"), rgb("#bab0ac"),
)

// 每代一个确定性伪随机步长（不同面板/轨迹种子不同）
#let step(seed, gen) = {
  let v = calc.sin(seed * 12.9898 + gen * 78.233) * 43758.5453
  v - calc.floor(v) - 0.5
}

// 画一个面板
#let panel(y0, title, sigma) = {
  // 面板外框与标题
  rc(P(30, y0), P(580, y0 + 315), fill: white, stroke: 0.7pt + rgb("#888888"))
  tx(P(305, y0 + 26), title, size: 11pt, weight: "bold")
  let px0 = 105
  let px1 = 520
  let py0 = y0 + 48
  let py1 = y0 + 268
  // 网格与刻度
  for k in range(6) {
    let v = k / 5
    let y = py1 - v * (py1 - py0)
    ln(P(px0, y), P(px1, y), thick: 0.4pt, fill: rgb("#cccccc"))
    let lab = if k == 0 { "0.00" } else { str(v) + (if k == 5 { "0" } else { "" }) }
    tx(P(px0 - 8, y), lab, size: 7pt, anchor: "east")
  }
  for g in (10, 20, 30, 40, 50) {
    let x = px0 + (px1 - px0) * g / 50
    ln(P(x, py0), P(x, py1), thick: 0.4pt, fill: rgb("#dddddd"))
    tx(P(x, py1 + 10), str(g), size: 7pt)
  }
  // 纵轴标题（竖排）
  draw.content(P(48, (py0 + py1) / 2), text(size: 8pt, rotate(-90deg, reflow: true)[等位基因频率]), anchor: "center")
  // 10 条随机漂变轨迹
  for line in range(10) {
    let v = 0.5
    let pts = ()
    for gen in range(0, 51) {
      if gen > 0 {
        // 反射边界：随机步长后截断到 [0,1]
        if v > 0.0 and v < 1.0 {
          v = v + sigma * step(line + 1 + sigma * 1000, gen)
          v = calc.max(0.0, calc.min(1.0, v))
        }
      }
      pts.push(P(px0 + (px1 - px0) * gen / 50, py1 - v * (py1 - py0)))
    }
    for i in range(pts.len() - 1) {
      draw.line(pts.at(i), pts.at(i + 1), stroke: (paint: palette.at(line), thickness: 0.9pt))
    }
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(612, 1047), fill: white, stroke: none)

  panel(38, "Population n=20", 0.11)
  panel(387, "Population n=200", 0.045)
  panel(738, "Population n=2000", 0.018)
  tx(P(305, 1038), "Generations", size: 9pt, weight: "bold")
})
