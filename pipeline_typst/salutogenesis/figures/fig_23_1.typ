// =====================================================================
// 图 23.1 —— 积极心理构念、连贯感、社会系统与福祉的关系（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_23_1.png（1500×1030 px）
//
// 上方框：积极心理构念（乐观、感恩、宽恕、希望、好奇等）；
// 中央框：SOC（可理解性、可管理性、有意义性）；
// 左框：创伤与生活经历；右框：社会系统；下框：福祉。
// 四周以空心块状箭头指向中枢或由中枢输出。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 1030
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#141414")
#let box-stroke = stroke(paint: c-ink, thickness: 1.0pt)
#let arrow-stroke = stroke(paint: c-ink, thickness: 1.0pt)

// 矩形框
#let box(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), stroke: box-stroke, fill: white)

// 空心块状箭头：从 (x0,y0) 指向 (x1,y1)
#let block-arrow(x0, y0, x1, y1, tw: 16, hw: 34, hl: 24) = {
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
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: arrow-stroke)
}

#let txt(body, size: 10pt, weight: "regular") = text(
  font: ("Calibri", "Arial", "Noto Sans SC"), size: size, weight: weight, fill: c-ink, body,
)

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 四个外围框 + 中央 SOC 框 ----
  box(441, 5, 1081, 275)
  box(5, 392, 324, 640)
  box(448, 380, 1074, 652)
  box(1197, 401, 1494, 631)
  box(448, 757, 1074, 1024)

  // ---- 上方框：积极心理构念（左对齐 x=465）----
  draw.content(P(465, 80), txt[积极心理], anchor: "west")
  draw.content(P(465, 113), txt[构造], anchor: "west")
  draw.content(P(465, 155), txt[例如，乐观感恩。], anchor: "west")
  draw.content(P(465, 188), txt[宽恕、希望、好奇心等], anchor: "west")

  // ---- 左框：创伤与生活经历 ----
  draw.content(P(164.5, 503), txt[创伤、生命], anchor: "center")
  draw.content(P(164.5, 536), txt[经历], anchor: "center")

  // ---- 中央框：SOC 及其三成分 ----
  draw.content(P(759, 476), txt("SOC"), anchor: "center")
  draw.content(P(759, 514), txt[可理解性，], anchor: "center")
  draw.content(P(759, 552), txt[可管理性、意义], anchor: "center")

  // ---- 右框：社会系统 ----
  draw.content(P(1345.5, 503), txt[社交], anchor: "center")
  draw.content(P(1345.5, 536), txt[系统], anchor: "center")

  // ---- 下框：福祉 ----
  draw.content(P(759, 895), txt[幸福感], anchor: "center")

  // ---- 四个空心块状箭头 ----
  block-arrow(761, 305, 761, 356)       // 积极构念 → SOC（向下）
  block-arrow(761, 668, 761, 719)       // SOC → 福祉（向下）
  block-arrow(361, 516, 411, 516)       // 生活经历 → SOC（向右）
  block-arrow(1161, 516, 1110, 516)     // 社会系统 → SOC（向左）
})
