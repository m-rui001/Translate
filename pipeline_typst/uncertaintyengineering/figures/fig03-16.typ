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
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 957
#set page(width: 14cm + 0.50 * 1cm, height: 551 * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let bg = rgb("#f3f3f3")

// 虚线团块
#let blob(cx, cy, rx, ry) = {
  let pts = ()
  for i in range(0, 49) {
    let t = 2 * calc.pi * i / 48
    let r = 1 + 0.06 * calc.sin(5 * t + cx)
    pts.push(P(cx + rx * r * calc.cos(t), cy + ry * r * calc.sin(t)))
  }
  draw.line(..pts, close: true, fill: bg, stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
}

// 目标三角（内标编号）
#let tri(cx, cy, num, lbl: none) = {
  draw.line(P(cx, cy - 42), P(cx - 44, cy + 34), P(cx + 44, cy + 34), close: true,
            fill: rgb("#d9d9d9"), stroke: 1.1pt + ink)
  draw.content(P(cx, cy + 8), text(size: 10pt, style: "italic")[#num], anchor: "center")
  if lbl != none {
    draw.content(P(cx - 42, cy + 54), text(size: 9pt)[#lbl], anchor: "center")
  }
}

#canvas({
  draw.rect(P(0, 0), P(957, 551), fill: white, stroke: none)

  // ============ (a) 单一系统 ============
  draw.content(P(90, 38), text(size: 10pt)[系统稳健地], anchor: "center")
  draw.content(P(90, 68), text(size: 10pt)[实现一个系统], anchor: "center")
  draw.content(P(90, 98), text(size: 10pt)[功能], anchor: "center")
  blob(135, 225, 135, 145)
  draw.content(P(85, 145), text(size: 10pt)[$g(x) <= 0$], anchor: "center")
  tri(105, 230, "1", lbl: none)
  draw.content(P(55, 190), text(size: 9pt)[$F_3$], anchor: "center")
  draw.content(P(38, 282), text(size: 9pt)[$F_1$], anchor: "center")
  draw.content(P(168, 282), text(size: 9pt)[$F_2$], anchor: "center")
  draw.content(P(112, 375), text(size: 11pt)[$op("min") F_1$], anchor: "center")
  draw.content(P(95, 520), text(size: 11pt)[(a)], anchor: "center")

  // ============ (b) 若干系统 ============
  draw.content(P(390, 28), text(size: 10pt)[系统稳健地], anchor: "center")
  draw.content(P(390, 58), text(size: 10pt)[实现若干系统], anchor: "center")
  draw.content(P(390, 88), text(size: 10pt)[功能], anchor: "center")
  blob(430, 245, 235, 135)
  draw.content(P(390, 130), text(size: 10pt)[$g_1(x), quad g_2(x), quad g_3(x) <= 0$], anchor: "center")
  tri(305, 245, "1")
  tri(430, 245, "2")
  tri(565, 245, "3")
  draw.content(P(268, 300), text(size: 9pt)[$F_(1,1)$], anchor: "center")
  draw.content(P(392, 300), text(size: 9pt)[$F_(1,2)$], anchor: "center")
  draw.content(P(528, 300), text(size: 9pt)[$F_(1,3)$], anchor: "center")
  draw.content(P(390, 355), text(size: 11pt)[$op("min") sum_(i=1)^N F_(1,i)$], anchor: "center")
  draw.content(P(425, 395), text(size: 10pt)[即系统能够适应], anchor: "center")
  draw.content(P(425, 425), text(size: 9pt)[若干预期的], anchor: "center")
  draw.content(P(425, 475), text(size: 10pt)[功能], anchor: "center")
  draw.content(P(425, 520), text(size: 11pt)[(b)], anchor: "center")

  // ============ (c) 系统演化 ============
  draw.content(P(790, 28), text(size: 10pt)[系统甚至实现], anchor: "center")
  draw.content(P(790, 58), text(size: 10pt)[未定义的功能], anchor: "center")
  draw.content(P(790, 88), text(size: 10pt)[并/或可能演化], anchor: "center")
  draw.content(P(790, 118), text(size: 10pt)[其功能], anchor: "center")
  blob(790, 260, 220, 130)
  tri(720, 235, "g")
  tri(850, 230, "g'")
  draw.line(P(760, 210), P(830, 200), stroke: 1.2pt + ink)
  draw.line(P(830, 200), P(818, 194), P(820, 210), close: true, fill: ink, stroke: none)
  draw.content(P(790, 185), text(size: 10pt)[时间], anchor: "center")
  draw.content(P(790, 305), text(size: 10pt)[$g arrow g'$], anchor: "center")
  draw.content(P(790, 335), text(size: 10pt)[$F arrow F'$], anchor: "center")
  draw.content(P(790, 365), text(size: 10pt)[$x arrow x'$], anchor: "center")
  draw.content(P(790, 430), text(size: 10pt)[即系统能够], anchor: "center")
  draw.content(P(790, 460), text(size: 10pt)[演化其自身], anchor: "center")
  draw.content(P(790, 490), text(size: 10pt)[的功能], anchor: "center")
  draw.content(P(790, 520), text(size: 10pt)[与质量], anchor: "center")
  draw.content(P(790, 545), text(size: 11pt)[(c)], anchor: "center")
})
