// =====================================================================
// 图 2.6 —— 弹簧-质量-阻尼器集总系统（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_6.png（543×546 px）
//
// 天花板下并联：左侧弹簧 k，右侧黏性阻尼器 R_m，共同连接质量块 m；
// 下方虚线框表示位移后的质量块，右侧标出 +z 方向与参考平衡位置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 543
#let H = 546
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.4pt)

// 垂直弹簧
#let spring-v(x0, y0, y1, n, r: 20) = {
  let lead = 8
  let ya = y0 + lead
  let yb = y1 - lead
  let pts = ((x0, y0),)
  let steps = n * 40
  for i in range(steps + 1) {
    let t = i / steps
    let th = 2 * calc.pi * n * t
    let y = ya + (yb - ya) * t - r * 0.60 * calc.sin(th)
    let x = x0 + r * calc.cos(th)
    pts.push((x, y))
  }
  pts.push((x0, y1))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 天花板 ----------
  draw.line(P(0, 18), P(400, 18), stroke: st)
  for i in range(16) {
    let xx = 10 + i * 25
    draw.line(P(xx, 18), P(xx - 16, 3), stroke: st)
  }

  // ---------- 左侧弹簧 k ----------
  draw.line(P(112, 18), P(112, 55), stroke: st)
  spring-v(112, 55, 300, 5)
  draw.line(P(112, 300), P(112, 335), stroke: st)
  draw.content(P(48, 200), text(size: 11pt, fill: ink, $k$), anchor: "center")

  // ---------- 右侧阻尼器 R_m ----------
  // 活塞杆（上端接天花板）
  draw.line(P(290, 18), P(290, 188), stroke: st)
  // 阻尼器缸体（开口向上的 U 形）
  draw.line(P(243, 160), P(243, 250), stroke: st)
  draw.line(P(337, 160), P(337, 250), stroke: st)
  draw.line(P(243, 250), P(337, 250), stroke: st)
  // 缸底与质量块之间的连接杆
  draw.line(P(290, 250), P(290, 335), stroke: st)
  // 活塞板（位于缸体内）
  draw.line(P(265, 188), P(320, 188), stroke: st)
  draw.content(P(382, 216), text(size: 11pt, fill: ink, $R_m$), anchor: "center")

  // ---------- 质量块 m ----------
  draw.rect(P(48, 335), P(356, 462), stroke: st, fill: white)
  // 块内虚线（参考线）
  draw.line(P(52, 412), P(352, 412), stroke: (paint: ink, thickness: 1.2pt, dash: "dashed"))
  draw.content(P(168, 385), text(size: 11pt, fill: ink, $m$), anchor: "center")
  // 下方位移后的虚线块
  draw.line(P(48, 462), P(48, 540), stroke: (paint: ink, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(356, 462), P(356, 540), stroke: (paint: ink, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(48, 540), P(356, 540), stroke: (paint: ink, thickness: 1.2pt, dash: "dashed"))
  draw.content(P(168, 500), text(size: 11pt, fill: ink, $m$), anchor: "center")

  // ---------- 右侧 +z 与参考位置符号 ----------
  // 水平基准线
  draw.line(P(390, 335), P(535, 335), stroke: st)
  draw.line(P(390, 425), P(505, 425), stroke: st)
  // 从基准线向上的 +z 箭头
  draw.line(P(490, 335), P(535, 335), stroke: st)
  draw.line(P(535, 335), P(535, 205), stroke: st, mark: (end: "stealth", scale: 0.8))
  draw.content(P(510, 190), text(size: 10pt, fill: ink, $+z$), anchor: "center")
  // 三角形（平衡参考标记）
  draw.line(P(445, 352), P(420, 398), P(470, 398), close: true, stroke: st, fill: white)
  // 上下小箭头
  draw.line(P(445, 340), P(445, 348), stroke: st, mark: (end: "stealth", scale: 0.5))
  draw.line(P(445, 410), P(445, 422), stroke: st, mark: (end: "stealth", scale: 0.5))
})
