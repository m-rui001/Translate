// =====================================================================
// 图 15.2  两种 EOP 位置下的 All-Time Buy 阴影区域（左：EOP≈18 晚；右：EOP=8 早）
// 原图：fig_15_2.png（990×361 px）。两面板同一 Observed Spare Part Demand
// 蓝色曲线，阴影为 EOP 之后的一段。坐标按原图像素定位：
// 绘图区左面板 x 80..439、y 28..268（v=0 在 y=268，2.4 px/单位），
// 右面板整体偏移 +514；标题、图例、All-Time Buy 框与标号互不重叠。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let u = W / 990
#let H = 361
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.4pt, lang: "zh")
#let blue = rgb("#4a90d9")
#let grid = luma(230)

#let interp(x, pts) = {
  if x <= pts.at(0).at(0) { return pts.at(0).at(1) }
  for i in range(pts.len() - 1) {
    let a = pts.at(i); let b = pts.at(i + 1)
    if x <= b.at(0) {
      let t = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + (b.at(1) - a.at(1)) * t
    }
  }
  pts.at(pts.len() - 1).at(1)
}
#let demand = ((0, 0), (4, 0), (6, 1), (9, 10), (11.5, 22), (13, 27), (15, 26), (18, 20), (21, 14), (24, 9), (27, 5), (30, 3), (34, 1), (36, 0))

#canvas({
  draw.rect(P(0, 0), P(990, 361), fill: white, stroke: none)
  let panel(ox, eop-x, shade-x2) = {
    // 映射：x=0 → ox+80，10.25 px/年；v=0 → y=268，2.4 px/单位
    let X(x) = ox + 80 + x * 10.25
    let Y(v) = 268 - v * 2.4
    // 网格：纵向每 5 年、横向每 25 单位（含次网格）
    for k in range(0, 8) {
      draw.line(P(X(k * 5), 18), P(X(k * 5), 307), stroke: 0.35pt + grid)
    }
    for k in range(0, 10) {
      draw.line(P(ox + 80, 28 + k * 29.8), P(ox + 439, 28 + k * 29.8), stroke: 0.35pt + grid)
    }
    // 阴影：EOP 之后到 shade-x2（曲线下方）
    let sh = ()
    let n = 40
    for i in range(n + 1) {
      let x = eop-x + (shade-x2 - eop-x) * i / n
      sh.push(P(X(x), Y(interp(x, demand))))
    }
    sh.push(P(X(shade-x2), Y(0)))
    sh.push(P(X(eop-x), Y(0)))
    draw.line(..sh, close: true, fill: rgb("#a9d0ea"), stroke: none)
    // 需求曲线
    let pts = ()
    for i in range(0, 201) {
      let x = i / 201 * 36
      pts.push(P(X(x), Y(interp(x, demand))))
    }
    draw.line(..pts, stroke: 1.4pt + blue)
    // 绘图框
    draw.rect(P(ox + 62, 18), P(ox + 457, 307), stroke: 0.7pt + black)
    // 坐标刻度
    for x in (0, 10, 20, 30) {
      draw.content(P(X(x), 316), text(size: 4.2pt)[#x], anchor: "center")
    }
    for v in (0, 25, 50, 75, 100) {
      draw.content(P(ox + 54, Y(v)), text(size: 4.2pt)[#v], anchor: "east")
    }
    draw.content(P(ox + 259.5, 337), text(size: 4.8pt)[年份], anchor: "center")
    draw.content(P(ox + 24, 162), text(size: 4.8pt, rotate(-90deg)[需求]), anchor: "center")
    // 标题与图例（标题居中于原图 x≈306，图例在标题下方一行）
    draw.content(P(ox + 306, 42), text(size: 4.8pt)[需求曲线], anchor: "center")
    draw.line(P(ox + 287, 71), P(ox + 315, 71), stroke: 1.3pt + blue)
    draw.content(P(ox + 320, 69), text(size: 4.2pt)[观测备件需求], anchor: "west")
    // SOP/EOP/EDO 标签框（压在基线上 y 265..285）
    let tag(cx, t) = {
      draw.rect(P(cx - 16, 265), P(cx + 16, 285), fill: white, stroke: 0.7pt + black, radius: 3pt)
      draw.content(P(cx, 275), text(size: 4.2pt)[#t], anchor: "center")
    }
    tag(X(0), [SOP]); tag(X(eop-x), [EOP]); tag(X(35), [EDO])
    // All-Time Buy 框与引线（框位于图例下方、曲线上方）
    draw.line(P(ox + 296, 159), P(ox + 270, 252), stroke: 0.8pt + black)
    draw.rect(P(ox + 256, 139), P(ox + 334, 159), fill: white, stroke: 0.7pt + black, radius: 3pt)
    draw.content(P(ox + 295, 149), text(size: 4.2pt)[全生命周期采购], anchor: "center")
  }
  // 左：EOP=18，阴影 18..23；右：EOP=8，阴影 8..23
  panel(0, 18, 23)
  panel(514, 8, 23)
})
