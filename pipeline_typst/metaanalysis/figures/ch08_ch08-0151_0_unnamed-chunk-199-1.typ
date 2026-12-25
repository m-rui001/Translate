// ============================================================
// 图 8.8 R 输出图形：reputation / quality / pubyear 的相关矩阵图（pairs plot）
// 原图：ch08_ch08-0151_0_unnamed-chunk-199-1.png（960×960）
// 对角线为直方图与平滑密度，左下为散点+loess 曲线，右上为相关系数。
// 散点为确定性伪随机点集，相关系数与原图 0.30 / 0.33 / -0.16 对应。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 960
#let H = 960
#let k = kit(W, H, wcm: 10.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot
#let rect = k.rect

#set page(width: 10.5cm, height: 10.5cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let rnd(i, s) = calc.abs(calc.fract(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453))
#let gauss4(i, s) = rnd(i, s) + rnd(i + 17, s + 3) + rnd(i + 41, s + 7) + rnd(i + 73, s + 11) - 2

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 3×3 面板网格 ----
  let xs = (100, 353, 603, 860)
  let ys = (100, 352, 603, 855)
  for x in xs { ln((x, 100), (x, 855), stroke: st(ink, 1.0pt)) }
  for y in ys { ln((100, y), (860, y), stroke: st(ink, 1.0pt)) }

  // ---- 对角线：直方图 + 平滑曲线 + 变量名 ----
  // (1,1) reputation：中心处单峰
  for i in range(8) {
    let xa = 112 + i * 28
    let hh = 215 * calc.exp(-((i - 2.8) * (i - 2.8)) / 4.6) + 16
    draw.rect(P(xa, 345 - hh), P(xa + 26, 345), fill: rgb("#bcbcbc"), stroke: st(ink, 0.8pt))
  }
  let c1 = ((110, 335), (140, 320), (170, 290), (200, 250), (220, 180), (235, 150), (260, 180), (285, 220), (320, 250), (345, 300))
  draw.catmull(..c1.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#e01010"), 1.4pt))
  txt(228, 145, [reputation], size: 20pt)

  // (2,2) quality：双峰直方图
  draw.rect(P(360, 250), P(478, 592), fill: rgb("#bcbcbc"), stroke: st(ink, 0.8pt))
  draw.rect(P(478, 152), P(595, 592), fill: rgb("#bcbcbc"), stroke: st(ink, 0.8pt))
  for x in (360, 478, 595) { ln((x, 592), (x, 600), stroke: st(ink, 0.8pt)) }
  let c2 = ((360, 515), (395, 470), (430, 430), (455, 440), (478, 455), (520, 455), (550, 430), (575, 390), (592, 355))
  draw.catmull(..c2.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#e01010"), 1.4pt))
  txt(465, 405, [quality], size: 20pt)

  // (3,3) pubyear：宽峰直方图
  draw.rect(P(612, 605), P(850, 845), fill: rgb("#bcbcbc"), stroke: st(ink, 0.8pt))
  for x in (630, 690, 750, 810) { ln((x, 605), (x, 613), stroke: st(ink, 0.8pt)) }
  let c3 = ((612, 760), (630, 640), (660, 610), (700, 602), (750, 600), (790, 608), (820, 640), (848, 740))
  draw.catmull(..c3.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#e01010"), 1.4pt))
  txt(730, 650, [pubyear], size: 20pt)

  // ---- 左下：散点图 + loess 曲线 ----
  // (2,1) reputation vs quality
  for i in range(95) {
    let x = 112 + 235 * rnd(i + 1, 1)
    let y = 365 + 230 * (0.5 + 0.35 * gauss4(i + 1, 2))
    if y > 360 and y < 596 { dot(x, y, 4.0, fill: white, stroke: st(ink, 0.8pt)) }
  }
  let l21 = ((108, 430), (140, 445), (180, 465), (210, 480), (245, 470), (275, 420), (300, 390), (345, 365))
  draw.catmull(..l21.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#e01010"), 1.4pt))
  // (3,1) reputation vs pubyear：U 形
  for i in range(95) {
    let x = 112 + 238 * rnd(i + 21, 3)
    let u = calc.abs(x - 235) / 120
    let y = 615 + 225 * (0.15 + 0.7 * u * u + 0.15 * gauss4(i + 21, 4))
    if y > 610 and y < 850 { dot(x, y, 4.0, fill: white, stroke: st(ink, 0.8pt)) }
  }
  let l31 = ((110, 690), (135, 790), (165, 720), (200, 685), (240, 705), (275, 730), (305, 675), (345, 612))
  draw.catmull(..l31.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#e01010"), 1.4pt))
  // (3,2) quality vs pubyear：负相关
  for i in range(95) {
    let x = 368 + 245 * rnd(i + 41, 5)
    let y = 615 + 225 * (0.85 - 0.65 * rnd(i + 41, 6) + 0.2 * gauss4(i + 41, 7))
    if y > 610 and y < 850 { dot(x, y, 4.0, fill: white, stroke: st(ink, 0.8pt)) }
  }
  let l32 = ((365, 680), (400, 720), (440, 755), (480, 790), (515, 780), (545, 755), (575, 700), (605, 670))
  draw.catmull(..l32.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#e01010"), 1.4pt))

  // ---- 右上：相关系数 ----
  txt(465, 230, [0.30], size: 25pt)
  draw.rect(P(546, 144), P(560, 158), fill: rgb("#e03030"), stroke: none)
  txt(725, 230, [0.33], size: 25pt)
  // 星号（八辐）
  for a in range(4) {
    let ang = a * 45deg
    let dx = 18 * calc.cos(ang)
    let dy = 18 * calc.sin(ang)
    ln((810 - dx, 155 - dy), (810 + dx, 155 + dy), stroke: st(rgb("#e03030"), 3.0pt))
  }
  txt(728, 480, [-0.16], size: 20pt)

  // ---- 外围刻度 ----
  // 顶轴（pubyear 列）：2 4 6 8 10
  for (x, lab) in ((378, "2"), (440, "4"), (500, "6"), (560, "8"), (620, "10")) {
    ln((x, 90), (x, 100), stroke: st(ink, 0.8pt))
    txt(x, 68, lab, size: 11pt)
  }
  // 右轴（reputation 行）
  for (y, lab) in ((150, "10"), (200, "5"), (250, "0"), (300, "-5"), (350, "-10")) {
    ln((860, y), (870, y), stroke: st(ink, 0.8pt))
    txt(890, y, lab, size: 9pt, angle: 90deg)
  }
  // 左轴（quality 行）
  for (y, lab) in ((375, "10"), (425, "8"), (475, "6"), (525, "4"), (575, "2")) {
    ln((92, y), (100, y), stroke: st(ink, 0.8pt))
    txt(78, y, lab, size: 10pt, angle: -90deg)
  }
  // 底轴（pubyear 列）
  for (x, lab) in ((655, "-0.5"), (708, "0.0"), (760, "0.5")) {
    ln((x, 855), (x, 863), stroke: st(ink, 0.8pt))
    txt(x, 890, lab, size: 10pt)
  }
  // 底轴（reputation 列）
  for (x, lab) in ((114, "-10"), (168, "-5"), (222, "0"), (276, "5"), (330, "10")) {
    ln((x, 855), (x, 863), stroke: st(ink, 0.8pt))
    txt(x, 895, lab, size: 10pt)
  }
})
