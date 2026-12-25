// =====================================================================
// icp_trimmed —— 截断 ICP 的对应点（黑点 b、红点 r）
// 原图：pipeline_typst/manipulation/figures/icp_trimmed.png（565×278 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 565
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 278 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(565, 278), fill: white, stroke: none)

  // 灰色网格
  for x in (35, 81, 126, 172, 217, 262, 308, 355, 401, 446, 492, 537) {
    draw.line(P(x, 0), P(x, 278), stroke: (paint: rgb("#d4d4d4"), thickness: 0.7pt))
  }
  for y in (29, 72, 114, 157, 198, 241) {
    draw.line(P(0, y), P(565, y), stroke: (paint: rgb("#d4d4d4"), thickness: 0.7pt))
  }

  // 黑点 b
  let black = rgb("#111111")
  for (x, y, lb, lx, ly) in (
    (217, 72, [b₁], 245, 46),
    (217, 198, [b₂], 245, 170),
    (401, 198, [b₃], 430, 172),
    (401, 72, [b₄], 430, 46),
  ) {
    draw.circle(P(x, y), radius: 6 * u * 1cm, fill: black, stroke: none)
    draw.content(P(lx, ly), text(size: 16pt, style: "italic")[#lb], anchor: "center")
  }
  // 红点 r
  let red = rgb("#e00000")
  for (x, y, lb, lx, ly) in (
    (262, 114, [r₁], 285, 92),
    (35, 198, [r₂], 52, 176),
    (262, 241, [r₃], 285, 230),
    (401, 241, [r₄], 425, 230),
    (537, 157, [r₅], 522, 140),
    (401, 114, [r₆], 425, 92),
  ) {
    draw.circle(P(x, y), radius: 6 * u * 1cm, fill: red, stroke: none)
    draw.content(P(lx, ly), text(size: 16pt, fill: red, style: "italic")[#lb], anchor: "center")
  }
})
