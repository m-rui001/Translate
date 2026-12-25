// =====================================================================
// 图 3.40 —— 细胞活力/存活检测方法的分类思维导图
// 原图：pipeline_typst/radiobiology/figures/fig_3.40.png（1248×712 px）
// 五类检测（紫色标签）：膜完整性、功能、DNA 标记、形态机制、繁殖；
// 各类经橙色引线连接到目的说明框（橙色描边），再列出具体方法。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1248
#set page(width: W * 1cm, height: 712 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-purp = rgb(90, 45, 120)
#let c-orange = rgb(235, 165, 45)
#let c-txt = rgb(70, 35, 90)

// 紫色类别标签
#let catbox(x0, y0, x1, y1, txt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: c-purp, stroke: none, radius: 2pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 8.5pt, fill: white, weight: "bold")[#txt], anchor: "center")
}
// 橙色描边圆角目的框
#let purpose(x0, y0, x1, y1, lines) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.2pt + c-orange, radius: 12pt)
  let n = lines.len()
  let ystart = (y0 + y1) / 2 - (n - 1) * 11
  for (i, l) in lines.enumerate() {
    draw.content(P((x0 + x1) / 2, ystart + i * 22), text(size: 8.5pt)[#l], anchor: "center")
  }
}
// 橙色连接线
#let oline(pts) = {
  let ps = ()
  for p in pts { ps.push(P(p.at(0), p.at(1))) }
  draw.line(..ps, stroke: 1.4pt + c-orange)
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 712), fill: white, stroke: none)

  // ================= 左侧细胞团与弧线 =================
  draw.line(P(35, 260), P(80, 245), P(130, 250), P(175, 290), P(190, 350), P(185, 430),
    P(160, 500), P(110, 560), P(40, 575), stroke: 1.4pt + rgb(110, 110, 110))
  for i in range(40) {
    let a = i * 137.5deg
    let r = 4 + 3.2 * calc.sqrt(i)
    let cx = 88 + r * calc.cos(a) * 1.0
    let cy = 405 + r * calc.sin(a) * 0.9
    let col = if calc.rem(i, 3) == 0 { rgb(120, 95, 150) } else if calc.rem(i, 3) == 1 { rgb(180, 170, 195) } else { rgb(205, 200, 215) }
    draw.circle(P(cx, cy), radius: (10 * u), fill: col, stroke: none)
  }

  // ================= 1) 膜完整性检测 =================
  catbox(45, 196, 305, 230, [膜完整性检测])
  oline(((150, 195), (150, 160), (218, 120), (295, 120)))
  purpose(295, 145, 610, 205, ([通过活细胞染料排斥], [测定膜完整性]))
  // 顶部方法 + 弧形背景线
  for r in (88, 104, 120) {
    draw.line(P(650, 30), P(575, 45), P(535, 100), P(545, 155), P(590, 190), P(650, 195), stroke: 1.2pt + rgb(190, 190, 210))
  }
  draw.line(P(495, 195), P(560, 160), P(650, 140), stroke: 1.2pt + rgb(190, 190, 210))
  for (i, t) in ([排斥染料], [荧光染料], [LDH 漏出], [Annexin V 检测]).enumerate() {
    draw.content(P(650, 45 + i * 22), text(size: 8.5pt, fill: c-txt)[#t], anchor: "center")
  }

  // ================= 2) 功能检测 =================
  catbox(150, 270, 405, 306, [功能检测])
  oline(((270, 268), (270, 240), (350, 205), (420, 205)))
  purpose(420, 212, 700, 272, ([检测细胞生长必需的], [代谢组分]))
  // 右侧细胞轮廓（圆弧）
  for (r, yc) in ((95, 210), (105, 210)) {
    draw.line(P(760, yc - r * 0.8), P(770, yc - r * 0.6), P(740, yc), P(760, yc + r * 0.7), P(820, yc + r * 0.8),
      P(880, yc + r * 0.5), P(895, yc), P(880, yc - r * 0.5), stroke: 1.2pt + rgb(180, 190, 210))
  }
  for (i, t) in (
    [MTT 检测],
    [结晶紫/酸性磷酸酶（AP）检测],
    [Alamar Blue 氧化还原检测],
    [中性红检测],
  ).enumerate() {
    draw.content(P(760, 182 + i * 22), text(size: 8.5pt, fill: c-txt)[#t], anchor: "mid-west")
  }

  // ================= 3) DNA 标记检测 =================
  catbox(185, 360, 445, 396, [DNA 标记检测])
  oline(((380, 360), (425, 380), (490, 382)))
  purpose(490, 362, 735, 400, ([筛选活细胞],))
  // DNA 双螺旋示意
  for ph in (0deg, 180deg) {
    let pts = ()
    for i in range(31) {
      let t = i / 30
      pts.push(P(775 + t * 130, 352 + 12 * calc.sin(t * 5 * calc.pi * 1deg + ph)))
    }
    draw.line(..pts, stroke: 1.4pt + rgb(170, 175, 190))
  }
  for (i, t) in (
    [荧光偶联物],
    [\[³H\]-胸苷与 BrdU 掺入],
    [彗星实验],
    [TUNEL（TdT 介导 dUTP 缺口末端标记）检测],
  ).enumerate() {
    draw.content(P(775, 330 + i * 22), text(size: 8.5pt, fill: c-txt)[#t], anchor: "mid-west")
  }

  // ================= 4) 形态机制检测 =================
  catbox(165, 450, 412, 512, [形态机制], )
  // 第二行标签（同色背景叠加）
  draw.rect(P(165, 490), P(412, 512), fill: c-purp, stroke: none, radius: 2pt)
  draw.content(P(288, 498), text(size: 8.5pt, fill: white, weight: "bold")[检测], anchor: "center")
  oline(((310, 514), (360, 545), (440, 545)))
  purpose(440, 516, 650, 578, ([测定细胞的], [形态学改变]))
  // 右侧细胞碎裂示意
  for (dx, dy, ang) in ((0, 0, 30deg), (-28, -10, -20deg), (25, 12, 40deg)) {
    draw.line(P(730 + dx, 520 + dy), P(750 + dx, 560 + dy), stroke: 6pt + rgb(200, 210, 225))
  }
  draw.line(P(760, 560), P(820, 590), stroke: 1pt + rgb(190, 190, 200))
  for (i, t) in (
    [染色法（显微镜观察）],
    [PARP 剪切检测（Western Blot 与流式细胞术）],
    [内切酶检测：Caspase-3 检测（荧光法）],
  ).enumerate() {
    draw.content(P(760, 512 + i * 22), text(size: 8.5pt, fill: c-txt)[#t], anchor: "mid-west")
  }

  // ================= 5) 繁殖检测 =================
  catbox(50, 550, 280, 586, [繁殖检测])
  oline(((135, 588), (145, 610), (235, 610)))
  purpose(235, 590, 470, 628, ([测定生长速率],))
  // 底部培养皿与细胞集落
  for r in (75, 88) {
    draw.line(P(520, 690), P(500, 660), P(500, 640), P(540, 625), P(575, 620), P(615, 625), P(650, 640),
      P(650, 660), P(635, 690), stroke: 1.2pt + rgb(190, 200, 215))
  }
  for i in range(12) {
    draw.circle(P(545 + calc.rem(i * 31, 80), 645 + calc.rem(i * 17, 30)), radius: (9 * u), fill: rgb(180, 190, 210), stroke: none)
  }
  draw.content(P(540, 695), text(size: 8.5pt, fill: c-txt)[集落形成实验], anchor: "center")
})
