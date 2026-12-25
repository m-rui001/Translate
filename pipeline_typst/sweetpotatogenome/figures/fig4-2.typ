// 图 4.2：1992–2024 年 Ipomoea 研究中各类分子标记的使用频次（雷达图）
// 原图：figures/fig4-2.png（1074×850 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 13
#let PW = 1074
#let PH = 850
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let cx = 400
#let cy = 430
#let R = 280
#let axes = ("同工酶/RFLP\n（第一代）", "RAPD\n（第二代）", "AFLP\n（第二代）", "SSR\n（第二代）", "WGS\n（第三代）", "ddRADseq\n（第三代）", "DArTseq\n（第三代）", "SLAP-seq\n（第三代）")
// 每个系列的归一化半径（按 8 个轴）
#let series = (
  (rgb(60, 120, 190), ("1990–2000", (0.85, 0.70, 0.45, 0.35, 0.05, 0.02, 0.00, 0.00))),
  (rgb(235, 150, 50), ("2000–2010", (0.45, 0.60, 0.75, 0.70, 0.30, 0.20, 0.10, 0.02))),
  (rgb(70, 165, 95), ("2010–2020", (0.20, 0.30, 0.40, 0.80, 0.85, 0.45, 0.35, 0.25))),
  (rgb(205, 55, 55), ("2020–2024", (0.10, 0.15, 0.20, 0.65, 0.95, 0.40, 0.60, 0.70))),
)
#let pt(i, v) = {
  let a = (90 - i * 45) * 1deg
  (cx + R * v * calc.cos(a), cy - R * v * calc.sin(a))
}
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // 同心网格与辐条
  for ring in (0.25, 0.5, 0.75, 1.0) {
    let pts = range(0, 8).map(i => pt(i, ring))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, stroke: 0.5pt + rgb(190, 190, 190))
  }
  for i in range(0, 8) {
    let p = pt(i, 1.0)
    draw.line(P(cx, cy), P(p.at(0), p.at(1)), stroke: 0.6pt + rgb(160, 160, 160))
    let lp = pt(i, 1.16)
    draw.content(P(lp.at(0), lp.at(1)), text(size: 7.5pt, weight: "bold")[#axes.at(i)], anchor: "center")
  }
  for v in (0.25, 0.5, 0.75, 1.0) {
    draw.content(P(cx + 4, cy - R * v + 4), text(size: 6.5pt, fill: rgb(100, 100, 100))[#int(v * 100)], anchor: "west")
  }
  // 四个时期的折线多边形
  for (col, (lab, vals)) in series {
    let pts = range(0, 8).map(i => pt(i, vals.at(i)))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: col.transparentize(80%), stroke: 1.6pt + col)
    for p in pts { draw.circle(P(p.at(0), p.at(1)), radius: 2.6 * u, fill: col, stroke: none) }
  }
  // 图例
  draw.content(P(780, 300), text(size: 10pt, weight: "bold")[时间段], anchor: "west")
  for (k, (col, (lab, _))) in series.enumerate() {
    let y = 350 + k * 46
    draw.line(P(780, y), P(820, y), stroke: 2.5pt + col)
    draw.circle(P(800, y), radius: 4 * u, fill: col, stroke: none)
    draw.content(P(832, y), text(size: 9pt)[#lab], anchor: "west")
  }
  // 标题
  draw.content(P(400, 48), text(size: 12pt, weight: "bold")[按标记类型划分的研究数量], anchor: "center")
  draw.content(P(400, 810), text(size: 7.5pt, fill: rgb(90, 90, 90))[分子标记类型及其技术世代，1992–2024], anchor: "center")
})
