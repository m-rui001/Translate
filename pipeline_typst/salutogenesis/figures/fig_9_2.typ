// =====================================================================
// 图 9.2 —— 认识论视角下的健康生成论（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_9_2.png（1500×1606 px）
//
// 六个深蓝色圆形节点围成六边形：Knowledge（顶）、Health literacy（右上）、
// A way of relating to others（右下）、Learning（底）、
// WIL-Work-integrated learning（左下）、Culture（左上）；
// 灰色块状箭头沿顺时针方向相连，中心为大写 “EPISTEMOLOGY”。
// 坐标沿用原图像素。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 1606
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-circle = rgb("#546787")
#let c-arrow = rgb("#B3B4B9")
#let c-ink = rgb("#2E2E2E")

// 灰色块状箭头：从 (x0,y0) 指向 (x1,y1)
#let block-arrow(x0, y0, x1, y1, tw: 64, hw: 100, hl: 58) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let vx = -uy
  let vy = ux
  let bx = x1 - ux * hl
  let by = y1 - uy * hl
  let pts = (
    (x0 + vx * tw / 2, y0 + vy * tw / 2),
    (bx + vx * tw / 2, by + vy * tw / 2),
    (bx + vx * hw / 2, by + vy * hw / 2),
    (x1, y1),
    (bx - vx * hw / 2, by - vy * hw / 2),
    (bx - vx * tw / 2, by - vy * tw / 2),
    (x0 - vx * tw / 2, y0 - vy * tw / 2),
  )
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: c-arrow, stroke: none)
}

// 圆形节点 + 白色居中文字（可多行）
#let node(x, y, rows) = {
  draw.circle(P(x, y), radius: 175 * u, fill: c-circle, stroke: none)
  let n = rows.len()
  let step = 46
  let y0 = y - (n - 1) * step / 2
  for (i, body) in rows.enumerate() {
    draw.content(
      P(x, y0 + i * step),
      text(font: ("Calibri", "Arial"), size: 12.5pt, fill: white, body),
      anchor: "center",
    )
  }
}

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 六个节点 ----
  node(756, 178, ([知识],))
  node(1321, 545, ([健康], [素养]))
  node(1321, 1088, ([与他人], [建立联系], [的方式]))
  node(756, 1430, ([学习],))
  node(175, 1086, ([WIL-], [工作], [整合], [学习]))
  node(175, 541, ([文化],))

  // ---- 顺时针灰色箭头 ----
  block-arrow(1045, 240, 1158, 342)     // Knowledge → Health literacy
  block-arrow(1321, 768, 1321, 878)     // Health literacy → A way of relating to others
  block-arrow(1152, 1285, 1042, 1385)   // A way of relating → Learning
  block-arrow(450, 1382, 342, 1280)     // Learning → WIL
  block-arrow(175, 878, 175, 768)       // WIL → Culture
  block-arrow(348, 338, 456, 228)       // Culture → Knowledge

  // ---- 中心标题 ----
  draw.content(
    P(756, 810),
    text(font: ("Calibri", "Arial"), size: 17pt, fill: c-ink)[认识论],
    anchor: "center",
  )
})
