// =====================================================================
// 图 4.12 —— 细菌基因组动态（全基因组扩展/缩减的系统发育树）
// 原图：pipeline_typst/bacterialgenomes/figures/fig4.12.png（1280×720）
// 放射状系统发育树：外环颜色表示基因丢失/获得趋势（蓝=扩展，红=缩减，
// 绿/黄为中间类群），标签标出 Burkholderia、Staphylococcus 等支系。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1280
#set page(width: W * 1cm, height: 720 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let pr(k) = calc.abs(calc.rem(calc.sin(k * 12.9898 + 4.2) * 43758.5453, 1.0))

#context canvas({
  draw.rect(P(0, 0), P(1280, 720), fill: white, stroke: none)
  let cx = 600
  let cy = 360
  // 主干与放射叶片（大量短枝）
  let n = 260
  for i in range(n) {
    let a = i / n * 360
    let r0 = 35 + 55 * pr(i * 3 + 1)
    let r1 = r0 + 110 * pr(i * 7 + 2)
    let r2 = 285 + 18 * pr(i * 11)
    let p0 = (cx + r0 * calc.cos(a * 1deg), cy - r0 * calc.sin(a * 1deg))
    let p1 = (cx + r1 * calc.cos(a * 1deg), cy - r1 * calc.sin(a * 1deg))
    let p2 = (cx + r2 * calc.cos(a * 1deg), cy - r2 * calc.sin(a * 1deg))
    draw.line(P(..p0), P(..p1), stroke: 0.35pt + rgb("#444444"))
    draw.line(P(..p1), P(..p2), stroke: 0.45pt + rgb("#222222"))
  }
  // 内部枝（随机连接）
  for k in range(380) {
    let a = pr(k * 5 + 1) * 360
    let r = 60 + 200 * pr(k * 9 + 4)
    let x1 = cx + r * calc.cos(a * 1deg)
    let y1 = cy - r * calc.sin(a * 1deg)
    let x2 = cx + (r + 18) * calc.cos((a + 4) * 1deg)
    let y2 = cy - (r + 18) * calc.sin((a + 4) * 1deg)
    draw.line(P(x1, y1), P(x2, y2), stroke: 0.3pt + rgb("#555555"))
  }
  // 外环彩色弧段（蓝/红/绿/黄）
  let segs = (
    (2, 48, rgb("#2f6fd0")), (55, 100, rgb("#2e9e44")), (108, 150, rgb("#e8b100")),
    (158, 205, rgb("#d62728")), (212, 255, rgb("#2f6fd0")), (262, 300, rgb("#2e9e44")),
    (305, 342, rgb("#d62728")), (346, 358, rgb("#e8b100")),
  )
  for (a0, a1, col) in segs {
    let prev = none
    for i in range(0, int(a1 - a0) + 1) {
      let a = (a0 + i) * 1deg
      let xx = cx + 320 * calc.cos(a)
      let yy = cy - 320 * calc.sin(a)
      if prev != none { draw.line(P(..prev), P(xx, yy), stroke: 3.2pt + col) }
      prev = (xx, yy)
    }
  }
  // 支系标注
  for (x, y, txt, col) in (
    (200, 290, "Burkholderia", rgb("#2f6fd0")),
    (230, 430, "Staphylococcus", rgb("#d62728")),
    (880, 300, "Mycobacterium", rgb("#2e9e44")),
    (930, 480, "Streptococcus", rgb("#d62728")),
    (620, 690, "Bacillus", rgb("#e8b100")),
  ) {
    draw.content(P(x, y), text(size: 9pt, weight: "bold", fill: col)[#txt], anchor: "center")
  }
})
