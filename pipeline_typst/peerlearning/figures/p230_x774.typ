// 原图 p230_x774.jpeg：“合作”技能分解（左）与四级量规示例（右，截图式表格）
#set page(width: 17cm, height: 17 * 421 / 1034 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 4pt, fill: luma(35))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1034
#let H = 421
#let u = 17 / W
#let P(x, y) = (x * u, -y * u)

// 左侧：彩色技能条
#let tree-node(x0, y0, x1, y1, fill-c, txt, txt-x, txt-size: 3.8pt, txt-fill: white) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill-c, stroke: none)
  draw.content(P(txt-x, (y0 + y1) / 2), text(size: txt-size, weight: "bold", fill: txt-fill, txt), anchor: "west")
}
#let skill-bar(y0, y1, fill-c, num, label) = {
  draw.rect(P(168, y0), P(284, y1), fill: fill-c, stroke: none)
  draw.content(P(190, (y0 + y1) / 2), text(size: 3.9pt, fill: luma(30), num), anchor: "center")
  draw.content(P(206, (y0 + y1) / 2), text(size: 3.9pt, fill: luma(30), label), anchor: "west")
}

// 右侧量规单元格：手动逐行排版
#let cell(x, y0, lines, size: 2.65pt, gap: 8.3) = {
  for (i, ln) in lines.enumerate() {
    draw.content(P(x, y0 + i * gap), text(size: size, fill: luma(30), ln), anchor: "north-west")
  }
}
// 表情脸
#let face(cx, cy, kind) = {
  draw.circle(P(cx, cy), radius: 12 * u, fill: white, stroke: 0.7pt + luma(70))
  draw.circle(P(cx - 3.6, cy - 3), radius: 1.1 * u, fill: luma(50), stroke: none)
  draw.circle(P(cx + 3.6, cy - 3), radius: 1.1 * u, fill: luma(50), stroke: none)
  if kind == "happy" {
    draw.bezier(P(cx - 6, cy + 2), P(cx + 6, cy + 2), P(cx - 3, cy + 8), P(cx + 3, cy + 8), stroke: 0.8pt + luma(50))
  } else if kind == "neutral" {
    draw.line(P(cx - 5, cy + 4), P(cx + 5, cy + 4), stroke: 0.8pt + luma(50))
  } else {
    draw.bezier(P(cx - 6, cy + 6), P(cx + 6, cy + 6), P(cx - 3, cy + 1), P(cx + 3, cy + 1), stroke: 0.8pt + luma(50))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左侧技能树 =====
  // 主干连接线
  draw.line(P(70, 14), P(70, 412), stroke: 0.8pt + luma(90))
  draw.line(P(70, 139), P(58, 139), stroke: 0.8pt + luma(90))
  for cy in (14, 97, 225, 331) {
    draw.line(P(70, cy), P(80, cy), stroke: 0.8pt + luma(90))
  }
  // 根节点
  draw.rect(P(0, 125), P(58, 152), fill: rgb("#6e6e6e"), stroke: none)
  draw.content(P(29, 138.5), text(size: 4.2pt, weight: "bold", fill: white, "合作"), anchor: "center")

  // 四个技能簇
  tree-node(80, 0, 150, 27, rgb("#3f7fb5"), [组织团队], 86)
  tree-node(80, 84, 150, 110, rgb("#9bbb59"), [参与 \ （混合）团队], 86)
  tree-node(80, 211, 150, 239, rgb("#d32152"), [营造 \ 团队氛围], 86)
  tree-node(80, 317, 150, 344, rgb("#3a4a8f"), [投入 \ 团队成果], 86)

  // 分支线到各技能条
  for cy in (10, 30, 51, 71) { draw.line(P(150, cy), P(158, cy), stroke: 0.6pt + luma(110)) }
  draw.line(P(158, 10), P(158, 71), stroke: 0.6pt + luma(110))
  for cy in (92, 113, 134, 155, 176, 197) { draw.line(P(150, cy), P(158, cy), stroke: 0.6pt + luma(110)) }
  draw.line(P(158, 92), P(158, 197), stroke: 0.6pt + luma(110))
  for cy in (220, 241, 262, 283, 304) { draw.line(P(150, cy), P(158, cy), stroke: 0.6pt + luma(110)) }
  draw.line(P(158, 220), P(158, 304), stroke: 0.6pt + luma(110))
  for cy in (326, 347, 368, 390, 412) { draw.line(P(150, cy), P(158, cy), stroke: 0.6pt + luma(110)) }
  draw.line(P(158, 326), P(158, 412), stroke: 0.6pt + luma(110))

  // 1–4 组织团队
  let blue = rgb("#b5d5e8")
  skill-bar(0, 17, blue, "1", "分配角色与任务")
  skill-bar(21, 38, blue, "2", "制定计划")
  skill-bar(42, 59, blue, "3", "跟进计划")
  skill-bar(63, 79, blue, "4", "相互提醒")
  // 5–10 参与团队
  let green = rgb("#cfe2a8")
  skill-bar(84, 100, green, "5", "为自己发声")
  skill-bar(105, 121, green, "6", "沟通")
  skill-bar(126, 142, green, "7", "协调任务")
  skill-bar(147, 163, green, "8", "给予反馈")
  skill-bar(168, 184, green, "9", "处理反馈")
  skill-bar(189, 205, green, "10", "重视差异")
  // 11–15 促进团队氛围
  let pink = rgb("#f1b7c6")
  skill-bar(211, 228, pink, "11", "寻求帮助")
  skill-bar(233, 249, pink, "12", "提供帮助")
  skill-bar(256, 270, pink, "13", "表现出兴趣")
  skill-bar(275, 291, pink, "14", "超额完成")
  skill-bar(295, 312, pink, "15", "鼓励他人")
  // 16–20 投入团队成果
  let lav = rgb("#b9c3de")
  skill-bar(317, 334, lav, "16", "分享信息")
  skill-bar(338, 355, lav, "17", "主动行动")
  skill-bar(360, 376, lav, "18", "积极建言")
  skill-bar(382, 398, lav, "19", "贡献质量")
  skill-bar(404, 420, lav, "20", "解决问题")

  // ===== 右侧量规表 =====
  // 行标签（左侧被截图裁切，仅显示后半段）
  draw.content(P(400, 114), text(size: 3.6pt, fill: luma(30))[分配角色 \ 与任务], anchor: "north-west")
  draw.content(P(400, 182), text(size: 3.6pt, fill: luma(30), "计划"), anchor: "north-west")
  draw.content(P(400, 252), text(size: 3.6pt, fill: luma(30), "跟进计划"), anchor: "north-west")
  draw.content(P(400, 316), text(size: 3.6pt, fill: luma(30), "相互提醒"), anchor: "north-west")

  // 类别纵向合并标题
  draw.rect(P(495, 104), P(589, 359), fill: rgb("#3f7fb5"), stroke: none)
  draw.content(P(503, 113), text(size: 3.8pt, weight: "bold", fill: white, "组织团队"), anchor: "north-west")

  // 四个等级列背景
  let cols = ((591, 718), (720, 846), (848, 974), (976, 1034))
  for (c0, c1) in cols {
    for (y0, y1) in ((104, 163), (166, 234), (238, 298), (301, 359)) {
      draw.rect(P(c0, y0), P(c1, y1), fill: rgb("#b8d9e8"), stroke: none)
    }
  }
  // 四个表情
  face(654, 84, "happy")
  face(782, 84, "happy")
  face(911, 84, "neutral")
  face(1014, 84, "sad")

  // 行 1：Verdeelt rollen en taken
  cell(598, 109, (
    "Je benoemt het gewenste eindresultaat van",
    "het team.",
    "Je neemt het initiatief bij het verdelen van",
    "rollen en taken.",
    "Je geeft teamgenoten de ruimte om de taken",
    "te doen die bij hun rol horen.",
  ))
  cell(727, 109, (
    "Je benoemt het gewenste eindresultaat van",
    "het team. Met hulp van anderen verdeel je",
    "rollen en taken.",
    "Je geeft teamgenoten vaak de ruimte om de",
    "taken te doen die bij hun rol horen, maar",
    "benoemt je er af en toe mee.",
  ))
  cell(855, 109, (
    "Je benoemt het gewenste eindresultaat van",
    "het team, maar kunt dit niet goed vertalen",
    "naar rollen en taken.",
    "Je geeft teamgenoten meestal de ruimte om",
    "de taken die bij hun rol horen te doen, maar",
    "benoemt je er vaak ongevraagd mee.",
  ))
  cell(983, 109, (
    "Je benoemt onvoldoende wat het gewenste",
    "eindresultaat van het team is en kunt dit niet",
    "vertalen naar rollen en taken.",
    "Je hindert jouw teamgenoten bij het doen",
    "van de taken die bij hun rol horen.",
  ))

  // 行 2：Maakt planning
  cell(598, 171, (
    "Je benoemt alle stappen die het team moet",
    "zetten om op tijd klaar te zijn.",
    "Je maakt samen een haalbare planning.",
    "Je hebt jouw werk op het afgesproken tijdstip",
    "af.",
  ))
  cell(727, 171, (
    "Je benoemt de meeste stappen die het team",
    "moet zetten om op tijd klaar te zijn.",
    "Je maakt samen een planning, maar deze",
    "blijkt niet altijd haalbaar.",
    "Je hebt jouw werk meestal op het",
    "afgesproken tijdstip af.",
  ))
  cell(855, 171, (
    "Je benoemt wat stappen die het team moet",
    "zetten om op tijd klaar te zijn.",
    "Je maakt samen een planning die onhaalbaar",
    "blijkt omdat jullie de tijd verkeerd inschatten.",
    "Je maakt jouw werk af, maar lang niet altijd",
    "op het afgesproken tijdstip.",
  ))
  cell(983, 171, (
    "Je benoemt geen enkele stap die het team",
    "moet zetten om op tijd klaar te zijn.",
    "Je bent niet betrokken bij het maken van een",
    "planning en weet niet wat haalbaar is.",
    "Je maakt nauwelijks afspraken over jouw",
    "werk. En als je dat al doet, dan is je werk",
    "meestal niet op tijd af.",
  ))

  // 行 3：Bewaakt planning
  cell(598, 243, (
    "Je kijkt regelmatig of ieders stappen nog",
    "steeds de juiste stappen zijn naar het",
    "eindresultaat.",
    "Je overlegt tijdig en past samen het werk aan",
    "als dat nodig is, ook je eigen werk.",
  ))
  cell(727, 243, (
    "Je ziet het wat laat als de planning aangepast",
    "moet worden.",
    "Je overlegt en maakt nieuwe afspraken en je",
    "past je eigen werk aan om het eindresultaat",
    "nog net op tijd te halen.",
  ))
  cell(855, 243, (
    "Je ziet het te laat als de planning aangepast",
    "moet worden.",
    "Je overlegt maar weet niet hoe en of het",
    "werk op tijd klaar komt.",
    "Je rekent vooral op anderen om het",
    "eindresultaat, te laat, te halen.",
  ))
  cell(983, 243, (
    "Je houdt je niet bezig met de stappen naar",
    "het eindresultaat.",
    "Je past je eigen werk niet aan.",
    "Teamgenoten moeten hun werk aanpassen",
    "en het eindresultaat wordt maar deels en te",
    "laat gehaald.",
  ))

  // 行 4：Spreekt elkaar aan
  cell(598, 307, (
    "Als een teamgenoot niet of minder meedoet",
    "of zich opvallend anders gedraagt, dan vraag",
    "je rustig wat er aan de hand is.",
    "Je maakt duidelijk wat je verwacht en vraagt",
    "je teamgenoot om mee te doen.",
  ))
  cell(727, 307, (
    "Als een teamgenoot niet of minder meedoet",
    "of zich opvallend anders gedraagt, dan vraag",
    "je licht geïrriteerd wat er aan de hand is.",
    "Je maakt min of meer duidelijk wat je",
    "verwacht en vraagt je teamgenoot om mee te",
    "doen.",
  ))
  cell(855, 307, (
    "Als een teamgenoot niet of minder meedoet",
    "of zich opvallend anders gedraagt, dan vraag",
    "je geïrriteerd wat er aan de hand is.",
    "Je maakt niet duidelijk wat je verwacht maar",
    "je vraagt je teamgenoot om mee te doen.",
  ))
  cell(983, 307, (
    "Als een teamgenoot niet of minder meedoet",
    "of zich opvallend anders gedraagt, dan ben je",
    "geïrriteerd of boos.",
    "Je vraagt niets meer van je teamgenoot.",
  ))
})
