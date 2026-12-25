// =====================================================================
// 图 24.3 —— 按优先指数划分的 IFCC WG-LEPS 质量指标模型
// 原图：fig24.3.png（934×629 px）
// 三组红框：关键过程 Key Processes（43）、支持过程（5）、结果测量（5）；
// 每组按 Priority 1–4 给出计数；左上角为原报告封面缩略图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PW = 934
#let PH = 629
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb("#203864")
#let c-red = rgb("#8c1c13")
#let c-frame = rgb("#c0504d")
#let c-arrfill = rgb("#f9e3df")
#let c-arrline = rgb("#e0705e")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左上角报告封面缩略图（示意） ----------
  draw.rect(P(10, 10), P(56, 92), fill: white, stroke: (paint: rgb("#c9b8b8"), thickness: 0.6pt))
  // 顶部小标志与文字行
  draw.rect(P(17, 17), P(28, 25), fill: rgb("#d9e6c8"), stroke: none)
  draw.line(P(31, 20), P(49, 20), stroke: (paint: rgb("#7a9a5a"), thickness: 1pt))
  draw.line(P(15, 30), P(51, 30), stroke: (paint: rgb("#7a6a6a"), thickness: 0.8pt))
  draw.line(P(15, 35), P(45, 35), stroke: (paint: rgb("#7a6a6a"), thickness: 0.8pt))
  draw.line(P(15, 40), P(49, 40), stroke: (paint: rgb("#c06a5a"), thickness: 0.8pt))
  draw.line(P(15, 45), P(38, 45), stroke: (paint: rgb("#c06a5a"), thickness: 0.8pt))
  // 下部深绿色图片块
  draw.rect(P(16, 56), P(51, 84), fill: rgb("#294a2a"), stroke: none)

  // ---------- 标题 ----------
  draw.content(P(430, 50), text(size: 10.8pt, fill: c-blue)[Model of Quality Indicators = #text(fill: c-red)[53] Measurements], anchor: "center")

  // ---------- 三个红框 ----------
  let frame(x1, y1, x2, y2) = draw.rect(P(x1, y1), P(x2, y2), radius: 3 * u, fill: none, stroke: (paint: c-frame, thickness: 1.3pt))
  frame(23, 102, 925, 303)
  frame(20, 323, 922, 459)
  frame(22, 491, 925, 620)

  // 优先级表头（1–4 与深蓝横线）
  let priority(ytab, yline) = {
    draw.content(P(524, ytab), text(fill: c-red, style: "italic", size: 9.5pt)[Priority], anchor: "center")
    for (i, x) in (592, 686, 781, 875).enumerate() {
      draw.content(P(x, ytab), text(fill: c-blue, weight: "bold", size: 10pt)[#(i + 1)], anchor: "center")
    }
    draw.line(P(571, yline), P(893, yline), stroke: (paint: c-blue, thickness: 2.2pt))
  }

  // 行标签与计数
  let row(y, label, nums) = {
    draw.content(P(476, y), text(fill: c-blue, size: 9.2pt)[#label], anchor: "east")
    for (x, n) in (600, 692, 786, 880).zip(nums) {
      draw.content(P(x, y), text(fill: c-blue, size: 9.4pt)[#n], anchor: "center")
    }
  }

  // 空心块状箭头（指向右侧）
  let block-arrow(x1, y) = {
    let x2 = x1 + 41
    let hh = 9
    draw.line(
      P(x1, y - hh), P(x2 - 12, y - hh), P(x2 - 12, y - hh - 6), P(x2, y),
      P(x2 - 12, y + hh + 6), P(x2 - 12, y + hh), P(x1, y + hh),
      close: true, fill: c-arrfill, stroke: (paint: c-arrline, thickness: 1.1pt),
    )
  }

  // ===== 第一组：Key Processes = 43 =====
  draw.content(P(57, 135), text(fill: c-blue, weight: "bold", size: 11pt)[Key Processes = #text(fill: c-red)[43]], anchor: "west")
  priority(128, 163)
  row(190, [Pre-analytical phase], (19, 2, 2, 2))
  block-arrow(507, 196)
  row(231, [Intra-analytical phase], (6, 0, 0, 0))
  block-arrow(507, 238)
  row(272, [Post-analytical phase], (9, 0, 0, 3))
  block-arrow(507, 279)

  // ===== 第二组：Support Processes = 5 =====
  draw.content(P(57, 355), text(fill: c-blue, weight: "bold", size: 11pt)[Support Processes = #text(fill: c-red)[5]], anchor: "west")
  priority(350, 386)
  for (x, n) in (600, 692, 786, 880).zip((0, 4, 1, 0)) {
    draw.content(P(x, 420), text(fill: c-blue, size: 9.4pt)[#n], anchor: "center")
  }

  // ===== 第三组：Outcome Measures = 5 =====
  draw.content(P(57, 520), text(fill: c-blue, weight: "bold", size: 11pt)[Outcome Measures = #text(fill: c-red)[5]], anchor: "west")
  priority(515, 551)
  for (x, n) in (600, 692, 786, 880).zip((5, 0, 0, 0)) {
    draw.content(P(x, 590), text(fill: c-blue, size: 9.4pt)[#n], anchor: "center")
  }
})
