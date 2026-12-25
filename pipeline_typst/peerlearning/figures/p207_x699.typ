// 原图 p207_x699.jpeg：IKARion 课程页面上的团队参与度自评弹窗与右侧参与度可视化
#set page(width: 16cm, height: 16 * 617 / 680 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 6.2pt, fill: luma(40))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 617
#let u = 16 / W
#let P(x, y) = (x * u, -y * u)
#let navy = rgb("#1c3558")
#let blue = rgb("#2b5d94")
#let panel = rgb("#f2f2f2")
#let green = rgb("#8bc34a")

#let txt(x, y, t, size: 6.4pt, fill: luma(40), anchor: "west", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight, t), anchor: anchor)
}
#let mail(x, y) = {
  draw.rect(P(x - 4, y - 3), P(x + 4, y + 3), fill: navy, stroke: none)
  draw.line(P(x - 4, y - 3), P(x, y + 0.5), P(x + 4, y - 3), stroke: 0.5pt + white)
}
#let chat(x, y) = {
  draw.circle(P(x, y), radius: 3.4 * u, fill: navy, stroke: none)
  draw.line(P(x - 2, y + 3), P(x - 3.5, y + 5), P(x - 0.5, y + 3), close: true, fill: navy, stroke: none)
}
#let check(x, y) = draw.line(P(x - 3.5, y), P(x - 1, y + 2.8), P(x + 4.5, y - 3.5), stroke: 1.1pt + navy)
#let cross(x, y) = {
  draw.line(P(x - 2.8, y - 2.8), P(x + 2.8, y + 2.8), stroke: 0.9pt + luma(110))
  draw.line(P(x - 2.8, y + 2.8), P(x + 2.8, y - 2.8), stroke: 0.9pt + luma(110))
}
// 五级单选圆
#let radio-row(x, y) = {
  for i in range(0, 5) {
    draw.circle(P(x + i * 12, y), radius: 4.2 * u, fill: white, stroke: 0.8pt + luma(70))
    if i == 1 { draw.circle(P(x + i * 12, y), radius: 2.0 * u, fill: luma(50), stroke: none) }
  }
}
// 文件/链接小图标
#let doc-icon(x, y, col: blue) = {
  draw.rect(P(x - 5, y - 7), P(x + 5, y + 7), fill: col, stroke: none)
  for i in range(0, 3) { draw.line(P(x - 3, y - 3 + i * 3), P(x + 3, y - 3 + i * 3), stroke: 0.5pt + white) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 顶部站头 =====
  txt(43, 22, "IKARion", size: 11pt, fill: navy)
  draw.circle(P(104, 20), radius: 8 * u, stroke: 1.4pt + rgb("#c0392b"))
  draw.circle(P(104, 20), radius: 2.4 * u, fill: rgb("#c0392b"), stroke: none)
  for a in (20deg, 110deg, 200deg, 290deg) {
    draw.line(P(104 + 8 * calc.cos(a), 20 + 8 * calc.sin(a)), P(104 + 15 * calc.cos(a), 20 + 15 * calc.sin(a)), stroke: 1.2pt + rgb("#c0392b"))
  }
  txt(428, 10, "英语 ▾", size: 5.4pt)
  txt(476, 10, "0", size: 5.4pt)
  mail(466, 10)
  draw.rect(P(606, 4), P(620, 24), fill: luma(200), stroke: none)
  draw.circle(P(613, 12), radius: 4 * u, fill: luma(160), stroke: none)

  // 导航条
  draw.rect(P(0, 40), P(W, 62), fill: navy, stroke: none)
  draw.rect(P(50, 42), P(100, 62), fill: white, stroke: none)
  txt(75, 52, "导航", size: 6pt, anchor: "center")

  // 课程标题与面包屑
  txt(48, 88, "Usability / User Experience Design (ITD5-HCD / SWT WPF, Janneck)", size: 10pt, fill: luma(35))
  txt(48, 111, "首页  /  我的课程  /  ", size: 5.8pt, fill: blue)
  txt(132, 111, "Usability / User Experience Design (ITD5-HCD / SWT...", size: 5.8pt, fill: blue)

  // ===== 左侧内容页 =====
  draw.rect(P(48, 136), P(496, H), fill: rgb("#e9e9e9"), stroke: none)
  draw.rect(P(60, 149), P(490, H), fill: white, stroke: none)

  txt(75, 170, "信息", size: 8pt, fill: blue)
  txt(75, 198, "日程：", size: 6.4pt, weight: "bold")
  txt(75, 218, "讲座：周二 8.15–9.45，1.-1.10，Sta...", size: 6.2pt)
  txt(75, 236, "实践课（每两周）：周二 10–11.30，周二 1...", size: 6.2pt)
  draw.rect(P(75, 255), P(88, 267), fill: green, stroke: none)
  txt(95, 261, "信息与问题", size: 6.2pt, fill: blue)
  doc-icon(82, 280, col: rgb("#6fa8dc"))
  txt(95, 281, "实践课暂定分组", size: 6.2pt, fill: blue)

  txt(75, 320, "项目工作", size: 8pt, fill: blue)
  doc-icon(82, 348, col: rgb("#9dc3e6"))
  txt(95, 349, "考核信息", size: 6.2pt, fill: blue)
  doc-icon(82, 368, col: rgb("#9dc3e6"))
  txt(95, 369, "项目工作可选主题…", size: 6.2pt, fill: blue)

  txt(75, 408, "幻灯片", size: 8pt, fill: blue)

  txt(75, 466, "最后学期的实践任务…", size: 8pt, fill: blue)
  txt(75, 484, "在最后一个学期阶段，你将……", size: 6.2pt)
  txt(75, 497, "执行。在本阶段将……", size: 6.2pt)
  txt(75, 510, "此外，这里还有关于……的指南", size: 6.2pt)
  txt(75, 530, "提交：通过邮件单独提交！（成果也欢迎", size: 5.8pt, fill: rgb("#c0392b"), weight: "bold")
  txt(75, 542, "补充到你的项目工作论文中）。", size: 5.8pt, fill: rgb("#c0392b"), weight: "bold")
  draw.rect(P(75, 567), P(86, 579), fill: rgb("#c0392b"), stroke: none)
  txt(94, 573, "屏幕录制软件 Microsoft Expression Encoder 指南 96.7KB PDF 文档", size: 5.8pt, fill: rgb("#2b5d94"))
  draw.rect(P(75, 588), P(86, 600), fill: rgb("#c0392b"), stroke: none)
  txt(94, 594, "眼动追踪软件 NYAN 指南 606.8KB PDF 文档", size: 5.8pt, fill: rgb("#2b5d94"))

  // ===== 中央弹窗 =====
  draw.rect(P(211, 191), P(467, 511), fill: white, stroke: 1.2pt + luma(60))
  txt(224, 206, "请评估你在当前作业中的", size: 7pt, weight: "bold")
  txt(224, 218, "团队参与情况！", size: 7pt, weight: "bold")
  txt(447, 202, "×", size: 7pt, fill: luma(120), anchor: "center")
  draw.line(P(222, 230), P(456, 230), stroke: 0.5pt + luma(200))

  txt(224, 253, "1)  我关注了团队成员的贡献。", size: 6.4pt)
  txt(238, 278, "完全不符（0 分）", size: 5.1pt)
  radio-row(298, 278)
  txt(360, 278, "完全符合（4 分）", size: 5.1pt)

  txt(224, 317, "2)  我参与了团队工作，并通过阅读文献或", size: 6.4pt)
  txt(224, 329, "思考团队任务来准备贡献。", size: 6.4pt)
  txt(238, 376, "完全不符（0 分）", size: 5.1pt)
  radio-row(298, 376)
  txt(360, 376, "完全符合（4 分）", size: 5.1pt)

  txt(224, 413, "3)  我撰写了在线和线下的贡献，", size: 6.4pt)
  txt(224, 425, "推动了团队工作。", size: 6.4pt)
  txt(238, 458, "完全不符（0 分）", size: 5.1pt)
  radio-row(298, 458)
  txt(360, 458, "完全符合（4 分）", size: 5.1pt)

  draw.rect(P(211, 484), P(467, 511), fill: white, stroke: 0.6pt + luma(180))
  draw.rect(P(380, 491), P(456, 505), fill: navy, stroke: none)
  draw.rect(P(388, 495), P(394, 501), fill: white, stroke: none)
  txt(400, 498, "保存", size: 6.2pt, fill: white)

  // ===== 右侧栏 =====
  draw.rect(P(516, 128), P(660, H), fill: panel, stroke: 0.5pt + luma(210))
  draw.rect(P(516, 128), P(660, 131), fill: rgb("#c0392b"), stroke: none)
  txt(524, 150, "我的团队", size: 7.4pt, weight: "bold")
  draw.line(P(631, 147), P(637, 153), P(643, 147), stroke: 1.2pt + navy)
  // 表头
  txt(523, 172, "编号", size: 4.4pt, weight: "bold")
  txt(543, 172, "姓名", size: 4.8pt, weight: "bold")
  txt(583, 172, "在线", size: 5pt, weight: "bold")
  txt(617, 172, "联系", size: 5pt, weight: "bold")
  // 成员列表
  let members = (("1.", "Dennis Adeko", false), ("2.", "Martina Conrad", false), ("3.", "Theresa Lamprec...", true), ("4.", "Tim Sievers", false), ("5.", "Verena Münster", true))
  for (i, m) in members.enumerate() {
    let y = 190 + i * 11
    txt(524, y, m.at(0), size: 5pt)
    txt(536, y, m.at(1), size: 5pt, weight: if i == 2 { "bold" } else { "regular" })
    if m.at(2) { check(603, y) } else { cross(603, y) }
    mail(630, y)
    chat(646, y)
  }
  draw.circle(P(528, 242), radius: 2.6 * u, fill: navy, stroke: none)
  draw.circle(P(523, 245), radius: 2.4 * u, fill: navy, stroke: none)
  draw.circle(P(533, 245), radius: 2.4 * u, fill: navy, stroke: none)
  txt(538, 242, "联系团队", size: 5.2pt)
  mail(630, 242)

  // 分隔与工作区
  draw.rect(P(516, 253), P(660, 261), fill: white, stroke: none)
  txt(524, 273, "我的团队工作", size: 7pt, weight: "bold")
  // 四个功能按钮
  let tiles = ((524, 282, "待办清单", false), (578, 282, "参与度", true), (625, 282, "可用时间", false), (524, 327, "团队氛围", false))
  for (x, y, t, active) in tiles {
    let w = if t == "可用时间" { 33 } else { 49 }
    draw.rect(P(x, y), P(x + w, y + 36), fill: if active { navy } else { white }, stroke: if active { none } else { 0.5pt + luma(200) })
    let col = if active { white } else { navy }
    if t == "待办清单" {
      draw.rect(P(x + 18, y + 6), P(x + 31, y + 23), stroke: 0.9pt + col)
      for i in range(0, 3) { draw.line(P(x + 21, y + 10 + i * 4), P(x + 28, y + 10 + i * 4), stroke: 0.6pt + col) }
    } else if t == "参与度" {
      for i in range(0, 3) { draw.rect(P(x + 16 + i * 6, y + 15 - i * 4), P(x + 20 + i * 6, y + 21), fill: col, stroke: none) }
      draw.line(P(x + 14, y + 22), P(x + 35, y + 22), stroke: 0.8pt + col)
    } else if t == "可用时间" {
      draw.rect(P(x + 10, y + 8), P(x + 24, y + 22), radius: 1 * u, stroke: 0.9pt + col)
      for i in range(0, 3) { draw.line(P(x + 12, y + 11 + i * 4), P(x + 22, y + 11 + i * 4), stroke: 0.6pt + col) }
    } else {
      draw.circle(P(x + 24, y + 14), radius: 7 * u, fill: navy, stroke: none)
      draw.circle(P(x + 21, y + 12), radius: 1 * u, fill: white, stroke: none)
      draw.circle(P(x + 27, y + 12), radius: 1 * u, fill: white, stroke: none)
      draw.bezier(P(x + 20, y + 16), P(x + 28, y + 16), P(x + 22, y + 20), P(x + 26, y + 20), stroke: 0.8pt + white)
    }
    txt(x + w / 2, y + 30, t, size: 4.0pt, fill: if active { white } else { luma(70) }, anchor: "center")
  }
  // 评估按钮与光标
  draw.rect(P(524, 364), P(648, 381), fill: rgb("#8b98a6"), stroke: none)
  draw.line(P(532, 377), P(538, 366), stroke: 1pt + white)
  txt(542, 372, "评估参与度", size: 5.4pt, fill: white)
  draw.line(P(642, 371), P(654, 389), P(647, 389), P(651, 400), P(646, 402), P(642, 391), P(637, 398), close: true, fill: black, stroke: white)
  // 图例
  let leg = (("关注贡献", rgb("#c9ced4")), ("准备贡献", rgb("#8b98a6")), ("撰写贡献", navy))
  for (i, l) in leg.enumerate() {
    draw.rect(P(526, 392 + i * 11), P(536, 401 + i * 11), fill: l.at(1), stroke: none)
    txt(540, 397 + i * 11, l.at(0), size: 5.2pt)
  }
  // 堆叠柱（右侧小图）
  let mini = (
    (536, 552, 498, 442, false),
    (558, 574, 528, 468, false),
    (581, 598, 483, 442, true),
    (604, 620, 522, 477, false),
    (626, 642, 535, 497, false),
  )
  draw.line(P(530, 577), P(648, 577), stroke: 0.6pt + luma(90))
  for (x0, x1, ytop, ymid, active) in mini {
    draw.rect(P(x0, ytop), P(x1, 577), fill: if active { navy } else { rgb("#8a8a8a") }, stroke: none)
    draw.rect(P(x0, ymid), P(x1, ytop), fill: if active { rgb("#b9c3cb") } else { rgb("#d2d2d2") }, stroke: none)
  }
  for (i, x) in ((1, 544), (2, 566), (3, 589), (4, 612), (5, 634)) {
    txt(x, 587, str(i), size: 5pt, anchor: "center")
  }
  txt(589, 598, "团队成员编号", size: 5.2pt, anchor: "center", weight: "bold")
  txt(524, 612, "可视化说明", size: 5.2pt, weight: "bold")
  draw.line(P(652, 607), P(658, 613), P(652, 619), stroke: 1.2pt + navy)
})
