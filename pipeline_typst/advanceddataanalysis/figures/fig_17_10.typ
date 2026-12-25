// 图 17.10：按一年中的天数列出的期望降水（各簇均值水平条带），附原图 R 代码
#set page(width: 11cm, height: (11 * 1022 / 873) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 873
#let H = 1022
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let X(day) = 133.0 + (day - 1) * (660.0 / 365.0)
#let Y(v) = 755.0 - v * 3.15
// 各簇的期望降水水平（从原图点带量取）
#let levels = (0.0, 2.5, 4.5, 7.0, 11.5, 15.5, 25.5, 43.5, 65.5, 107.5, 195.0)
#let counts = (360, 340, 330, 300, 290, 280, 270, 250, 240, 210, 150)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(113, 111), P(810, 762), stroke: 0.9pt + ink)
  // x 轴：每 30 天一个刻度，标注 1,31,...,331
  for k in range(0, 12) {
    let day = 1 + k * 30
    let px = X(day)
    draw.line(P(px, 762), P(px, 777), stroke: 0.8pt + ink)
    draw.content(P(px, 790), text(size: 8.5pt, fill: ink, str(day)), anchor: "center")
  }
  // y 轴刻度
  for (v, lab) in ((0, [0]), (50, [50]), (100, [100]), (150, [150]), (200, [200])) {
    draw.line(P(113, Y(v)), P(98, Y(v)), stroke: 0.8pt + ink)
    draw.content(P(82, Y(v)), text(size: 8.5pt, fill: ink, rotate(-90deg, reflow: true, lab)), anchor: "center")
  }
  draw.content(P(462, 852), text(size: 10pt)[一年中的第几天], anchor: "center")
  draw.content(P(42, 435), text(size: 10pt, rotate(-90deg, reflow: true)[期望降水量（1/100 英寸）]), anchor: "center")
  // 每一水平上的小圆点（点带；高值带较稀疏）
  for (j, lv) in levels.enumerate() {
    let n = counts.at(j)
    for i in range(0, n) {
      // 确定性采样，留出若干间隙
      let day = 1 + calc.floor(rnd(i * 7 + j * 131 + 1) * 365)
      // 中间某些日期段（约 45–65 与 210–230 天）点稍稀
      if rnd(i + j * 17) > 0.25 {
        draw.circle(P(X(day), Y(lv)), radius: 0.45pt, fill: ink, stroke: none)
      }
    }
  }
  // 原图下方 R 代码
  let code = (
    "plot(x=snoqualmie.classes$day, y=snoqualmie.classes$class,",
    "     xlim=c(1,366),ylim=range(snoq.k9$mu),xaxt=\"n\",",
    "     xlab=\"Day of year\",ylab=\"Expected precipitation (1/100 inch)\",",
    "     pch=16,cex=0.2)",
    "axis(1,at=1+(0:11)*30)"
  )
  for (i, line) in code.enumerate() {
    draw.content(P(16, 892 + i * 24), box(width: 840 * u * 1cm, text(font: "Consolas", size: 8.2pt, line)), anchor: "north-west")
  }
})
