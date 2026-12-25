// 图 10.1：两个面板中两种策略适合度 w_A（实线）、w_B（虚线）及 w_C（实线）、w_D（虚线）随频率 p 的变化
#set page(width: 12.34cm, height: 7.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1378
#let H = 788
#let u = 12.34 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// Catmull-Rom 样条
#let sm(pts, n: 8) = {
  let out = ()
  let m = pts.len()
  for i in range(m - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, m - 1))
    for j in range(n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(m - 1))
  out
}

#let draw-cv(cv, stroke) = {
  let pts = ()
  for (x, y) in sm(cv) { pts.push(P(x, y)) }
  draw.line(..pts, stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 1 =================
  draw.line(P(37, 65), P(37, 667), stroke: 1.3pt + ink)
  draw.line(P(37, 667), P(631, 667), stroke: 1.3pt + ink)
  // 横轴刻度 0.0, 0.5, 1.0
  for (x, lab) in ((37, "0.0"), (333, "0.5"), (630, "1.0")) {
    draw.line(P(x, 667), P(x, 653), stroke: 1.2pt + ink)
    draw.content(P(x, 697), anchor: "center", text(size: 10pt, fill: ink)[#lab])
  }
  // w_A 实线：在三个交点间交替上下（负频率依赖）
  let wA = ((37, 309), (80, 330.5), (120, 344.5), (145, 351), (180, 355), (220, 356.5), (260, 356.5), (300, 355.5), (333, 351), (370, 355.5), (410, 355.5), (450, 355.5), (480, 355.5), (509, 351), (540, 357.5), (580, 369.5), (620, 386.5), (631, 389))
  let wB = ((37, 387), (80, 372.5), (120, 359), (145, 351), (180, 347), (220, 346.5), (260, 346.5), (300, 347), (333, 351), (370, 349.5), (410, 346.5), (450, 346.5), (480, 348), (509, 351), (540, 346.5), (580, 333.5), (620, 314.5), (631, 308))
  draw-cv(wA, 1.7pt + ink)
  draw-cv(wB, (paint: ink, thickness: 1.6pt, dash: (5pt, 3pt)))
  // 三个交点实心点
  for (x, y) in ((145, 351), (333, 351), (509, 351)) { draw.circle(P(x, y), radius: 8 * u, fill: ink, stroke: none) }
  draw.content(P(78, 488), anchor: "center", text(size: 11pt, fill: ink)[$w_A$])
  draw.content(P(78, 524), anchor: "center", text(size: 11pt, fill: ink)[$w_B$])
  draw.content(P(336, 22), anchor: "center", text(size: 14pt, fill: ink)[面板 1])
  draw.content(P(333, 762), anchor: "center", text(size: 12pt, fill: ink)[$p$])

  // ================= 面板 2 =================
  draw.line(P(748, 65), P(748, 667), stroke: 1.3pt + ink)
  draw.line(P(748, 667), P(1341, 667), stroke: 1.3pt + ink)
  for (x, lab) in ((748, "0.0"), (1047, "0.5"), (1341, "1.0")) {
    draw.line(P(x, 667), P(x, 653), stroke: 1.2pt + ink)
    draw.content(P(x, 697), anchor: "center", text(size: 10pt, fill: ink)[#lab])
  }
  // w_C 水平实线
  draw.line(P(748, 323.5), P(1341, 323.5), stroke: 1.7pt + ink)
  // w_D 递减虚线（先缓后陡）
  let wD = ((748, 93.5), (760, 94.5), (850, 97.5), (910, 106), (970, 124.5), (1030, 156), (1100, 214.5), (1165, 294.5), (1188, 322.5), (1195, 340), (1210, 369), (1225, 393.5), (1260, 468), (1270, 489), (1285, 518.5), (1300, 557.5), (1315, 597), (1330, 638), (1341, 663))
  draw-cv(wD, (paint: ink, thickness: 1.6pt, dash: (5pt, 3pt)))
  // 交点实心点
  draw.circle(P(1188, 323.5), radius: 8 * u, fill: ink, stroke: none)
  draw.content(P(806, 122), anchor: "center", text(size: 11pt, fill: ink)[$w_D$])
  draw.content(P(1047, 302), anchor: "center", text(size: 11pt, fill: ink)[$w_C$])
  draw.content(P(1047, 22), anchor: "center", text(size: 14pt, fill: ink)[面板 2])
  draw.content(P(1047, 762), anchor: "center", text(size: 12pt, fill: ink)[$p$])
})
