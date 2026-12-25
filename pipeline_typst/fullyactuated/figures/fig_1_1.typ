// 图 1.1 Alberto Isidori 教授在做报告（原图 1360×732 px，报告幻灯片截图；照片为矢量示意近似）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: (14 * 732 / 1360) * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 7.4pt, fill: black, lang: "en")

#let PW = 1360
#let PH = 732
#let u = 14 / PW
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let red = rgb("#d42a2a")
#let blue = rgb("#2a64b0")
#let lblue = rgb("#9fc6e6")
#let gridblue = rgb("#c9def0")

// 文本行（支持行内红色强调词）
#let body(x, y, content, size: 7.4pt) = draw.content(P(x, y), text(size: size, content), anchor: "west")

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: rgb("#f7fbfe"), stroke: none)

  // 背景右上/右侧的浅蓝几何装饰
  draw.line(P(1060, 0), P(1360, 170), P(1360, 0), close: true, fill: rgb("#dcebf7"), stroke: none)
  draw.line(P(1180, 0), P(1360, 95), P(1360, 0), close: true, fill: rgb("#c3ddf2"), stroke: none)
  for i in range(7) {
    draw.line(P(1040 + i * 30, 0), P(1360, 250 + i * 22), stroke: 0.6pt + gridblue)
  }
  // 左下角蓝色三角装饰
  draw.line(P(0, 560), P(120, 732), P(0, 732), close: true, fill: rgb("#bfe0f3"), stroke: none)
  draw.line(P(0, 640), P(60, 732), P(0, 732), close: true, fill: rgb("#58a9dc"), stroke: none)
  // 右下角几何线
  for i in range(4) {
    draw.line(P(1280 + i * 12, 560), P(1360, 690 - i * 14), stroke: 0.5pt + gridblue)
  }

  // ============ 左上角校徽 + 馆名 ============
  draw.rect(P(72, 28), P(152, 106), fill: rgb("#2566b3"), stroke: none, radius: 2pt)
  draw.rect(P(83, 40), P(141, 94), fill: white, stroke: 1.5pt + rgb("#2566b3"))
  draw.line(P(90, 48), P(134, 48), stroke: 2pt + rgb("#2566b3"))
  draw.line(P(90, 86), P(134, 86), stroke: 2pt + rgb("#2566b3"))
  draw.line(P(112, 48), P(112, 86), stroke: 2.2pt + rgb("#c03030"))
  draw.line(P(100, 60), P(124, 60), stroke: 2pt + rgb("#c03030"))
  draw.line(P(100, 72), P(124, 72), stroke: 1.6pt + rgb("#2566b3"))
  draw.content(P(112, 112), text(font: ("Malgun Gothic", "Noto Sans SC"), size: 4.4pt, fill: rgb("#1b4d8a"))[서울대학교 중앙도서관], anchor: "center")
  draw.content(P(112, 122), text(font: "Arial", size: 3.0pt, fill: rgb("#1b4d8a"))[首尔大学图书馆], anchor: "center")

  // ============ 左下角报告照片（示意近似） ============
  // 背景墙
  draw.rect(P(44, 464), P(404, 708), fill: rgb("#cfc8bd"), stroke: 0.8pt + rgb("#888888"))
  draw.line(P(44, 520), P(404, 520), stroke: 0.5pt + rgb("#b5aea3"))
  draw.line(P(180, 464), P(180, 708), stroke: 0.5pt + rgb("#b5aea3"))
  // 人物：深色西装肩部
  draw.line(P(95, 708), P(110, 608), P(175, 560), P(255, 560), P(320, 610), P(340, 708), close: true, fill: rgb("#2b2f3a"), stroke: none)
  // 衬衫与领带
  draw.line(P(198, 566), P(222, 618), P(248, 566), close: true, fill: white, stroke: none)
  draw.line(P(216, 580), P(230, 580), P(236, 642), P(222, 650), P(210, 642), close: true, fill: rgb("#3a3f55"), stroke: none)
  // 头部
  draw.circle(P(220, 512), radius: 48 * u, fill: rgb("#d9ad8e"), stroke: none)
  draw.line(P(172, 500), P(175, 468), P(205, 452), P(245, 452), P(268, 472), P(270, 505), P(255, 490), P(230, 482), P(200, 486), P(182, 502), close: true, fill: rgb("#b9b2a8"), stroke: none)
  // 五官（简笔）
  draw.line(P(200, 512), P(210, 512), stroke: 1.1pt + rgb("#5a4032"))
  draw.line(P(228, 512), P(238, 512), stroke: 1.1pt + rgb("#5a4032"))
  draw.line(P(218, 520), P(222, 535), P(214, 538), stroke: 0.8pt + rgb("#8a6048"))
  draw.line(P(204, 550), P(236, 550), stroke: 1.0pt + rgb("#7a4a3a"))
  // 讲台
  draw.line(P(88, 708), P(96, 648), P(345, 640), P(356, 708), close: true, fill: rgb("#8a5a3c"), stroke: 0.6pt + rgb("#5e3d28"))
  draw.line(P(96, 648), P(345, 640), stroke: 1.2pt + rgb("#5e3d28"))
  // 麦克风
  draw.line(P(300, 612), P(278, 572), P(250, 562), stroke: 1.6pt + rgb("#222222"))
  draw.circle(P(247, 560), radius: 8 * u, fill: rgb("#222222"), stroke: none)

  // ============ 右侧白色内容面板 ============
  draw.rect(P(422, 57), P(1318, 718), fill: white, stroke: 0.6pt + rgb("#d8d8d8"))
  // 标题框
  draw.rect(P(663, 96), P(1051, 132), fill: rgb("#d6e8f5"), stroke: 0.9pt + rgb("#7a9cb8"))
  draw.content(P(857, 114), text(size: 9.2pt, fill: ink)[MIMO 系统去哪儿了？], anchor: "center")

  // 第一段
  body(500, 180, [20 世纪 60 年代末和 70 年代初，对内部结构的分析])
  body(500, 210, [a MIMO #text(fill: red)[线性] system, of how this structure can be affected by])
  body(500, 240, [反馈与输出注入，以及利用这些])
  body(500, 269, [分析以解决镇定、跟踪、解耦、故障])
  body(500, 301, [isolation all developed #text(fill: red)[相辅相成].])

  // 第二段
  body(500, 360, [Inexplicably, in the case of #text(fill: red)[非线性] systems, while most of the])
  body(500, 388, [内部结构分析方法已经])
  body(500, 418, [在 20 世纪 80 年代和 90 年代初得到便利扩展，从 90 年代中期])
  body(500, 447, [20 世纪 90 年代，MIMO 非线性反馈设计问题的研究])
  body(500, 479, [systems came to a (almost complete) #text(fill: red)[失速].])

  // 第三段
  body(500, 538, [为什么会这样？])
  body(500, 566, [这些问题的研究无关紧要吗？])
  body(500, 597, [还是因为太难了？])
})
