// 图 1.4 蝗虫外部形态与体区划分（线描示意 + 中文标注）
// 原图 1198×803 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1198
#let PH = 803
#let W = 13.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

// 虚线
#let dash = (paint: rgb("#333333"), thickness: 0.8pt, dash: "dashed")
// 细实线
#let thin = 0.9pt + rgb("#222222")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 顶部体区标注（灰底标签 + 括号 + 竖虚线） ----------
  // 灰底：头、腹部（胸部无底色）
  draw.rect(P(255, 8), P(345, 42), fill: rgb("#D9D9D9"), stroke: none)
  draw.content(P(300, 25), anchor: "center", text(size: 12pt)[头])
  draw.content(P(455, 25), anchor: "center", text(size: 12pt)[胸部])
  draw.rect(P(800, 8), P(890, 42), fill: rgb("#D9D9D9"), stroke: none)
  draw.content(P(845, 25), anchor: "center", text(size: 12pt)[腹部])
  // 顶部括号线
  draw.line(P(250, 54), P(1118, 54), stroke: 1.4pt + rgb("#222222"))
  // 竖向虚线：头/胸分界、胸/腹分界、腹末端
  for x in (255, 355, 558, 1118) {
    draw.line(P(x, 22), P(x, 470), stroke: dash)
  }

  // ---------- 蝗虫虫体（线条矢量示意） ----------
  // 腹部（长圆柱体，分节）
  draw.line(P(640, 392), P(1060, 388), P(1110, 440), P(1085, 512), P(700, 512), P(650, 470), close: true,
    fill: rgb("#EDEDED"), stroke: thin)
  for i in range(7) {
    let x = 690 + i * 54
    draw.line(P(x, 400), P(x - 4, 500), stroke: 0.7pt + rgb("#555555"))
  }
  // 腹部末端（尾须）
  draw.line(P(1090, 455), P(1150, 465), stroke: thin)
  draw.line(P(1090, 480), P(1140, 495), stroke: thin)

  // 胸部背板（前胸、中胸、后胸）
  draw.line(P(355, 350), P(410, 292), P(500, 285), P(620, 330), P(660, 400), P(560, 430), P(380, 420), close: true,
    fill: rgb("#E2E2E2"), stroke: thin)
  // 前胸背板分界
  draw.line(P(430, 300), P(440, 420), stroke: 0.8pt + rgb("#444444"))
  draw.line(P(510, 290), P(525, 400), stroke: 0.8pt + rgb("#444444"))

  // 头部（卵圆形）
  draw.line(P(280, 330), P(265, 360), P(275, 420), P(330, 455), P(390, 440), P(405, 390), P(390, 330), P(330, 310), close: true,
    fill: rgb("#E8E8E8"), stroke: thin)
  // 复眼
  draw.circle(P(345, 360), radius: 30 * u, fill: rgb("#333333"), stroke: thin)
  // 口器
  draw.line(P(300, 440), P(320, 480), P(350, 470), P(345, 445), stroke: thin)
  // 触角（两根分节长丝）
  for (dx, dy) in ((0, 0), (38, 8)) {
    let pts = ()
    for k in range(10) {
      pts.push(P(310 + dx + k * (18 - k * 0.4), 325 + dy - k * 27))
    }
    draw.line(..pts, stroke: 1.1pt + rgb("#111111"))
    for k in range(1, 10) {
      draw.line(P(310 + dx + k * (18 - k * 0.4) - 5, 325 + dy - k * 27 - 8),
        P(310 + dx + k * (18 - k * 0.4) + 5, 325 + dy - k * 27 - 3), stroke: 0.8pt + rgb("#111111"))
    }
  }

  // 前翅（覆翅）
  draw.line(P(520, 380), P(700, 330), P(900, 340), P(1080, 420), P(1060, 452), P(820, 400), P(560, 415), close: true,
    fill: rgb("#D4D4D4"), stroke: thin)
  // 翅脉与斑纹
  for i in range(6) {
    draw.line(P(600 + i * 45, 372), P(680 + i * 48, 425), stroke: 0.8pt + rgb("#444444"))
  }
  // 后翅（膜质，后伸）
  draw.line(P(640, 420), P(1070, 470), P(1130, 520), P(700, 500), close: true,
    fill: rgb("#F5F5F5"), stroke: thin)
  for i in range(4) {
    draw.line(P(700 + i * 70, 435), P(740 + i * 70, 505), stroke: 0.7pt + rgb("#666666"))
  }

  // 足（前足、中足、后足；后足跳跃足粗大）
  // 前足（左前）
  draw.line(P(360, 440), P(300, 510), P(250, 600), P(200, 580), P(160, 590), stroke: 2pt + rgb("#222222"))
  // 中足（左中）
  draw.line(P(470, 450), P(430, 540), P(380, 640), P(330, 625), P(290, 640), stroke: 2pt + rgb("#222222"))
  // 后足（左侧跳跃足，粗大股节 + 细长胫节）
  draw.line(P(540, 450), P(680, 500), P(880, 320), P(910, 290), stroke: 5pt + rgb("#222222"))
  draw.line(P(900, 300), P(1020, 360), P(1070, 520), P(1040, 590), stroke: 2.4pt + rgb("#222222"))
  // 后足胫节小刺
  for k in range(6) {
    draw.line(P(940 + k * 22, 380 + k * 32), P(952 + k * 22, 372 + k * 32), stroke: 0.9pt + rgb("#222222"))
  }
  // 右侧对称足（后足）
  draw.line(P(760, 470), P(840, 360), P(880, 330), stroke: 4pt + rgb("#222222"))
  draw.line(P(870, 340), P(960, 420), P(1000, 560), P(970, 620), stroke: 2.2pt + rgb("#222222"))

  // ---------- 引线与中文标签 ----------
  // 触角
  draw.line(P(140, 160), P(210, 195), P(300, 330), stroke: thin)
  draw.line(P(185, 160), P(235, 175), stroke: thin)
  draw.content(P(115, 150), anchor: "east", text(size: 12pt)[触角])
  // 复眼
  draw.line(P(160, 455), P(340, 430), stroke: thin)
  draw.content(P(72, 455), anchor: "east", text(size: 12pt)[复眼])
  // 口器
  draw.line(P(140, 600), P(270, 545), P(325, 470), stroke: thin)
  draw.content(P(95, 625), anchor: "east", text(size: 12pt)[口器])
  // 前翅（覆翅）
  draw.content(P(660, 270), anchor: "center", text(size: 12pt)[前翅])
  draw.content(P(660, 305), anchor: "center", text(size: 9pt)[（覆翅）])
  draw.line(P(660, 325), P(675, 380), stroke: 1pt + rgb("#555555"),
    mark: (end: "stealth", fill: rgb("#555555"), scale: 0.7))

  // 底部三对足的花括号 + 标签
  // 简化花括号：细折线
  let brace(x0, x1, y, label1, label2) = {
    let mx = (x0 + x1) / 2
    draw.line(P(x0, y), P(x0 + 12, y + 18), P(mx - 14, y + 18), P(mx, y + 32),
      P(mx + 14, y + 18), P(x1 - 12, y + 18), P(x1, y), stroke: 1pt + rgb("#444444"))
    draw.content(P(mx, y + 50), anchor: "north", text(size: 12pt)[#label1])
    draw.content(P(mx, y + 88), anchor: "north", text(size: 12pt)[#label2])
  }
  brace(205, 370, 690, "前胸", "足")
  brace(420, 590, 690, "中胸", "足")
  brace(710, 1010, 675, "后胸", "足")
})
