// =====================================================================
// 图 9.1 —— 六个 C：健康生成论的本体论视角（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_9_1.png（1004×246 px）
//
// 画面是一个概念流向图：Complexity → Conflict，再由 Conflict 分出
// Coherence 与 Chaos；Coherence 进一步分出 Civility 与 Coercion。
// 所有箭头为浅蓝填充、深蓝描边的块状箭头（与原图一致）。
// 坐标沿用原图像素（左上原点、y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let pw = 1004
#let ph = 246
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 颜色：浅蓝填充 + 深蓝描边，文字近黑
#let c-fill = rgb("#7BADD8")
#let c-edge = rgb("#3545A5")
#let c-ink = rgb("#111111")
#let arrow-stroke = stroke(paint: c-edge, thickness: 1.0pt)

// 块状箭头：从 (x0,y0) 指向 (x1,y1)，尾宽 tw、头宽 hw、头长 hl（像素单位）
#let block-arrow(x0, y0, x1, y1, tw: 9, hw: 21, hl: 20) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  // 垂直方向单位向量
  let vx = -uy
  let vy = ux
  // 箭头头部底边中心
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
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: c-fill, stroke: arrow-stroke)
}

// 文字样式：Arial/Calibri 常规，约 13.5 pt
#let label(body) = text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 13pt, fill: c-ink, body)

#canvas({
  // 白色满幅底板，固定页面包围盒
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 1. 五个块状箭头 ----
  // Complexity → Conflict（水平）
  block-arrow(190, 175, 289, 175)
  // Conflict → Coherence（右上）
  block-arrow(451, 155, 539, 98)
  // Conflict → Chaos（右下）
  block-arrow(452, 174, 539, 230)
  // Coherence → Civility（右上）
  block-arrow(754, 70, 842, 14)
  // Coherence → Coercion（右下）
  block-arrow(754, 89, 842, 146)

  // ---- 2. 六个“C”标签 ----
  draw.content(P(85.5, 175), label[复杂性], anchor: "center")
  draw.content(P(370.5, 171.5), label[冲突], anchor: "center")
  draw.content(P(646.5, 80.5), label[连贯性], anchor: "center")
  draw.content(P(624, 225.5), label[混沌], anchor: "center")
  draw.content(P(870, 22), label[文明礼貌], anchor: "west")
  draw.content(P(870, 132.5), label[强制], anchor: "west")
})
