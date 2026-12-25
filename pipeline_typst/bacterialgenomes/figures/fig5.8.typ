// =====================================================================
// 图 5.8 —— 补偿 H-NS 基因沉默系统缺失的机制
// 原图：pipeline_typst/bacterialgenomes/figures/fig5.8.png（1280×720）
// (A) 沙门氏菌中 ΔstpA、ΔSPI-1、ΔSPI-2、ΔSPI-1/2 等突变对 H-NS 缺失的补偿；
// (B) 大肠杆菌中以 ori 为中心约 40% 染色体的重复补偿 Δhns ΔstpA 缺陷。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1280
#set page(width: W * 1cm, height: 720 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let pr(k) = calc.abs(calc.rem(calc.sin(k * 12.9898 + 5.5) * 43758.5453, 1.0))

#context canvas({
  draw.rect(P(0, 0), P(1280, 720), fill: white, stroke: none)

  // ================= (A) =================
  draw.content(P(14, 18), text(size: 12pt, weight: "bold")[A], anchor: "north-west")
  // 四条基因组轨道（弧线简化：水平轨道 + 彩色块）
  let tracks = (
    ("野生型", 120, rgb("#7f7f7f"), (0.10, 0.32), (0.45, 0.58), (0.70, 0.86)),
    ("ΔstpA", 246, rgb("#7f7f7f"), (0.10, 0.32), (0.45, 0.58), (0.70, 0.86)),
    ("ΔSPI-1", 372, rgb("#7f7f7f"), (0.10, 0.32), none, (0.70, 0.86)),
    ("ΔSPI-1 ΔSPI-2", 498, rgb("#7f7f7f"), (0.10, 0.32), none, none),
  )
  for (name, yy, col, r1, r2, r3) in tracks {
    draw.content(P(70, yy), text(size: 10pt)[#name], anchor: "east")
    draw.rect(P(100, yy - 12), P(640, yy + 12), fill: rgb("#eeeeee"), stroke: 0.8pt + rgb("#888888"))
    // 圆形染色体弧段：SPI-1/SPI-2 用浅色块表示
    draw.rect(P(100 + r1.at(0) * 540, yy - 12), P(100 + r1.at(1) * 540, yy + 12), fill: rgb("#9ecae1"), stroke: none)
    if r2 != none { draw.rect(P(100 + r2.at(0) * 540, yy - 12), P(100 + r2.at(1) * 540, yy + 12), fill: rgb("#fdae6b"), stroke: none) }
    if r3 != none { draw.rect(P(100 + r3.at(0) * 540, yy - 12), P(100 + r3.at(1) * 540, yy + 12), fill: rgb("#a1d99b"), stroke: none) }
  }
  // 噬菌体/P22 介导的转导箭头（示意）
  draw.line(P(780, 120), P(700, 120), stroke: 1pt)
  draw.line(P(700, 120), P(712, 114), stroke: 1pt)
  draw.line(P(700, 120), P(712, 126), stroke: 1pt)

  // 右侧：染色体圆环（ori 中心约 3.9e06，约 40% 重复）
  draw.content(P(880, 50), text(size: 11pt)[Δhns ΔstpA], anchor: "center")
  let cx = 980
  let cy = 210
  let r = 86
  let prev = none
  for i in range(0, 361) {
    let a = i * 1deg
    let xx = cx + r * calc.cos(a)
    let yy = cy - r * calc.sin(a)
    if prev != none {
      let col = if (i > 120 and i < 250) { rgb("#d62728") } else { rgb("#333333") }
      draw.line(P(..prev), P(xx, yy), stroke: 5pt + col)
    }
    prev = (xx, yy)
  }
  draw.content(P(cx, cy), text(size: 9pt)[ori], anchor: "center")
  draw.line(P(cx, cy - r - 6), P(cx, cy - r + 8), stroke: 1.5pt)
  draw.content(P(cx, cy + r + 20), text(size: 9pt)[ter], anchor: "center")

  // ================= (B) =================
  draw.content(P(14, 370), text(size: 12pt, weight: "bold")[B], anchor: "north-west")
  // 坐标轴
  let bx(v) = 120 + (v - 1.5) / 3.2 * (820 - 120)
  let by(v) = 680 - v / 7 * (680 - 420)
  draw.line(P(120, 420), P(120, 680), stroke: 1pt)
  draw.line(P(120, 680), P(820, 680), stroke: 1pt)
  for v in (2, 3, 4, 5, 6) {
    draw.line(P(bx(v), 680), P(bx(v), 674), stroke: 0.8pt)
    if v == 4 { draw.content(P(bx(v), 696), text(size: 9pt)[4e06], anchor: "center") } else { draw.content(P(bx(v), 696), text(size: 9pt)[#v], anchor: "center") }
  }
  for v in (0, 2, 4, 6) {
    draw.line(P(120, by(v)), P(126, by(v)), stroke: 0.8pt)
    draw.content(P(114, by(v)), text(size: 9pt)[#v], anchor: "east")
  }
  draw.content(P(470, 714), text(size: 10pt)[染色体位置（Mb）], anchor: "center")
  draw.content(P(60, 550), text(size: 10pt, rotate(-90deg, reflow: true)[归一化读段深度]), anchor: "center")
  // 曲线：ori 附近升高约 1.8 倍的重复
  let prev = none
  for i in range(0, 161) {
    let t = i / 160
    let xx = 120 + t * 700
    let yy = 500 + 90 * calc.exp(-calc.pow((xx - 470) / 120, 2)) + 14 * calc.sin(i * 0.8) + 10 * (pr(i) - 0.5)
    if prev != none { draw.line(P(..prev), P(xx, yy), stroke: 1pt + rgb("#333333")) }
    prev = (xx, yy)
  }
  draw.line(P(120, 500), P(820, 500), stroke: 0.7pt + rgb("#888888"))
  // 右侧基因/突变注释
  draw.content(P(900, 420), text(size: 9pt)[基因], anchor: "north-west")
})
