// CeTZ 重绘的关键示意图（中文标注，附中文注释；各图与英文原图逐一对照）
#import "@preview/cetz:0.5.2": canvas, draw

// ---------- 图 1-1：气候变化的概念框架 ----------
// 原图：IPCC (2007) 综合框架示意图。上层为地球系统（气候过程驱动因素—气候变化—影响与脆弱性），
// 下层为人类系统（社会经济发展、减缓与适应），各框之间以粗箭头表示相互作用与反馈。
#let fig1-1-framework() = canvas(length: 0.82cm, {
  import draw: *
  let ink = rgb("#1f2a44")
  let arrowc = rgb("#8b7f58")
  let blue = rgb("#9fd3ee")
  let blueedge = rgb("#4b8fb5")
  let orange = rgb("#f6d28b")
  let orangeedge = rgb("#b58a35")
  let green = rgb("#9ccb6b")
  let greenedge = rgb("#4f7d2c")
  let brown = rgb("#e0a877")
  let brownedge = rgb("#9a6a3a")
  let earthbg = rgb("#e8f4fb")
  let humanbg = rgb("#fbf3df")
  let mk = (end: (symbol: "stealth", fill: arrowc, scale: 1.2))

  // 背景分区：上部地球系统（浅蓝），下部人类系统（浅黄）
  rect((0, 5.25), (14.2, 12.25), fill: earthbg, stroke: none)
  rect((0, 0), (14.2, 5.25), fill: humanbg, stroke: none)
  line((0, 5.25), (14.2, 5.25), stroke: (paint: luma(200), thickness: 0.5pt, dash: "dashed"))

  // 中央系统名称
  content((7.1, 6.75), text(size: 11pt, weight: "bold", fill: rgb("#243d7a"), "地球系统"))
  content((7.1, 4.45), text(size: 11pt, weight: "bold", fill: rgb("#7a2e1e"), "人类系统"))

  // 顶部蓝色框：气候变化及其表现
  rect((4.35, 8.85), (9.85, 11.5), fill: blue, stroke: 0.8pt + blueedge, radius: 2pt)
  content((7.1, 10.6), text(size: 8.6pt, weight: "bold", fill: rgb("#1c3a5e"), "气候变化"))
  content((5.35, 11.05), text(size: 6.8pt, fill: ink)[温度变化])
  content((8.85, 11.05), text(size: 6.8pt, fill: ink)[降水变化])
  content((6.05, 9.2), text(size: 6.8pt, fill: ink)[海平面上升])
  content((8.75, 9.2), text(size: 6.8pt, fill: ink)[极端事件])

  // 左侧橙色框：气候过程驱动因素
  rect((0.35, 5.55), (4.05, 8.45), fill: orange, stroke: 0.8pt + orangeedge, radius: 2pt)
  content((2.2, 8.08), text(size: 7.6pt, weight: "bold", fill: ink)[气候过程驱动因素])
  content((0.95, 7.58), text(size: 6.0pt, fill: ink)[温室气体])
  content((3.45, 7.58), text(size: 6.0pt, fill: ink)[气溶胶])
  // 两个重叠圆表示排放与浓度（完整置于框内）
  circle((2.2, 6.78), radius: 0.50, fill: rgb("#6c6250"), stroke: none)
  circle((2.2, 6.25), radius: 0.62, fill: rgb("#a5874f"), stroke: none)
  content((2.2, 6.80), text(size: 5.8pt, fill: white)[浓度])
  content((2.2, 6.25), text(size: 5.8pt, fill: white)[排放])

  // 右侧绿色框：影响与脆弱性
  rect((10.15, 6.0), (13.85, 8.45), fill: green, stroke: 0.8pt + greenedge, radius: 2pt)
  content((12.0, 8.12), text(size: 7.4pt, weight: "bold", fill: rgb("#204d1a"))[影响与脆弱性])
  content((10.85, 7.55), text(size: 6.0pt, fill: ink)[生态系统])
  content((13.1, 7.55), text(size: 6.0pt, fill: ink)[水资源])
  content((10.72, 6.40), text(size: 5.4pt, fill: ink)[粮食安全])
  content((12.0, 6.40), text(size: 5.4pt, fill: ink)[聚落与社会])
  content((13.28, 6.40), text(size: 5.4pt, fill: ink)[人类健康])

  // 底部棕色框：社会经济发展
  rect((4.25, 1.5), (9.85, 4.1), fill: brown, stroke: 0.8pt + brownedge, radius: 2pt)
  content((7.05, 3.72), text(size: 8.0pt, weight: "bold", fill: rgb("#5a2c12"))[社会经济发展])
  content((4.95, 3.3), text(size: 6.2pt, fill: ink)[治理])
  content((8.55, 3.3), text(size: 6.2pt, fill: ink)[健康])
  content((6.75, 3.05), text(size: 6.2pt, fill: ink)[素养])
  content((8.55, 2.7), text(size: 6.2pt, fill: ink)[公平])
  content((4.9, 2.35), text(size: 6.2pt, fill: ink)[技术])
  content((8.85, 2.2), text(size: 6.2pt, fill: ink)[人口])
  content((6.75, 2.15), text(size: 6.0pt, fill: ink)[生产与消费模式])
  content((8.65, 1.75), text(size: 5.8pt, fill: ink)[社会文化偏好])
  content((5.05, 1.72), text(size: 6.2pt, fill: ink)[贸易])

  // 底部绿色小框：减缓与适应
  rect((0.9, 0.35), (3.9, 1.3), fill: rgb("#6ba655"), stroke: 0.7pt + rgb("#3f6f2f"), radius: 2pt)
  content((2.4, 0.82), text(size: 8.0pt, weight: "bold", fill: white)[减缓])
  rect((10.3, 0.35), (13.3, 1.3), fill: rgb("#6ba655"), stroke: 0.7pt + rgb("#3f6f2f"), radius: 2pt)
  content((11.8, 0.82), text(size: 8.0pt, weight: "bold", fill: white)[适应])

  // 粗箭头：地球系统内部与跨系统联系
  // 驱动因素 → 气候变化
  line((3.9, 7.75), (4.68, 8.85), stroke: 3.2pt + arrowc, mark: mk)
  // 气候变化 → 影响与脆弱性
  line((9.85, 9.35), (10.15, 7.95), stroke: 3.2pt + arrowc, mark: mk)
  // 气候变化 → 驱动因素（反馈）
  line((4.95, 8.90), (4.12, 8.32), stroke: 2.2pt + arrowc, mark: mk)
  // 影响与脆弱性 → 气候变化（反馈）
  line((11.4, 8.45), (9.9, 9.35), stroke: 2.2pt + arrowc, mark: mk)
  // 社会经济发展 → 驱动因素
  line((4.3, 3.0), (2.2, 5.55), stroke: 3.0pt + arrowc, mark: mk)
  // 影响与脆弱性 → 社会经济发展
  line((11.3, 5.9), (8.9, 3.9), stroke: 3.0pt + arrowc, mark: mk)
  // 减缓 → 驱动因素
  line((1.6, 1.35), (1.6, 5.55), stroke: 3.2pt + arrowc, mark: mk)
  // 影响与脆弱性 → 适应
  line((12.4, 5.9), (12.4, 1.35), stroke: 3.2pt + arrowc, mark: mk)
  // 社会经济发展 ↔ 减缓 / 适应
  line((4.35, 2.2), (3.6, 1.0), stroke: 2.4pt + arrowc, mark: mk)
  line((3.7, 1.55), (4.3, 2.5), stroke: 2.4pt + arrowc, mark: mk)
  line((9.95, 2.2), (10.6, 1.0), stroke: 2.4pt + arrowc, mark: mk)
  line((10.45, 1.55), (9.9, 2.5), stroke: 2.4pt + arrowc, mark: mk)
  // 减缓 ↔ 适应（底部弧线）
  line((3.95, 0.55), (7.1, 0.25), (10.25, 0.55), stroke: 2.6pt + arrowc, mark: (start: (symbol: "stealth", fill: arrowc, scale: 1.0), end: (symbol: "stealth", fill: arrowc, scale: 1.0)))
})

// ---------- 图 1-12：科学研究过程模型 ----------
// 原图：加州大学伯克利分校古生物博物馆“理解科学”项目。四个相互作用的活动圈：
// 探索与发现、检验想法（收集数据/解释数据）、共同体分析与反馈、效益与成果；底部为科研伦理承诺。
#let fig1-12-science() = canvas(length: 0.78cm, {
  import draw: *
  let ink = rgb("#1f2a44")
  let pink = rgb("#f4a6a6")
  let green = rgb("#9ed49a")
  let teal = rgb("#8ecdd6")
  let purple = rgb("#dfb6d8")
  let grey = rgb("#8e8e8e")
  let arrowc = rgb("#6f6f6f")
  let mk = (end: (symbol: "stealth", fill: arrowc, scale: 1.1))

  // 四个大圆
  circle((7.1, 9.9), radius: 1.95, fill: pink, stroke: 1.4pt + ink)
  circle((7.1, 5.15), radius: 2.75, fill: green, stroke: 1.4pt + ink)
  circle((2.6, 2.45), radius: 1.7, fill: teal, stroke: 1.4pt + ink)
  circle((11.4, 2.45), radius: 1.7, fill: purple, stroke: 1.4pt + ink)

  // 顶部圆：探索与发现
  content((7.1, 11.4), text(size: 7.2pt, weight: "bold", fill: ink)[探索与发现])
  content((6.35, 10.55), text(size: 5.6pt, fill: ink)[进行观察])
  content((7.85, 10.55), text(size: 5.6pt, fill: ink)[提出问题])
  content((7.1, 9.95), text(size: 5.6pt, fill: ink)[分享数据与想法])
  content((6.3, 9.3), text(size: 5.6pt, fill: ink)[寻找灵感])
  content((7.9, 9.3), text(size: 5.6pt, fill: ink)[查阅文献])

  // 中央圆：检验想法（上半收集数据，下半解释数据）
  line((4.55, 5.55), (9.65, 5.55), stroke: 1.0pt + ink)
  content((7.1, 7.2), text(size: 8.2pt, weight: "bold", fill: ink)[检验想法])
  content((7.1, 6.55), text(size: 6.6pt, weight: "bold", fill: ink)[收集数据])
  content((5.35, 6.05), text(size: 5.4pt, fill: ink)[假设])
  content((7.1, 6.05), text(size: 5.4pt, fill: ink)[预期结果/观测])
  content((8.95, 6.05), text(size: 5.4pt, fill: ink)[实际结果/观测])
  content((7.1, 5.05), text(size: 6.6pt, weight: "bold", fill: ink)[解释数据])
  content((7.1, 4.6), text(size: 5.2pt, fill: ink)[支持、矛盾、意外或无定论的数据可能……])
  content((5.25, 3.95), text(size: 5.2pt, fill: ink)[……支持一个假设])
  content((7.1, 3.65), text(size: 5.2pt, fill: ink)[……反对一个假设])
  content((8.95, 3.95), text(size: 5.2pt, fill: ink)[……引发修正的假设])
  content((8.8, 3.25), text(size: 5.2pt, fill: ink)[……促使修改假设])
  content((7.1, 1.75), text(size: 8.0pt, weight: "bold", fill: ink)[检验想法])

  // 左下圆：效益与成果
  content((2.6, 1.55), text(size: 6.4pt, weight: "bold", fill: ink)[效益与成果])
  content((1.95, 3.1), text(size: 5.4pt, fill: ink)[开发技术])
  content((3.3, 3.1), text(size: 5.4pt, fill: ink)[回应社会问题])
  content((1.75, 2.45), text(size: 5.4pt, fill: ink)[积累知识])
  content((3.5, 2.45), text(size: 5.4pt, fill: ink)[服务政策])
  content((1.9, 1.8), text(size: 5.4pt, fill: ink)[满足好奇])
  content((3.35, 1.8), text(size: 5.4pt, fill: ink)[解决日常问题])

  // 右下圆：共同体分析与反馈
  content((11.4, 1.25), text(size: 6.0pt, weight: "bold", fill: ink)[共同体分析与反馈])
  content((10.6, 3.35), text(size: 5.4pt, fill: ink)[反馈与同行评议])
  content((12.2, 3.35), text(size: 5.4pt, fill: ink)[重复验证])
  content((10.75, 2.75), text(size: 5.4pt, fill: ink)[同事讨论])
  content((12.1, 2.75), text(size: 5.4pt, fill: ink)[成果发表])
  content((10.8, 2.08), text(size: 5.4pt, fill: ink)[提出新问题/想法])
  content((12.15, 2.08), text(size: 5.4pt, fill: ink)[理论构建])

  // 圆之间的循环箭头
  line((5.35, 9.0), (4.75, 7.9), stroke: 2.2pt + arrowc, mark: mk)
  line((9.0, 7.85), (9.35, 8.95), stroke: 2.2pt + arrowc, mark: mk)
  line((4.5, 4.1), (4.0, 3.45), stroke: 2.2pt + arrowc, mark: mk)
  line((10.15, 3.35), (9.7, 4.05), stroke: 2.2pt + arrowc, mark: mk)
  line((4.6, 1.45), (7.0, 0.8), (9.4, 1.45), stroke: 2.2pt + arrowc, mark: (start: (symbol: "stealth", fill: arrowc, scale: 0.9), end: (symbol: "stealth", fill: arrowc, scale: 0.9)))
  line((11.0, 4.45), (12.9, 5.4), (13.6, 8.2), (10.7, 9.5), stroke: 2.2pt + arrowc, mark: mk)
  line((3.2, 8.2), (2.4, 5.2), (5.1, 3.9), stroke: 2.2pt + arrowc, mark: mk)

  // 左侧输入与右侧输入
  line((0.25, 10.6), (4.75, 10.6), stroke: 2.0pt + rgb("#c7c2a8"), mark: (end: (symbol: "stealth", fill: rgb("#c7c2a8"))))
  content((2.5, 11.05), text(size: 5.4pt, fill: ink)[新技术　实际问题　好奇心])
  line((13.75, 10.6), (9.45, 10.6), stroke: 2.0pt + rgb("#c7c2a8"), mark: (end: (symbol: "stealth", fill: rgb("#c7c2a8"))))
  content((11.6, 11.05), text(size: 5.4pt, fill: ink)[个人动机　机缘巧合　意外观察])

  // 底部伦理承诺横幅
  content((7.1, 0.15), text(size: 6.6pt, weight: "bold", fill: ink)[以诚实、准确、透明、全面、可重复与合作的伦理承诺开展工作])
})
