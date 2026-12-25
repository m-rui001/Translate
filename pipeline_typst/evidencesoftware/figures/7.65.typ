// =====================================================================
// 图 7.65 —— 各 Linux 内核版本之间的相似度矩阵（下三角热图 + 色标）
// 原图：figures/7.65.png（747×887 px）
// 轴：1.2.0、2.2.20、2.6.18.3；顶部色标 0.0–1.0（红→黄→绿→蓝→紫）；
// 标题：Linux版本。色块按原图近似分布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.5
#let u = W / 747
#set page(width: W*1cm, height: 887 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let cols = (rgb("#E04040"), rgb("#E8A020"), rgb("#80D040"), rgb("#20C0A0"), rgb("#20A0D0"), rgb("#4060D0"), rgb("#8040C0"), rgb("#C040B0"))

#context canvas({
  draw.rect(P(0, 0), P(747, 887), fill: white, stroke: none)
  // 色标（0–1.0，刻度 0/0.2/0.4/0.6/0.8/1.0）
  let cbx = 380; let cbw = 252
  for i in range(8) {
    let x = cbx + i * cbw / 8
    draw.rect(P(x, 70), P(x + cbw / 8, 95), fill: cols.at(i), stroke: none)
  }
  draw.rect(P(cbx, 70), P(cbx + cbw, 95), stroke: 0.8pt + K)
  for (v, lab) in ((0, "0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) {
    let x = cbx + v * cbw
    draw.line(P(x, 95), P(x, 101), stroke: 0.6pt + K)
    draw.content(P(x, 58), text(size: 7.5pt)[#lab], anchor: "center")
  }
  // 下三角绘图区
  let x0 = 300; let y0 = 150; let s = 46
  // 坐标轴与刻度
  draw.line(P(x0, y0), P(x0, y0 + 9 * s), stroke: 1pt + K)
  draw.line(P(x0, y0 + 9 * s), P(x0 + 9 * s, y0 + 9 * s), stroke: 1pt + K)
  for (i, t) in ((0, "1.2.0"), (5, "2.2.20"), (8, "2.6.18.3")) {
    draw.content(P(x0 + i * s, y0 + 9 * s + 24), text(size: 8.5pt)[#t], anchor: "center")
    draw.content(P(x0 - 30, y0 + i * s), text(size: 8.5pt)[#t], anchor: "east")
  }
  draw.content(P(500, 850), [Linux 版本], anchor: "center")
  // 下三角彩色格子（9×9）
  for r in range(9) {
    for c in range(r + 1) {
      let val = if r < 3 { 0.1 + 0.2 * (c / 9) } else if r < 6 { 0.35 + 0.35 * (c / 9) } else { 0.55 + 0.4 * (calc.rem(c + r, 7) / 7) }
      let ci = calc.min(7, int(val * 8))
      let x = x0 + c * s
      let y = y0 + (8 - r) * s
      draw.rect(P(x, y), P(x + s, y + s), fill: cols.at(ci), stroke: 0.3pt + rgb("#666666"))
    }
  }
})
