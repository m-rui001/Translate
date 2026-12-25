// =====================================================================
// 图 1.12 —— 驾驭不确定性的方法框架（知识网络）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig01-12.png（938×706 px）
// 画面：由三角形支承与多个节点构成的网络；标注 I/II/III 分区、编号 1–6
// 的方法领域（动机/数据/模型/结构、方法、分类、识别、可视化、设计方法、
// 安全性、灵活性、稳健性、韧性、过程链、主动与半主动过程）
// 以及“驾驭不确定性的不确定性”“分析、量化与评估”“方法 & 技术”等虚线团块。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 938
#set page(width: 14cm, height: 706 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let bg = rgb("#f2f2f2")

// 节点黑点
#let node(x, y) = draw.circle(P(x, y), radius: 5 * u, fill: ink, stroke: none)

// 带框标签
#let boxl(x, y, w, h, body) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: white, stroke: 1.0pt + ink)
  draw.content(P(x + w / 2, y + h / 2), body, anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(938, 706), fill: white, stroke: none)

  // 左侧三个分区标记 I/II/III
  draw.content(P(35, 290), text(size: 14pt)[I], anchor: "center")
  draw.content(P(35, 420), text(size: 14pt)[II], anchor: "center")
  draw.content(P(35, 560), text(size: 14pt)[III], anchor: "center")
  draw.content(P(45, 130), text(size: 11pt)[驾驭], anchor: "center")
  draw.content(P(45, 162), text(size: 11pt)[不确定性], anchor: "center")
  draw.content(P(45, 194), text(size: 11pt)[的], anchor: "center")
  draw.content(P(45, 224), text(size: 11pt)[不确定性], anchor: "center")

  // ===== 支承三角形与地面 =====
  draw.line(P(250, 650), P(310, 560), P(380, 650), close: true, stroke: 1.2pt + ink)
  draw.line(P(240, 655), P(390, 655), stroke: 1.2pt + ink)
  for i in range(8) {
    draw.line(P(250 + i * 18, 655), P(240 + i * 18, 675), stroke: 0.8pt + ink)
  }

  // ===== 网络节点 =====
  let nA = (110, 560)   // 左下
  let nB = (250, 655)   // 左下支点
  let nC = (380, 650)   // 三角右支点
  let nD = (540, 650)   // 底中
  let nE = (720, 650)   // 右下
  let nF = (810, 560)   // 右下远
  let nG = (250, 430)   // 中左
  let nH = (370, 470)   // 中左内
  let nI = (480, 520)   // 中
  let nJ = (560, 430)   // 中右
  let nK = (650, 360)   // 右上内
  let nL = (760, 300)   // 右上
  let nM = (530, 220)   // 顶部
  let nN = (470, 330)   // 左上内
  let nO = (350, 290)   // 左上
  let nP = (660, 470)   // 中右
  let nQ = (810, 420)   // 右

  // 网络连线
  let edges = (
    (nA, nB), (nB, nC), (nC, nD), (nD, nE), (nE, nF),
    (nA, nG), (nG, nH), (nH, nI), (nI, nJ), (nJ, nP),
    (nP, nK), (nK, nL), (nL, nM), (nM, nN), (nN, nO),
    (nO, nG), (nH, nN), (nI, nJ), (nJ, nQ), (nQ, nF),
    (nK, nP), (nO, nA), (nM, nK), (nN, nH),
  )
  for (a, b) in edges {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.0pt + ink)
  }
  for n in (nA, nB, nC, nD, nE, nF, nG, nH, nI, nJ, nK, nL, nM, nN, nO, nP, nQ) {
    node(n.at(0), n.at(1))
  }

  // ===== 主要方法框 =====
  boxl(110, 190, 130, 70, text(size: 9pt)[1 动机、数据、\
模型、结构])
  boxl(390, 190, 80, 55, text(size: 9pt)[3 方法])
  boxl(250, 90, 80, 55, text(size: 9pt)[2 分类])

  // 倾斜/分块的方法领域标签
  draw.content(P(615, 245), text(size: 7.5pt)[4.3 模型不确定性], anchor: "center")
  draw.content(P(785, 215), text(size: 7.5pt)[4.2 数据导致的冲突], anchor: "center")
  draw.content(P(548, 298), text(size: 7.5pt)[4.1 识别], anchor: "center")
  draw.content(P(835, 340), text(size: 7.5pt)[4.4 可视化], anchor: "center")

  draw.content(P(660, 425), text(size: 7.5pt)[5.2 设计方法], anchor: "center")
  draw.content(P(825, 405), text(size: 7.5pt)[5.1 安全性], anchor: "center")
  draw.content(P(885, 485), text(size: 7.5pt, rotate(-90deg, reflow: true)[5.2 灵活性]), anchor: "center")
  draw.content(P(760, 500), text(size: 7.5pt)[5.1 稳健性], anchor: "center")
  draw.content(P(895, 555), text(size: 7.5pt)[5.3 韧性], anchor: "center")
  draw.content(P(590, 550), text(size: 7.5pt)[5.3 过程链], anchor: "center")
  draw.content(P(730, 595), text(size: 7.5pt)[5.4 主动与半主动过程], anchor: "center")

  // ===== 虚线团块与说明 =====
  // 顶部大虚线椭圆（分析、量化与评估）
  let pts = ()
  for i in range(0, 49) {
    let t = 2 * calc.pi * i / 48
    pts.push(P(640 + 180 * calc.cos(t), 190 + 95 * calc.sin(t)))
  }
  draw.line(..pts, close: true, stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
  draw.content(P(640, 180), text(size: 11pt)[分析、量化与评估], anchor: "center")

  // 底部虚线团块
  let pts2 = ()
  for i in range(0, 49) {
    let t = 2 * calc.pi * i / 48
    pts2.push(P(700 + 160 * calc.cos(t), 590 + 90 * calc.sin(t)))
  }
  draw.line(..pts2, close: true, stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
  draw.content(P(700, 580), text(size: 11pt)[方法 & 技术], anchor: "center")

  // 底部说明
  draw.content(P(480, 670), text(size: 9pt)[概念基础、数据、模型、结构、术语], anchor: "center")
  draw.content(P(480, 692), text(size: 9pt)[与我们独特的方法], anchor: "center")
  // 左侧虚线团块
  let pts3 = ()
  for i in range(0, 49) {
    let t = 2 * calc.pi * i / 48
    pts3.push(P(130 + 110 * calc.cos(t), 420 + 100 * calc.sin(t)))
  }
  draw.line(..pts3, close: true, stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
  draw.content(P(130, 420), text(size: 10pt)[驾驭不确定性的], anchor: "center")
})
