// =====================================================================
// 图 1.41 —— 初次与再次免疫应答中血清 IgM 与 IgG 浓度的动态变化
// 原图：1.41.jpg（936×394）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 394
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

#let red = rgb("#c23a3a")
#let teal = rgb("#1f6e84")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(20, 358), P(56, 358), stroke: st(ink, 1.4pt))
  draw.line(P(56, 358), P(56, 8), stroke: st(ink, 1.4pt), mark: (end: "triangle", fill: ink, scale: 1.8))
  draw.line(P(56, 358), P(930, 358), stroke: st(ink, 1.4pt), mark: (end: "triangle", fill: ink, scale: 1.8))
  // 坐标轴断裂符号（两处）
  for x in (492,) {
    draw.line(P(x - 8, 358), P(x - 3, 336), P(x + 4, 380), P(x + 10, 358), stroke: st(white, 5pt))
    draw.line(P(x - 8, 358), P(x - 3, 336), P(x + 4, 380), P(x + 10, 358), stroke: st(ink, 1.4pt))
  }

  // ---- 初次应答：IgM（青）与 IgG（红）----
  // IgM 第一峰（约 x=230，峰高 y=168）
  let igm1 = ((150, 346), (180, 336), (200, 312), (216, 268), (230, 210), (240, 172), (250, 196), (264, 250),
              (280, 302), (300, 332), (325, 346), (350, 348))
  curve(igm1, stroke: st(teal, 5pt))
  // IgG 第一峰（约 x=345，峰高 y=148）
  let igg1 = ((256, 348), (286, 344), (310, 322), (330, 280), (345, 222), (358, 158), (370, 166), (390, 214),
              (414, 282), (440, 328), (470, 346), (494, 348))
  curve(igg1, stroke: st(red, 5pt))

  // ---- 再次应答：IgM 第二峰（x~700，y=185）与 IgG 高平台 ----
  let igm2 = ((616, 348), (650, 344), (672, 322), (690, 272), (702, 212), (712, 184), (722, 204), (736, 256),
              (752, 306), (772, 334), (796, 346), (826, 348))
  curve(igm2, stroke: st(teal, 5pt))
  let igg2 = ((540, 348), (566, 342), (590, 316), (612, 268), (630, 210), (648, 140), (664, 82), (682, 50),
              (706, 32), (740, 24), (790, 22), (830, 26), (870, 40), (906, 66), (928, 86))
  curve(igg2, stroke: st(red, 5pt))

  // ---- 峰标注 ----
  txt(244, 148, [IgM], size: 8.8pt)
  txt(356, 128, [IgG], size: 8.8pt)
  txt(702, 16, [IgG], size: 8.8pt)
  txt(702, 164, [IgM], size: 8.8pt)

  // ---- x 轴刻度与标注 ----
  for (x, s) in ((186, "10 天"), (340, "20 天"), (774, "10 天"), (868, "20 天")) {
    draw.line(P(x, 352), P(x, 364), stroke: st(ink, 1.2pt))
    txt(x, 378, s, size: 8.6pt)
  }

  // ---- 底部事件标注（带向上小箭头）----
  draw.line(P(78, 372), P(78, 354), stroke: st(ink, 1.6pt), mark: (start: "triangle", fill: ink, scale: 1.5))
  txt(32, 314, [初次], size: 8.6pt, anchor: "west")
  txt(32, 332, [抗原], size: 8.6pt, anchor: "west")
  txt(32, 350, [暴露], size: 8.6pt, anchor: "west")
  txt(286, 380, [初次应答], size: 9pt, weight: "bold")
  draw.line(P(500, 372), P(500, 354), stroke: st(ink, 1.6pt), mark: (start: "triangle", fill: ink, scale: 1.5))
  txt(506, 314, [再次], size: 8.6pt, anchor: "west")
  txt(506, 332, [抗原], size: 8.6pt, anchor: "west")
  txt(506, 350, [暴露], size: 8.6pt, anchor: "west")
  txt(700, 380, [再次应答], size: 9pt, weight: "bold")

  // ---- y 轴标题（两行旋转）----
  txt(10, 190, [抗体浓度], size: 8.8pt, angle: -90deg)
  txt(28, 190, [血清中], size: 8.8pt, angle: -90deg)
})
