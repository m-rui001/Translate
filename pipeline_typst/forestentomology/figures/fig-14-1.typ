// 图 14.1 造瘿昆虫及相关类群的系统发育树（径向树，三色分支 + 物种标签）
// 原图 1376×1409 px；分支拓扑与几何按原图示意重绘
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1376
#let PH = 1409
#let W = 14cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

#let blue = rgb("#263FA8")
#let green = rgb("#3E9E4A")
#let red = rgb("#D62E1E")
#let black = rgb("#111111")

// 折线分支
#let branch(pts, col, th: 4pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: th + col)
}

// 物种标签（带旋转）
#let label(x, y, txt1, txt2, rot: 0deg, col: black, size: 11pt) = {
  let body = if txt2 == none { txt1 } else { txt1 + " " + txt2 }
  draw.content(P(x, y), anchor: "center",
    text(size: size, fill: col)[#rotate(rot, reflow: true)[#body]])
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ============ 中心黑色主干（C 形弧 + 分叉） ============
  // 主弧：左侧近竖直向下，底部向右弯
  branch(((520, 640), (505, 720), (510, 790), (560, 850), (640, 880), (720, 860), (780, 810)),
    black, th: 7pt)
  // 主弧右端分叉点 (760, 825) → 向上分到绿支，向下分到红支？按照原图：
  // 黑干左上一支到蓝支；左下分支到红支；右下分支到绿支
  // 蓝支起点
  branch(((515, 690), (450, 660), (410, 640)), black, th: 5pt)
  // 绿支起点（右）
  branch(((660, 880), (700, 880), (720, 860), (800, 800), (840, 720)), black, th: 6pt)
  // 红支起点（左下）
  branch(((520, 830), (500, 860), (470, 900), (430, 940)), black, th: 6pt)

  // ============ 蓝色分支 ============
  // 主蓝干
  branch(((450, 660), (410, 640), (395, 560), (390, 500), (400, 450)), blue, th: 4pt)
  // 到 Eriosoma
  branch(((400, 450), (450, 420), (480, 400), (495, 390)), blue, th: 4pt)
  // 到 Mordwilkoja
  branch(((395, 520), (350, 470), (330, 450)), blue, th: 4pt)
  // 到 Adelges
  branch(((390, 560), (330, 560), (250, 570)), blue, th: 4pt)
  // 到 Pachpsylla
  branch(((390, 600), (330, 640), (210, 730)), blue, th: 4pt)

  // ============ 绿色分支 ============
  // 主绿弧：自上而下绕右侧
  branch(((650, 275), (660, 330), (720, 355), (800, 390), (870, 450),
    (920, 540), (930, 630), (900, 700), (860, 760)), green, th: 4pt)
  // 到 Neuroterus albipes（顶部竖直）
  branch(((650, 275), (650, 230), (650, 190)), green, th: 4pt)
  // 到 Andricus kollari
  branch(((720, 355), (800, 320), (865, 270)), green, th: 4pt)
  // 到 Andricus fecundator
  branch(((880, 460), (950, 420), (1015, 380)), green, th: 4pt)
  // 到 Cynips quercusfolii
  branch(((920, 540), (1020, 520), (1120, 545)), green, th: 4pt)
  // 到 Dryocosmus kuriphilus
  branch(((905, 660), (1010, 710), (1120, 755)), green, th: 4pt)
  // 到 Disholcaspis cinerosa
  branch(((880, 730), (940, 820), (990, 930)), green, th: 4pt)
  // 到 Plagiotrochus masudai（向下延伸长枝）
  branch(((870, 760), (850, 840), (840, 950), (835, 1080)), green, th: 4pt)

  // ============ 红色分支 ============
  branch(((430, 940), (390, 960), (350, 1000)), red, th: 4pt)
  branch(((440, 930), (455, 990), (450, 1060)), red, th: 4pt)
  branch(((460, 900), (520, 900), (520, 1000), (520, 1080)), red, th: 4pt)

  // ============ 物种标签 ============
  // 绿色类群
  label(645, 185, "Neuroterus", "albipes", rot: -90deg, col: green)
  label(790, 250, "Andricus", "kollari", rot: -65deg, col: green)
  label(1005, 345, "Andricus", "fecundator", rot: -35deg, col: green)
  label(1135, 510, "Cynips", "quercusfolii", rot: 12deg, col: green)
  label(1125, 760, "Dryocosmus", "kuriphilus", rot: 16deg, col: green)
  label(1030, 960, "Disholcaspis", "cinerosa", rot: 38deg, col: green)
  label(900, 1150, "Plagiotrochus", "masudai", rot: 62deg, col: green)

  // 蓝色类群
  label(420, 290, "Eriosoma", "lanigerum", rot: 32deg, col: blue)
  label(280, 390, "Mordwilkoja", "vagabunda", rot: 32deg, col: blue)
  label(185, 560, "Adelges", "piceae", rot: 14deg, col: blue)
  label(155, 780, "Pachpsylla", "venusta", rot: 8deg, col: blue)

  // 红色类群
  label(280, 1040, "Quadrastichodella", "nova", rot: -38deg, col: red, size: 10pt)
  label(440, 1160, "Leptocybe", "invasa", rot: -68deg, col: red)
  label(585, 1180, "Ophelimus", "maskelii", rot: -86deg, col: red)

  // 比例尺 0.02
  draw.line(P(470, 160), P(470, 215), stroke: 3.4pt + rgb("#111111"))
  draw.line(P(500, 160), P(500, 215), stroke: 0.8pt + rgb("#111111"))
  draw.line(P(470, 160), P(500, 160), stroke: 0.8pt + rgb("#111111"))
  draw.line(P(470, 215), P(500, 215), stroke: 0.8pt + rgb("#111111"))
  draw.content(P(510, 188), anchor: "west", text(size: 11pt)[0.02])
})
