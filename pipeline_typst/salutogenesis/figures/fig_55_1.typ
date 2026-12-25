// =====================================================================
// 图 55.1 —— 使命（calling）与健康生成应对模型（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_55_1.png（1500×1030 px）
//
// 椭圆内：左侧是大命（Sense of calling → Calling/vocation match）及其分出的
// Job-engagement（上）与 Duty（下）；右侧是 Meaning/Zest/Vitality（上）、
// Overload/Moral distress/Fatigue/Burnout（下），中部横条为
// introspection ▶ sensibility ▶ reflection，最右为 Active coping。
// 实线弯箭头表示影响路径，上下两组虚线双向箭头表示各构念之间的张力。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 1030
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#141414")
#let st = stroke(paint: c-ink, thickness: 0.9pt)
#let arrow-mark = (end: "stealth", fill: c-ink, size: 4pt)
#let darrow-mark = (start: "stealth", end: "stealth", fill: c-ink, size: 3.5pt)

#let box(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), stroke: st, fill: white)
#let txt(body) = text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 8pt, fill: c-ink, body)

// 多行居中文字
#let lines(x, ys, bodies) = {
  for (i, body) in bodies.enumerate() {
    draw.content(P(x, ys.at(i)), txt(body), anchor: "center")
  }
}

// 片段标签文字（两侧示例）
#let seg(x, y, body) = draw.content(P(x, y), txt(body), anchor: "center")

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 1. 大椭圆 ----
  draw.circle(P(760, 505), radius: (565 * u, 495 * u), stroke: stroke(paint: c-ink, thickness: 0.9pt), fill: none)

  // ---- 2. 各个矩形框 ----
  box(0, 440, 145, 545)       // Sense of calling
  box(228, 420, 428, 568)     // Calling/vocation match
  box(303, 200, 578, 355)     // Job-engagement
  box(626, 60, 977, 232)      // Meaning / Zest / Vitality
  box(290, 645, 578, 800)     // Duty
  box(628, 728, 973, 955)     // Overload 等
  box(600, 472, 1068, 528)    // introspection 横条
  box(1160, 415, 1497, 572)   // Active coping

  // ---- 3. 框内文字 ----
  lines(72, (476, 510), ([感觉], [呼叫]))
  lines(328, (478, 512), ([召唤/职业], [比赛]))
  lines(440.5, (262, 296), ([工作-], [参与度]))
  lines(801.5, (102, 135, 168, 201), (
    [含义], [热情], [活力], [（以及保护这些的愿望）],
  ))
  seg(434, 722.5, [职责])
  lines(800.5, (776, 808, 840, 872, 905), (
    [过载], [道德困境], [疲劳], [倦怠], [（并希望避免这些）],
  ))
  // 横条：introspection ▶ sensibility ▶ reflection
  seg(650, 500, [内省])
  seg(836, 500, [感性])
  seg(980, 500, [反思])
  draw.line(P(756, 493), P(778, 500), P(756, 507), close: true, fill: c-ink, stroke: none)
  draw.line(P(904, 493), P(926, 500), P(904, 507), close: true, fill: c-ink, stroke: none)
  seg(1328.5, 493.5, [积极应对])

  // ---- 4. 实线箭头路径 ----
  // Sense of calling → Calling/vocation match
  draw.line(P(145, 492), P(228, 492), stroke: st, mark: arrow-mark)
  // Calling/vocation match → Job-engagement（向上弯）
  draw.catmull(P(328, 420), P(330, 382), P(390, 360), P(440, 355), stroke: st, mark: arrow-mark)
  // Job-engagement → Meaning/Zest/Vitality（向右上）
  draw.catmull(P(430, 225), P(430, 200), P(560, 175), P(610, 145), stroke: st, mark: arrow-mark)
  // Meaning 区域返回 Calling（左侧长弧）
  draw.catmull(P(450, 200), P(300, 165), P(205, 280), P(190, 420), P(228, 480), stroke: st, mark: arrow-mark)
  // Calling/vocation match → Duty（向下弯）
  draw.catmull(P(328, 568), P(330, 610), P(390, 640), P(440, 645), stroke: st, mark: arrow-mark)
  // Duty → Overload（向右下）
  draw.catmull(P(435, 800), P(435, 850), P(550, 875), P(628, 880), stroke: st, mark: arrow-mark)
  // Overload → Duty（左下大弧返回）
  draw.catmull(P(250, 945), P(200, 920), P(205, 760), P(290, 698), stroke: st, mark: arrow-mark)
  // introspection 横条 → Active coping
  draw.line(P(1068, 500), P(1160, 500), stroke: st, mark: arrow-mark)

  // ---- 5. 上下两组虚线双向箭头 ----
  let dashes = (
    ((620, 395), (680, 315)),
    ((760, 390), (780, 295)),
    ((880, 390), (900, 300)),
    ((980, 400), (1000, 325)),
    ((620, 590), (660, 685)),
    ((760, 600), (750, 705)),
    ((875, 600), (870, 705)),
    ((990, 590), (970, 685)),
  )
  for (a, b) in dashes {
    draw.line(
      P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
      stroke: (paint: c-ink, thickness: 0.9pt, dash: "dashed"),
      mark: darrow-mark,
    )
  }
})
