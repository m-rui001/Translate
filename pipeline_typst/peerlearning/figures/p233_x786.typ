// 原图 p233_x786.jpeg：Viewbrics “Beoordelen op presenteren” 技能簇与子技能界面
#set page(width: 13.5cm, height: 13.5 * 376 / 680 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 5.6pt, fill: luma(50))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 376
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let purple = rgb("#43257e")

// 带白色对勾的绿色圆
#let check(x, y) = {
  draw.circle(P(x, y), radius: 7.2 * u, fill: rgb("#6cc04a"), stroke: none)
  draw.line(P(x - 3.5, y + 0.3), P(x - 1.0, y + 3.2), P(x + 4.0, y - 3.0), stroke: 1.6pt + white)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部蓝色导航栏
  draw.rect(P(0, 0), P(W, 24), fill: rgb("#2e8ec4"), stroke: none)
  draw.content(P(6, 12), text(size: 7pt, fill: white, "< 仪表盘"), anchor: "west")
  draw.content(P(340, 12), text(size: 7.4pt, fill: white, "评价演讲"), anchor: "center")
  for i in range(0, 3) {
    draw.line(P(654, 7 + i * 5), P(672, 7 + i * 5), stroke: 1.3pt + white)
  }

  // 四步进度条
  draw.line(P(152, 32), P(244, 32), P(254, 40), P(244, 48), P(152, 48), close: true, fill: rgb("#3a97cc"), stroke: none)
  draw.content(P(168, 40), text(size: 5.2pt, fill: white, "1  自我评估"), anchor: "west")
  draw.rect(P(252, 32), P(380, 48), fill: rgb("#e4e4e4"), stroke: none)
  draw.content(P(266, 40), text(size: 5.2pt, fill: luma(90), "2  分析总结"), anchor: "west")
  draw.rect(P(380, 32), P(506, 48), fill: rgb("#e4e4e4"), stroke: none)
  draw.content(P(394, 40), text(size: 5.2pt, fill: luma(90), "3  阅读建议与优点"), anchor: "west")
  draw.rect(P(506, 32), P(650, 48), fill: rgb("#e4e4e4"), stroke: none)
  draw.content(P(520, 40), text(size: 5.2pt, fill: luma(90), "4  制定学习目标"), anchor: "west")

  // 标题
  draw.content(P(416, 68), text(size: 8pt, fill: rgb("#2e8ec4"), "表现主义—第 1 次"), anchor: "center")

  // 左侧紫色标注与箭头
  draw.content(P(18, 123), text(size: 8.4pt, weight: "bold", fill: purple, "技能簇"), anchor: "west")
  draw.line(P(95, 123), P(122, 123), stroke: 1.4pt + purple, mark: (end: "stealth", scale: 0.55, fill: purple))
  draw.content(P(42, 200), text(size: 8.4pt, weight: "bold", fill: purple, "子技能"), anchor: "west")
  draw.line(P(104, 200), P(127, 200), stroke: 1.4pt + purple, mark: (end: "stealth", scale: 0.55, fill: purple))

  // 技能表卡片
  draw.rect(P(157, 98), P(640, 331), fill: white, stroke: 0.8pt + luma(180))
  draw.line(P(310, 98), P(310, 331), stroke: 0.7pt + luma(200))
  draw.line(P(450, 98), P(450, 331), stroke: 0.7pt + luma(200))
  draw.line(P(157, 131), P(640, 131), stroke: 0.7pt + luma(200))

  // 表头：三个技能簇及绿点
  draw.content(P(166, 109), text(size: 5.4pt, weight: "bold", fill: luma(35), "选择并组织内容"), anchor: "west")
  draw.content(P(316, 109), text(size: 5.2pt, weight: "bold", fill: luma(35), "获得并保持可信度"), anchor: "west")
  draw.content(P(456, 109), text(size: 5.4pt, weight: "bold", fill: luma(35), "展现感染力"), anchor: "west")
  for i in range(0, 5) { draw.circle(P(170 + i * 7, 121), radius: 2.2 * u, fill: rgb("#6cc04a"), stroke: none) }
  for i in range(0, 3) { draw.circle(P(322 + i * 7, 121), radius: 2.2 * u, fill: rgb("#6cc04a"), stroke: none) }
  for i in range(0, 2) { draw.circle(P(462 + i * 7, 121), radius: 2.2 * u, fill: rgb("#6cc04a"), stroke: none) }

  // 子技能行
  let rows = (
    "拟订恰当的引言",
    "运用图像与声音强化主题",
    "有效组织演讲结构",
    "作总结与结论",
    "选择适合受众与场合的主题",
    "查找、筛选并使用可靠且吸引人的辅助材料",
  )
  for (i, r) in rows.enumerate() {
    let y = 143 + i * 21.5
    check(170, y)
    draw.content(P(186, y), text(size: 5.4pt, fill: luma(60), r), anchor: "west")
  }

  // 右下绿色提交按钮
  draw.rect(P(532, 336), P(640, 353), fill: rgb("#6cc04a"), stroke: none)
  draw.content(P(586, 344.5), text(size: 4.8pt, weight: "bold", fill: white, "提交评价"), anchor: "center")
})
