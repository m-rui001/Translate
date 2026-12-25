// =====================================================================
// 图 30.1 —— 绩效塑造因素：Reason 三个桶模型的临床扩展
// 原图：fig30.1.png（1241×918 px）
// 顶部/左右三个桶：Context（蓝，Workplace / Organisation）、
// 'Self'（红，Individual）、'Task'（绿，Task）；周围为各维度因素清单；
// 中下部为医生为患者听诊的矢量示意插画。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1241
#let PH = 918
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 6.2pt, lang: "en")
#set smartquote(enabled: false)
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb("#a11c1c")
#let c-blue = rgb("#2e5fa3")
#let c-green = rgb("#3f7a2f")
#let c-label = rgb("#2f5597")

// 单个文字标签（居中）
#let lab(x, y, body, size: 6.2pt, fill: black, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#body], anchor: anchor)
}
// 一把桶：上口椭圆 + 梯形桶身 + 提手
#let bucket(cx, top, rgbcol, name) = {
  let hw = 64       // 桶口半宽
  let bw = 50       // 桶底半宽
  let h = 100
  // 提手
  draw.arc(P(cx - 40, top - 2), start: 0deg, stop: 180deg, radius: 40 * u, stroke: (paint: rgb("#777777"), thickness: 2pt))
  // 桶身
  draw.line(P(cx - hw, top), P(cx + hw, top), P(cx + bw, top + h), P(cx - bw, top + h),
    close: true, fill: rgbcol, stroke: (paint: rgb("#333333"), thickness: 1pt))
  // 桶口椭圆
  draw.circle(P(cx, top), radius: (hw * u, 14 * u), fill: rgbcol, stroke: (paint: rgb("#333333"), thickness: 1.4pt))
  draw.circle(P(cx, top), radius: (hw * 0.82 * u, 10 * u), fill: rgb("#4a4a4a"), stroke: (paint: rgb("#333333"), thickness: 1pt))
  // 桶身文字
  draw.content(P(cx, top + 56), text(fill: white, size: 9pt)[#name], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 标题 ----------
  lab(620, 18, [Performance Shaping Factors], size: 9.2pt, weight: "bold")

  // ---------- 三个桶：Context / Self / Task ----------
  bucket(620, 82, c-blue, ["Context"])
  lab(446, 102, [Workplace], size: 9.6pt, fill: c-red)
  lab(800, 102, [Organisation], size: 9.6pt, fill: c-red)
  bucket(410, 228, c-red, ["'Self'"])
  bucket(805, 228, c-green, ["'Task'"])
  lab(523, 330, [Individual], size: 9.4pt, fill: c-label)
  lab(706, 330, [Task], size: 9.4pt, fill: c-green)

  // ---------- 左侧 Workplace 因素 ----------
  lab(378, 145, [Location–Central vs Remote])
  lab(352, 181, [Workspace Dimensions])
  lab(282, 213, [Workspace Layout])
  lab(250, 249, [Appropriate Equipment])
  lab(184, 288, [Maintained Equipment])
  lab(112, 326, [Temperature]); lab(235, 326, [Humidity])
  lab(96, 363, [Lighting]); lab(190, 363, [Noise])
  lab(98, 403, [Alarm Systems])
  lab(54, 442, [Clutter]); lab(147, 442, [Orderliness])
  lab(34, 489, [Available]); lab(66, 519, [Documentation])
  lab(66, 555, [Rostered Manpower])
  lab(85, 597, [Lines of communication])
  lab(80, 644, [On Call Backup])
  lab(117, 690, [Ergonomic Design])
  lab(122, 736, [Forcing Functions])
  lab(128, 780, [Knowledge in]); lab(128, 808, [the World])
  lab(100, 844, [Colour/Other]); lab(100, 872, [Coding])
  lab(165, 898, [Checklists])

  // ---------- 右侧 Organisation 因素 ----------
  lab(735, 146, [Organisational Structure])
  lab(857, 181, [Money and resources])
  lab(853, 214, [Management Style])
  lab(887, 240, [Strategic Planning])
  lab(922, 289, [Manpower Planning])
  lab(955, 325, [Drills & Protocols])
  lab(933, 373, [Scope of Work Practices])
  lab(1065, 412, [Incident])
  lab(1065, 442, [Reporting])
  lab(1035, 494, [Escalation Protocols])
  lab(1050, 532, [Quality Assurance]); lab(1105, 562, [Culture])
  lab(1012, 617, [Maintenance Culture])
  lab(1065, 657, [Safety Culture])
  lab(1045, 720, [Prevailing]); lab(1045, 750, [Legislation])
  lab(1050, 797, [Internal]); lab(1050, 827, [Politics])
  lab(952, 852, [Organisational Morale])
  lab(940, 895, [Bullying Culture])

  // ---------- Individual 因素 ----------
  lab(440, 378, [Physical health/comfort])
  lab(495, 414, [Fatigue Hunger Stress Boredom])
  lab(520, 447, [Disorientation Insecurity Self-Esteem])
  lab(460, 479, [Familiarity with task Preparation])
  lab(320, 524, [Training Experience])
  lab(370, 559, [Intelligence Personality])
  lab(348, 589, [Language barriers])
  lab(385, 623, [Religious/cultural/moral beliefs])
  lab(242, 679, [Team], size: 9.4pt, fill: c-label)
  lab(330, 718, [New/established Cohesion])
  lab(300, 754, [Clear goals]); lab(456, 754, [Clear team roles])
  lab(292, 783, [Clear leader]); lab(447, 783, [Leadership style])
  lab(455, 812, [Authority gradients]); lab(612, 812, [Shared mental model])
  lab(412, 845, [Distribution of workload])
  lab(452, 883, [Team morale/conflict resolution])

  // ---------- Task 因素 ----------
  lab(775, 378, [Complexity Urgency Novelty])
  lab(766, 408, [Judgement-based Skill-based])
  lab(885, 447, [Was there Warning?])
  lab(885, 485, [Written instructions?])
  lab(880, 517, [Risks - Probability])
  lab(935, 545, [- Impact])
  lab(930, 578, [- Reversibility])
  lab(935, 667, [Patient], size: 9.4pt, fill: c-green)
  lab(935, 708, [Age Fragility])
  lab(942, 742, [Pain level])
  lab(916, 776, [Co-morbidities])
  lab(825, 812, [Legal competence Compliance])
  lab(790, 847, [Mental State Emotional state])
  lab(735, 886, [Religious/cultural/moral beliefs])

  // ---------- 医生与患者插画（矢量示意近似） ----------
  // 医生（左侧，前倾，白大褂、秃顶、听诊器）
  draw.circle(P(548, 512), radius: 24 * u, fill: rgb("#f3c6a5"), stroke: none)
  // 医生头部侧面与前额
  draw.line(P(528, 512), P(532, 492), P(556, 486), P(570, 498), P(568, 514), P(558, 520),
    fill: rgb("#f3c6a5"), stroke: none)
  // 白大褂躯干
  draw.line(P(505, 545), P(556, 535), P(592, 630), P(540, 690), P(485, 680), P(482, 590), close: true,
    fill: white, stroke: (paint: rgb("#333333"), thickness: 1.2pt))
  // 领口与领带
  draw.line(P(525, 548), P(548, 580), P(562, 548), close: true, fill: rgb("#e9d9c8"), stroke: none)
  draw.line(P(548, 570), P(558, 612), stroke: (paint: rgb("#1f3864"), thickness: 5pt))
  // 手臂
  draw.line(P(530, 580), P(590, 600), P(630, 608), stroke: (paint: rgb("#f8f8f4"), thickness: 18pt))
  // 听诊器
  draw.line(P(540, 548), P(552, 600), P(600, 600), P(645, 590), stroke: (paint: rgb("#1f1f1f"), thickness: 2.2pt))
  draw.circle(P(648, 588), radius: 6 * u, fill: rgb("#bfc4c9"), stroke: (paint: rgb("#333333"), thickness: 1pt))

  // 患者（右侧，坐姿，红发，粉色躯干）
  draw.rect(P(676, 600), P(760, 662), fill: rgb("#f7c6c4"), stroke: (paint: rgb("#8a4a4a"), thickness: 1.2pt))
  draw.line(P(690, 598), P(690, 540), P(745, 505), P(770, 540), P(768, 620), P(748, 640), P(710, 630),
    close: true, fill: rgb("#f6c4c1"), stroke: (paint: rgb("#b06a6a"), thickness: 1.2pt))
  // 头部（侧面向左）
  draw.circle(P(716, 520), radius: 28 * u, fill: rgb("#f3c6a5"), stroke: none)
  // 红色头发
  draw.line(P(700, 498), P(720, 482), P(752, 490), P(760, 520), P(742, 512), P(722, 504),
    close: true, fill: rgb("#b23a2b"), stroke: none)
  // 面部侧影（鼻、下巴）
  draw.line(P(698, 506), P(684, 526), P(698, 532), P(698, 545), P(718, 550), P(728, 538),
    fill: rgb("#f3c6a5"), stroke: none)
  // 腰腹部白布
  draw.rect(P(690, 628), P(745, 660), fill: rgb("#fbfbfb"), stroke: (paint: rgb("#cccccc"), thickness: 1pt))
})
