// =====================================================================
// 图 4.12 —— 三个数据源（A、B、C）的输出置信区间与冲突示意
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-12.png（658×558 px）
// 画面：横轴“数据源”（A、B、C），纵轴“数据源输出”。
//   每个数据源画一个空心圆（中心估计）与带端帽的竖直置信区间；
//   A 与 C 的两条水平虚线之间用双向箭头标出冲突（A 与 B/C 之间不一致）；
//   “置信区间”引线指向 B 的上下端帽，“数值”引线指向 B 的中心圆点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 658
#set page(width: 12cm + 0.50 * 1cm, height: 558 * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 实心三角箭头头部
#let head(x, y, tx, ty, size: 17) = {
  let dx = tx - x
  let dy = ty - y
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let px = -uy
  let py = ux
  let bx = tx - ux * size
  let by = ty - uy * size
  let hw = size * 0.32
  draw.line(
    P(tx, ty),
    P(bx + px * hw, by + py * hw),
    P(bx - px * hw, by - py * hw),
    close: true,
    fill: c-ink,
    stroke: none,
  )
}

// 一个数据源：中心圆圈 + 误差棒上下端 cap（像素坐标）
#let source-point(cx, cy, ytop, ybot, cap: 11) = {
  draw.line(P(cx, ytop), P(cx, ybot), stroke: 1.2pt + c-ink)
  draw.line(P(cx - cap, ytop), P(cx + cap, ytop), stroke: 1.2pt + c-ink)
  draw.line(P(cx - cap, ybot), P(cx + cap, ybot), stroke: 1.2pt + c-ink)
  draw.circle(P(cx, cy), radius: 8 * u, fill: white, stroke: 1.2pt + c-ink)
}

#canvas({
  draw.rect(P(0, 0), P(658, 558), fill: white, stroke: none)

  // --- 1. 坐标轴（带实心箭头）---
  draw.line(P(18, 465), P(612, 465), stroke: 1.2pt + c-ink)
  head(590, 465, 632, 465)
  draw.line(P(42, 465), P(42, 36), stroke: 1.2pt + c-ink)
  head(42, 58, 42, 15)

  // --- 2. 三个数据源 ---
  source-point(155, 368, 316, 420)
  source-point(318, 173, 136, 207)
  source-point(494, 201, 166, 236)

  // --- 3. 水平虚线与双向冲突箭头 ---
  draw.line(P(155, 316), P(492, 316), stroke: (paint: c-ink, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(420, 236), P(492, 236), stroke: (paint: c-ink, thickness: 0.9pt, dash: "dashed"))
  // 双向箭头：x=445，从 y=236 到 y=316
  draw.line(P(445, 240), P(445, 312), stroke: 1.2pt + c-ink)
  head(445, 250, 445, 233)
  head(445, 302, 445, 319)

  // --- 4. 引线 ---
  // “置信区间” → B 的上下端帽
  draw.line(P(203, 97), P(318, 136), stroke: 0.9pt + c-ink)
  draw.line(P(203, 97), P(318, 207), stroke: 0.9pt + c-ink)
  // “数值” → B 的中心圆点
  draw.line(P(406, 112), P(331, 166), stroke: 0.9pt + c-ink)

  // --- 5. 文字 ---
  draw.content(P(138, 82), text(size: 12pt)[置信区间], anchor: "center")
  draw.content(P(448, 106), text(size: 12pt)[数值], anchor: "center")
  draw.content(P(162, 270), text(size: 12pt)[冲突：], anchor: "west")
  draw.content(P(178, 300), text(size: 12pt)[$A$ 与 $B \/ C$], anchor: "west")

  // 横轴刻度标签 A/B/C
  draw.content(P(155, 496), text(size: 13pt, style: "italic")[A], anchor: "center")
  draw.content(P(318, 496), text(size: 13pt, style: "italic")[B], anchor: "center")
  draw.content(P(494, 496), text(size: 13pt, style: "italic")[C], anchor: "center")

  // 轴标题
  draw.content(P(285, 548), text(size: 13pt)[数据源], anchor: "center")
  draw.content(P(15, 245), text(size: 13pt, rotate(-90deg, reflow: true)[数据源输出]), anchor: "center")
})
