// =====================================================================
// 图 24.2 —— IFCC WG-LEPS 提出的质量指标模型（26 指标 → 53 测量项）
// 原图：fig24.2.png（933×694 px）
// 顶部标题与 2016 绿色星形标志；左侧报告封面缩略图；
// 中部指标→测量项箭头；下方框内按关键过程/支持过程/结果测量列表。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PW = 933
#let PH = 694
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb("#1f3a8a")
#let c-navy = rgb("#1d2b64")
#let c-red = rgb("#8c1c13")
#let c-frame = rgb("#7f7fa8")
#let c-green = rgb("#2e7d32")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 标题 ----------
  draw.content(P(112, 18), text(size: 10.4pt, weight: "bold", fill: c-navy)[IFCC Working Group “Laboratory Errors and Patient Safety”], anchor: "west")
  draw.content(P(453, 70), text(size: 10.4pt, weight: "bold", fill: c-red)[Model of Quality Indicators], anchor: "center")

  // ---------- 左上角报告封面缩略图（示意） ----------
  draw.rect(P(14, 38), P(92, 146), fill: white, stroke: (paint: rgb("#b9a6a6"), thickness: 0.8pt))
  draw.rect(P(20, 45), P(34, 55), fill: rgb("#d9e6c8"), stroke: none)
  draw.line(P(38, 48), P(84, 48), stroke: (paint: rgb("#6f8f55"), thickness: 1pt))
  draw.line(P(20, 62), P(86, 62), stroke: (paint: rgb("#6c5c5c"), thickness: 0.9pt))
  draw.line(P(20, 68), P(70, 68), stroke: (paint: rgb("#6c5c5c"), thickness: 0.9pt))
  draw.line(P(20, 74), P(84, 74), stroke: (paint: rgb("#b05a4a"), thickness: 0.9pt))
  draw.line(P(20, 80), P(64, 80), stroke: (paint: rgb("#b05a4a"), thickness: 0.9pt))
  draw.rect(P(34, 96), P(72, 136), fill: rgb("#6b3a1e"), stroke: none)
  draw.content(P(53, 116), text(fill: rgb("#e6c46a"), size: 9pt)[AQ], anchor: "center")

  // ---------- 2016 绿色星形标志 ----------
  let star(cx, cy, ro, ri, n) = {
    let pts = ()
    for i in range(0, 2 * n) {
      let a = (-15deg) + i * (360deg / (2 * n))
      let r = if calc.rem(i, 2) == 0 { ro } else { ri }
      pts.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: c-green, stroke: none)
  }
  star(790, 98, 88, 58, 14)
  draw.content(P(790, 96), rotate(-20deg, reflow: true, text(fill: white, size: 12pt, style: "italic")[2016]), anchor: "center")

  // ---------- 26 Indicators → 53 Measurements ----------
  draw.content(P(160, 170), text(size: 10pt, fill: c-blue)[26 Indicators], anchor: "west")
  draw.line(P(357, 166), P(412, 166), P(412, 156), P(434, 174), P(412, 192), P(412, 182), P(357, 182),
    close: true, fill: rgb("#1b2b6b"), stroke: none)
  draw.content(P(444, 170), text(size: 10pt, fill: c-navy)[53 Measurements], anchor: "west")

  // ---------- 表格外框 ----------
  draw.rect(P(8, 207), P(888, 686), fill: white, stroke: (paint: c-frame, thickness: 1.6pt))

  // 表头
  draw.content(P(490, 270), text(size: 10pt, style: "italic", fill: c-red)[Indicators], anchor: "center")
  draw.content(P(650, 270), text(size: 10pt, style: "italic", fill: c-red)[Measurements], anchor: "center")
  draw.line(P(374, 313), P(815, 313), stroke: (paint: c-navy, thickness: 2.6pt))

  // 行内容辅助
  let row(y, label, n1, n2, weight: "regular", style: "normal", indent: 0) = {
    if indent > 0 {
      draw.content(P(68 + indent, y), text(fill: c-blue, size: 9.6pt, weight: weight, style: style)[#label], anchor: "west")
    } else {
      draw.content(P(68, y), text(fill: c-blue, size: 9.6pt, weight: weight)[#label], anchor: "west")
    }
    draw.content(P(482, y), text(fill: c-red, size: 9.6pt, weight: weight)[#n1], anchor: "center")
    draw.content(P(650, y), text(fill: c-red, size: 9.6pt, weight: weight)[#n2], anchor: "center")
  }
  row(350, [Key Processes], [20], [43], weight: "bold")
  row(394, [Pre-analytical phase], [11], [25], style: "italic", indent: 50)
  row(444, [Intra-analytical phase], [5], [6], style: "italic", indent: 50)
  row(495, [Post-analytical phase], [4], [12], style: "italic", indent: 50)
  row(551, [Support Processes], [3], [5], weight: "bold")
  row(608, [Outcome Measures], [3], [5], weight: "bold")
})
