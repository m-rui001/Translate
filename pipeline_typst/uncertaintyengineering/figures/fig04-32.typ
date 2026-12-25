// =====================================================================
// 图 4.32 —— 三种假设下无量纲刚度 K⁺ 随频率 f 的变化（半对数坐标）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-32.png（841×650 px）
// 画面：
//   * 灰色实心圆曲线：参考 q = 0（低频 1.0，高频平台约 1.40）；
//   * 黑色空心圆曲线：第一假设 q = q(p)（低频 0.88，高频平台约 2.25）；
//   * 黑色实心圆曲线：第二假设 q = q(p, T)（从 0 经 S 形上升至平台约 1.27）；
//   水平点线为 1.4 参考线；右侧竖直箭头标注“降低的刚度”。
// 横轴为对数频率（10^-4..10^-1 Hz）；15 个采样点的像素坐标均由原图量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 841
#set page(width: 14cm, height: 650 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray = rgb("#d8d8d8")

// 各曲线在 15 个采样点处的像素坐标（x=98+50k）
#let xs = (98, 148, 198, 248, 298, 348, 398, 448, 498, 548, 598, 648, 698, 748, 798)
#let ys-gray = (326, 326, 326, 326, 326, 326, 324, 312, 280, 248, 241, 241, 241, 241, 240)
#let ys-open = (352, 352, 352, 352, 352, 352, 347, 334, 249, 134, 69, 64, 60, 60, 60)
#let ys-fill = (535, 533, 526, 502, 444, 363, 287, 271, 270, 270, 268, 269, 269, 269, 268)

// 折线绘制
#let poly(ys, st) = {
  let pts = ()
  for (i, x) in xs.enumerate() {
    pts.push(P(x, ys.at(i)))
  }
  draw.line(..pts, stroke: st)
}
// 标记点绘制
#let markers(ys, filled: false, gray: false) = {
  for (i, x) in xs.enumerate() {
    let y = ys.at(i)
    if gray {
      draw.circle(P(x, y), radius: 7 * u, fill: c-gray, stroke: none)
    } else if filled {
      draw.circle(P(x, y), radius: 7 * u, fill: c-ink, stroke: none)
    } else {
      draw.circle(P(x, y), radius: 7 * u, fill: white, stroke: 1.5pt + c-ink)
    }
  }
}

#canvas({
  draw.rect(P(0, 0), P(841, 650), fill: white, stroke: none)

  // --- 1. 坐标轴与 1.4 参考点线 ---
  draw.line(P(96, 30), P(96, 541), stroke: 1.1pt + c-ink)
  draw.line(P(96, 541), P(820, 541), stroke: 1.1pt + c-ink)
  draw.line(P(96, 242), P(812, 242), stroke: (paint: c-ink, thickness: 0.9pt, dash: "dotted"))

  // --- 2. 三条曲线 ---
  // 参考 q = 0（浅灰粗线 + 灰圆点）
  poly(ys-gray, 1.8pt + c-gray)
  markers(ys-gray, gray: true)
  // 第一假设（空心圆）
  poly(ys-open, 1.1pt + c-ink)
  markers(ys-open)
  // 第二假设（实心圆）
  poly(ys-fill, 1.1pt + c-ink)
  markers(ys-fill, filled: true)

  // --- 3. 引线与文字说明 ---
  draw.line(P(372, 45), P(548, 134), stroke: 0.9pt + c-ink)
  draw.content(P(115, 40), text(size: 14pt)[第一假设 $q = q(p)$], anchor: "west")
  draw.line(P(305, 108), P(408, 282), stroke: 0.9pt + c-ink)
  draw.content(P(115, 100), text(size: 14pt)[第二假设 $q = q(p, T)$], anchor: "west")
  draw.line(P(205, 180), P(201, 316), stroke: 0.9pt + c-ink)
  draw.content(P(115, 166), text(size: 10.5pt)[参考 $q = 0$], anchor: "west")

  // “降低的刚度”及向下粗箭头
  draw.line(P(778, 228), P(778, 300), stroke: 2pt + c-ink)
  draw.line(P(778, 326), P(770, 300), P(786, 300), close: true, fill: c-ink, stroke: none)
  draw.content(P(700, 383), text(size: 11pt)[降低的刚度], anchor: "center")

  // --- 4. 坐标轴标签 ---
  // y 轴刻度标签
  draw.content(P(88, 541), text(size: 11pt)[0], anchor: "east")
  draw.content(P(88, 326), text(size: 11pt)[1], anchor: "east")
  draw.content(P(88, 242), text(size: 11pt)[1.4], anchor: "east")
  // x 轴对数刻度标签
  for (xx, lab) in ((96, $10^(-4)$), (337, $10^(-3)$), (573, $10^(-2)$), (810, $10^(-1)$)) {
    draw.line(P(xx, 541), P(xx, 547), stroke: 0.9pt + c-ink)
    draw.content(P(xx, 570), text(size: 12pt)[#lab], anchor: "center")
  }
  // 轴标题
  draw.content(P(28, 350), text(size: 13pt, rotate(-90deg, reflow: true)[无量纲刚度 $K^+$]), anchor: "center")
  draw.content(P(450, 630), text(size: 13.5pt)[频率 $f$ / Hz], anchor: "center")
})
