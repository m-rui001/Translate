// =====================================================================
// 图 10.1 —— 沿患者旅程的安全分析
// 原图：fig10.1.png（1245×1084 px）
// 顶部患者旅程主线、分层的多机构照护条带（1st / 2nd / Nth）、
// 潜伏失效 / 工作条件 / 主动照护三栏、照护内的闭环与红色风险轨迹，
// 左下患者纳入标准、右上照护结局。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1245
#let PH = 1084
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 6.0pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-mag = rgb("#d40f5a")     // 主红色
#let c-pink = rgb("#f4c4d0")    // 粉色层
#let c-pinkd = rgb("#ea9fb2")
#let c-green = rgb("#a8c48a")   // 绿色层
#let c-blue = rgb("#9ec3e6")    // 蓝色层
#let c-blueh = rgb("#8ab4dc")   // 表头蓝
#let c-grey = rgb("#efeff0")
#let c-ink = rgb("#222222")

// 项目符号行
#let bullet(x, y, lines, size: 6.0pt, col: c-ink) = {
  draw.circle(P(x, y - 3), radius: 2.2 * u, fill: col, stroke: none)
  for (i, ln) in lines.enumerate() {
    draw.content(P(x + 16, y + i * 24), text(size: size, fill: col)[#ln], anchor: "west")
  }
}
// 左对齐单行
#let t(x, y, body, size: 6.0pt, weight: "regular", fill: c-ink, anchor: "west") = {
  draw.content(P(x, y), text(size: size, weight: weight, fill: fill)[#body], anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 右上：End of episode of care ----------
  draw.rect(P(917, 8), P(1240, 68), fill: c-mag, stroke: none)
  draw.content(P(1078, 38), text(fill: white, size: 9.5pt)[End of episode of care], anchor: "center")
  draw.rect(P(917, 70), P(1240, 236), fill: c-grey, stroke: none)
  bullet(928, 104, ("Personal judgment on", "benefits of care"))
  bullet(928, 150, ("Technical Judgment on", "benefits of care"))
  bullet(928, 196, ("Ratio harm/mitigation", "/benefits of care"))

  // ---------- 顶部：Patient journey 主线 ----------
  draw.rect(P(142, 132), P(395, 176), fill: c-grey, stroke: none)
  draw.content(P(268, 154), text(size: 7.4pt)[Patient journey], anchor: "center")
  draw.line(P(99, 155), P(902, 155), stroke: (paint: c-mag, thickness: 1.8pt))
  draw.line(P(914, 155), P(896, 147), P(896, 163), fill: c-mag, stroke: none, close: true)
  // 左侧竖线直达左下标准框
  draw.line(P(99, 155), P(99, 745), stroke: (paint: c-mag, thickness: 1.8pt))

  // ---------- 分层照护条带（自下而上：1st / 2nd / Nth） ----------
  // 每层右侧叠放的半透明色块（表现多层设施叠加）
  draw.rect(P(908, 366), P(1066, 412), fill: c-pink, stroke: none)
  draw.rect(P(895, 430), P(1066, 480), fill: c-green, stroke: none)
  draw.rect(P(895, 497), P(1066, 547), fill: c-blue, stroke: none)
  // 右侧阴影/回卷层
  draw.rect(P(1066, 395), P(1088, 532), fill: rgb("#f7d5de"), stroke: none)
  draw.rect(P(895, 547), P(1088, 625), fill: c-grey, stroke: none)
  draw.rect(P(895, 625), P(1088, 705), fill: rgb("#f9e4e9"), stroke: none)
  draw.rect(P(895, 705), P(1088, 785), fill: rgb("#f3e3ea"), stroke: none)
  draw.rect(P(895, 785), P(1088, 865), fill: c-pink, stroke: none)

  // Nth 条带（粉）
  draw.rect(P(366, 366), P(1066, 412), fill: c-pink, stroke: (paint: c-pinkd, thickness: 1.2pt))
  draw.content(P(716, 389), text(fill: white, size: 8pt)[Nth facility, ward, out clinc, primary care, home care], anchor: "center")
  // 2nd 条带（绿）
  draw.rect(P(287, 432), P(1066, 479), fill: c-green, stroke: none)
  draw.content(P(676, 456), text(fill: white, size: 8pt)[2nd facility, ward, out clinic, primary care, home care], anchor: "center")
  // 1st 条带（蓝）
  draw.rect(P(196, 500), P(1066, 547), fill: c-blue, stroke: none)
  draw.content(P(631, 523), text(fill: white, size: 8pt)[1st facility, ward, outclinc, primary care, home care], anchor: "center")

  // 左侧向上弧形箭头（1st → 2nd → Nth）
  draw.bezier(P(232, 497), P(286, 460), P(238, 478), P(270, 464), stroke: (paint: rgb("#8a7a55"), thickness: 2pt))
  draw.line(P(287, 462), P(266, 459), P(270, 477), fill: rgb("#8a7a55"), stroke: none, close: true)
  draw.bezier(P(323, 429), P(378, 392), P(330, 410), P(360, 396), stroke: (paint: rgb("#8a7a55"), thickness: 2pt))
  draw.line(P(379, 394), P(358, 391), P(362, 409), fill: rgb("#8a7a55"), stroke: none, close: true)

  // ---------- 第一层内容区 ----------
  draw.rect(P(242, 530), P(865, 932), fill: rgb("#f6f6f7"), stroke: none)
  // 三个蓝色表头
  draw.rect(P(207, 530), P(370, 577), fill: c-blueh, stroke: none)
  draw.content(P(288, 553), text(fill: white, size: 7.2pt)[Latent failures], anchor: "center")
  draw.rect(P(385, 530), P(555, 577), fill: c-blueh, stroke: none)
  draw.content(P(470, 553), text(fill: white, size: 7.2pt)[Working conditions], anchor: "center")
  draw.rect(P(568, 530), P(838, 577), fill: c-blueh, stroke: none)
  draw.content(P(703, 553), text(fill: white, size: 7.2pt)[Active care], anchor: "center")

  // 第一栏：Latent failures
  bullet(222, 618, ("Management", "decision"))
  bullet(222, 674, ("Organizational process",))
  // 第二栏：Working conditions
  bullet(400, 618, ("Background", "factors"))
  bullet(400, 670, ("Workload",))
  bullet(400, 700, ("Supervision",))
  bullet(400, 730, ("Communication",))
  bullet(400, 760, ("Equipment",))
  bullet(400, 790, ("Knowledge", "/ability"))
  // 第三栏：Active care
  bullet(585, 618, ("Procedurs",))
  bullet(585, 646, ("Surgery, drugs, reeducation",))
  bullet(585, 868, ("Unsafe acts",))

  // 主动照护的闭环：Actives failures 圆环
  draw.circle(P(630, 728), radius: 32 * u, stroke: (paint: c-ink, thickness: 1.2pt))
  // 圆环上的两个方向箭头
  draw.line(P(600, 722), P(596, 712), P(606, 708), fill: c-ink, stroke: none, close: true)
  draw.line(P(660, 734), P(664, 744), P(654, 748), fill: c-ink, stroke: none, close: true)
  // 蓝色框：Actives failures / Mitigation / Harm / Detection & recovery
  draw.rect(P(568, 780), P(705, 834), fill: c-blueh, stroke: none)
  draw.content(P(636, 807), text(fill: white, size: 6.9pt, align(center)[Actives#linebreak()failures]), anchor: "center")
  draw.rect(P(738, 700), P(836, 745), fill: c-blueh, stroke: none)
  draw.content(P(787, 722), text(fill: white, size: 6.9pt)[Mitigation], anchor: "center")
  draw.rect(P(738, 778), P(836, 823), fill: c-blueh, stroke: none)
  draw.content(P(787, 800), text(fill: white, size: 7.2pt)[Harm], anchor: "center")
  draw.rect(P(738, 850), P(850, 910), fill: c-blueh, stroke: none)
  draw.content(P(794, 880), text(fill: white, size: 6.9pt, align(center)[Detection#linebreak()& recovery]), anchor: "center")
  // Actives failures → Mitigation 折线箭头
  draw.line(P(660, 760), P(710, 760), P(710, 735), P(735, 735), stroke: (paint: c-ink, thickness: 1.3pt))
  draw.line(P(738, 735), P(722, 728), P(722, 742), fill: c-ink, stroke: none, close: true)
  // 底部回路箭头（Detection & recovery 底部 → 左 → 上）
  draw.line(P(794, 910), P(794, 932), P(650, 932), P(650, 920), stroke: (paint: c-ink, thickness: 1.3pt))
  draw.line(P(650, 910), P(644, 922), P(656, 922), fill: c-ink, stroke: none, close: true)

  // ---------- 红色风险轨迹（右侧锯齿与正/负结局箭头） ----------
  // 红色风险轨迹：从 Detection & recovery 经锯齿/节点上行至 Positive / Negative
  draw.line(P(850, 880), P(930, 790), P(930, 700), P(1035, 760), P(1035, 650), P(1082, 600),
    stroke: (paint: c-mag, thickness: 1.8pt))
  for (x, y) in ((930, 790), (930, 700), (1035, 760), (1035, 650), (1082, 600)) {
    draw.circle(P(x, y), radius: 5 * u, fill: c-mag, stroke: none)
  }
  // Negative 竖线（至顶部箭头）
  draw.line(P(1082, 600), P(1082, 300), stroke: (paint: c-mag, thickness: 1.8pt))
  draw.line(P(1082, 284), P(1074, 304), P(1090, 304), fill: c-mag, stroke: none, close: true)
  draw.content(P(1104, 450), text(size: 5.6pt)[#rotate(-90deg, reflow: true)[Negative]], anchor: "center")
  // Positive 支线（从竖线向左引出后向上）
  draw.line(P(1082, 312), P(980, 312), stroke: (paint: c-mag, thickness: 1.8pt))
  draw.line(P(980, 312), P(980, 300), stroke: (paint: c-mag, thickness: 1.8pt))
  draw.line(P(980, 284), P(972, 304), P(988, 304), fill: c-mag, stroke: none, close: true)
  t(958, 288, [Positive], size: 5.6pt)

  // ---------- 左下：患者纳入标准 ----------
  draw.rect(P(8, 745), P(317, 825), fill: c-mag, stroke: none)
  t(25, 772, [Patient's criteria for inclusion], size: 7.2pt, fill: white)
  t(25, 798, [in the episode of care], size: 7.2pt, fill: white)
  draw.rect(P(8, 828), P(317, 1076), fill: c-grey, stroke: none)
  bullet(25, 868, ("Medical and personal", "criteria for inclusion"))
  bullet(25, 920, ("Level of urgency",))
  bullet(25, 948, ("Expected technical", "benefits from care"))
  bullet(25, 1000, ("Personal understanding", "and expectation from care"))
})
