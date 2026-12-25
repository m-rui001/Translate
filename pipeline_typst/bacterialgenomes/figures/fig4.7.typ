// =====================================================================
// 图 4.7 —— 霍乱弧菌中的霍乱毒素（基因组片段与 GC 含量）
// 原图：pipeline_typst/bacterialgenomes/figures/fig4.7.png（1571×355）
// 顶部为局部 GC 含量曲线（窗口 120 bp）与基因组平均值；下方为基因轨道，
// ctxA/ctxB 以青色高亮，位于 GC 含量异常低的区域。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 1571
#set page(width: W * 1cm, height: 355 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 确定性的 GC 曲线（模拟原图锯齿与低谷；中心约 47%，ctx 区域下探至 ~38%）
#let gcv(t) = {
  let base = 47 + 5.5 * calc.sin(t * 9.0 + 0.8) + 3.0 * calc.sin(t * 31.0) + 2.2 * calc.sin(t * 73.0 + 1.3)
  // ctxA/ctxB 附近（t ≈ 0.48–0.56）的明显低谷
  let dip = if t > 0.40 and t < 0.66 { -9 * calc.pow(calc.sin((t - 0.40) / 0.26 * 180deg), 2) } else { 0 }
  base + dip
}

#context canvas({
  draw.rect(P(0, 0), P(1571, 355), fill: white, stroke: none)
  // 顶部标题与刻度
  draw.content(P(4, 8), text(size: 8.5pt)[GC 含量（%） 窗口大小：120], anchor: "north-west")
  draw.content(P(1562, 20), text(size: 7.5pt)[60.0], anchor: "east")
  // 绘图区：y 22..110 映射 GC 35..60
  let yg(v) = 110 - (v - 35) / 25 * (110 - 22)
  // 灰色边框线
  draw.line(P(0, 18), P(1571, 18), stroke: 0.5pt + rgb("#cccccc"))
  draw.line(P(0, 110), P(1571, 110), stroke: 0.5pt + rgb("#cccccc"))
  // GC 曲线
  let n = 620
  let prev = none
  for i in range(n + 1) {
    let t = i / n
    let xx = 2 + t * 1567
    let yy = yg(gcv(t))
    if prev != none { draw.line(P(..prev), P(xx, yy), stroke: 0.6pt + rgb("#222222")) }
    prev = (xx, yy)
  }
  // 基因组平均值线
  draw.line(P(0, yg(47.4)), P(1571, yg(47.4)), stroke: 0.8pt + rgb("#555555"))

  // 坐标刻度（下方）
  let labs = ("1559200", "1559600", "1560000", "1560400", "1560800", "1561200", "1561600", "1562000",
    "1562400", "1562800", "1563200", "1563600", "1564000", "1564400", "1564800", "1565200", "1565600",
    "1566000", "1566400", "1566800", "1567200", "1567600", "1568000", "1568400", "1568800", "1569200",
    "1569600", "1570000", "1570400", "1570800", "1571200", "1571600", "1572000", "1572400", "1572800",
    "1573200", "1573600", "1574000", "1574400", "1575200")
  for i in range(labs.len()) {
    let x = 5 + i * 40.2
    draw.line(P(x, 176), P(x, 180), stroke: 0.4pt)
    draw.content(P(x + 3, 186), text(size: 4.8pt)[#(labs.at(i))], anchor: "north-west")
  }

  // 基因轨道（三条灰色轨道，用密集竖线表示基因）
  for row in (0, 1, 2) {
    let y0 = 128 + row * 24
    draw.rect(P(0, y0), P(1571, y0 + 16), fill: rgb("#eeeeee"), stroke: none)
    let prevx = -100
    for k in range(420) {
      let xx = 8 + k * 3.72 + calc.rem(k * 17 + row * 7, 5) * 0.6
      if calc.rem(k * 31 + row * 13, 11) < 6 and xx - prevx > 4 {
        draw.line(P(xx, y0 + 1), P(xx, y0 + 15), stroke: 0.5pt + rgb("#222222"))
        prevx = xx
      }
    }
  }
})
