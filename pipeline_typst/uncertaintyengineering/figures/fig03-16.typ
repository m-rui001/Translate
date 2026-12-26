// =====================================================================
// 图 3.16 —— 稳健实现系统功能的三种层级：(a) 单一系统、(b) 若干系统、
// (c) 系统演化出新功能
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-16.png（957×551 px）
// 画面：三幅示意图：
//   (a) 虚线团块内 g(x)≤0 与目标三角（F1,F2,F3），下方 min F1；
//   (b) 虚线团块内 g1(x), g2(x), g3(x)≤0 与三个目标三角，
//       下方 min Σ F1,i 与“即系统能够适应若干预期的功能”；
//   (c) 虚线团块内 g→g'、F→F'、x→x'，两个随时间演化的三角，
//       “即系统能够演化其自身的功能与质量”。
// 注：三个虚线团块互不重叠，标题位于团块上方，公式位于团块下方。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 957
#set page(width: 14cm, height: 551 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 虚线团块（不填充，避免遮挡内部文字）
#let blob(cx, cy, rx, ry) = {
  let pts = ()
  for i in range(0, 49) {
    let t = 2 * calc.pi * i / 48
    let r = 1 + 0.06 * calc.sin(5 * t + cx)
    pts.push(P(cx + rx * r * calc.cos(t), cy + ry * r * calc.sin(t)))
  }
  draw.line(..pts, close: true, stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
}

// 目标三角（内标编号）
#let tri(cx, cy, num) = {
  draw.line(P(cx, cy - 42), P(cx - 44, cy + 34), P(cx + 44, cy + 34), close: true,
            fill: white, stroke: 1.1pt + ink)
  draw.content(P(cx, cy + 8), text(size: 10pt, style: "italic")[#num], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(957, 551), fill: white, stroke: none)

  // ============ (a) 单一系统 ============
  draw.content(P(90, 25), text(size: 10pt)[系统稳健地], anchor: "center")
  draw.content(P(90, 55), text(size: 10pt)[实现一个系统], anchor: "center")
  draw.content(P(90, 85), text(size: 10pt)[功能], anchor: "center")
  blob(112, 212, 96, 100)
  draw.content(P(105, 152), text(size: 10pt)[$g(x) <= 0$], anchor: "center")
  tri(105, 228, "1")
  draw.content(P(68, 190), text(size: 9pt)[$F_3$], anchor: "center")
  draw.content(P(72, 272), text(size: 9pt)[$F_1$], anchor: "center")
  draw.content(P(165, 272), text(size: 9pt)[$F_2$], anchor: "center")
  draw.content(P(95, 340), text(size: 11pt)[$op("min") F_1$], anchor: "center")
  draw.content(P(100, 520), text(size: 11pt)[(a)], anchor: "center")

  // ============ (b) 若干系统 ============
  draw.content(P(365, 25), text(size: 10pt)[系统稳健地], anchor: "center")
  draw.content(P(365, 55), text(size: 10pt)[实现若干系统], anchor: "center")
  draw.content(P(365, 85), text(size: 10pt)[功能], anchor: "center")
  blob(428, 228, 196, 116)
  draw.content(P(422, 150), text(size: 9pt)[$g_1 (x), thin g_2 (x), thin g_3 (x) <= 0$], anchor: "center")
  tri(300, 232, "1")
  tri(430, 232, "2")
  tri(560, 232, "3")
  draw.content(P(280, 280), text(size: 9pt)[$F_(1,1)$], anchor: "center")
  draw.content(P(405, 280), text(size: 9pt)[$F_(1,2)$], anchor: "center")
  draw.content(P(528, 280), text(size: 9pt)[$F_(1,3)$], anchor: "center")
  draw.content(P(395, 370), text(size: 11pt)[$op("min") sum_(i=1)^N F_(1,i)$], anchor: "center")
  draw.content(P(435, 412), text(size: 10pt)[即系统能够适应], anchor: "center")
  draw.content(P(435, 440), text(size: 9pt)[若干预期的], anchor: "center")
  draw.content(P(435, 478), text(size: 10pt)[功能], anchor: "center")
  draw.content(P(420, 530), text(size: 11pt)[(b)], anchor: "center")

  // ============ (c) 系统演化 ============
  draw.content(P(790, 25), text(size: 10pt)[系统甚至实现], anchor: "center")
  draw.content(P(790, 55), text(size: 10pt)[未定义的功能], anchor: "center")
  draw.content(P(790, 85), text(size: 10pt)[并/或可能演化], anchor: "center")
  draw.content(P(790, 113), text(size: 10pt)[其功能], anchor: "center")
  blob(802, 248, 148, 112)
  tri(728, 220, "g")
  tri(862, 220, "g'")
  draw.content(P(800, 150), text(size: 10pt)[时间], anchor: "center")
  draw.line(P(760, 174), P(834, 167), stroke: 1.2pt + ink)
  draw.line(P(834, 167), P(823, 160), P(821, 175), close: true, fill: ink, stroke: none)
  draw.content(P(800, 284), text(size: 10pt)[$g arrow g'$], anchor: "center")
  draw.content(P(800, 310), text(size: 10pt)[$F arrow F'$], anchor: "center")
  draw.content(P(800, 336), text(size: 10pt)[$x arrow x'$], anchor: "center")
  draw.content(P(800, 398), text(size: 10pt)[即系统能够], anchor: "center")
  draw.content(P(800, 426), text(size: 10pt)[演化其自身], anchor: "center")
  draw.content(P(800, 454), text(size: 10pt)[的功能], anchor: "center")
  draw.content(P(800, 482), text(size: 10pt)[与质量], anchor: "center")
  draw.content(P(800, 530), text(size: 11pt)[(c)], anchor: "center")
})
