// =====================================================================
// 图 21.2 —— 老水利枢纽改建工程图：平面（Grundriss M 1:200）与剖面
// 原图：figures/fig21.2.png（1254×921）为德文工程图纸（较模糊）。
// 本图以矢量线条重绘主要结构：平面轮廓、E-F / C-D / A-B 三个剖面、
// 尺寸 19,0m、高程 x410,67m.a.s.l.、比例与图签文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1254
#let H = 921
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let thin = st(ink, 0.8pt)
#let mid = st(ink, 1.4pt)
#let bold = st(ink, 2.4pt)
#let red = rgb("#d02020")
#let blue = rgb("#2a5ea8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外图框
  draw.rect(P(8, 8), P(1246, 912), stroke: st(ink, 1.2pt))

  // ============ 平面图（上部） ============
  txt(495, 94, [平面图 比例 1:200], size: 9pt)
  draw.line(P(390, 112), P(600, 112), stroke: thin)
  draw.line(P(460, 112), P(468, 98), stroke: thin)
  draw.line(P(455, 140), P(470, 125), stroke: thin)
  // 平面轮廓
  draw.line(P(75, 195), P(240, 175), P(430, 160), P(600, 175), P(760, 200),
    P(950, 225), P(1200, 190), stroke: mid)
  draw.line(P(240, 175), P(265, 210), P(420, 215), P(430, 160), stroke: mid)
  draw.line(P(265, 210), P(280, 390), P(340, 440), P(420, 420), P(430, 215), stroke: thin)
  draw.line(P(280, 390), P(170, 460), P(120, 480), stroke: thin)
  draw.line(P(340, 440), P(420, 490), P(520, 440), P(600, 420), stroke: thin)
  // 渠道/厂房块
  draw.rect(P(420, 215), P(760, 300), stroke: mid)
  draw.rect(P(430, 220), P(745, 295), stroke: thin)
  draw.line(P(600, 200), P(600, 420), stroke: thin)
  draw.rect(P(870, 250), P(1030, 360), stroke: mid)
  draw.line(P(870, 285), P(1030, 285), stroke: thin)
  draw.line(P(870, 325), P(1030, 325), stroke: thin)
  for i in range(6) {
    draw.rect(P(880 + i * 22, 300), P(895 + i * 22, 320), stroke: thin)
  }
  // Isar-Wehr（右上方）
  draw.rect(P(1010, 30), P(1065, 175), stroke: mid)
  draw.line(P(1020, 35), P(1020, 170), stroke: thin)
  draw.line(P(1055, 35), P(1055, 170), stroke: thin)
  for i in range(8) {
    draw.line(P(1022, 50 + i * 15), P(1053, 50 + i * 16), stroke: thin)
  }
  // 剖切符号 E-F、C-D、A-B
  draw.line(P(160, 195), P(440, 490), stroke: st(ink, 1.2pt, dash: (6pt, 4pt)))
  draw.line(P(160, 195), P(185, 195), stroke: mid)
  draw.line(P(440, 490), P(455, 470), stroke: mid)
  // 红色叉号（原图批注）
  draw.line(P(285, 285), P(320, 320), stroke: st(red, 3.0pt))
  draw.line(P(320, 285), P(285, 320), stroke: st(red, 3.0pt))
  // 高程与尺寸标注
  txt(450, 158, [19,0m], size: 8pt)
  draw.line(P(490, 160), P(505, 148), stroke: thin)
  txt(570, 158, [19,0m], size: 8pt)
  draw.line(P(530, 160), P(545, 148), stroke: thin)
  txt(495, 196, [×410,67m.a.s.l.], size: 8pt)
  txt(505, 278, [×410,67 m.a.s.l.], size: 8pt)
  txt(297, 305, [F], size: 9pt)
  txt(400, 380, [E], size: 9pt)
  txt(607, 458, [O], size: 9pt)

  // ============ 剖面 E-F ============
  txt(140, 408, [剖面 E-F], size: 10pt)
  draw.line(P(125, 415), P(250, 415), stroke: thin)
  draw.line(P(25, 468), P(80, 485), P(140, 512), P(200, 528), P(245, 520), P(280, 528),
    P(340, 520), P(390, 480), P(450, 480), P(520, 455), P(600, 455), P(620, 480),
    P(760, 505), stroke: mid)
  draw.line(P(80, 485), P(140, 512), P(200, 528), P(245, 520), stroke: st(ink, 1.0pt, dash: (3pt, 2pt)))
  for i in range(14) {
    draw.line(P(140 + i * 10, 518 + i * 0.8), P(150 + i * 10, 508 + i * 0.8), stroke: thin)
  }
  txt(485, 525, [E], size: 9pt)
  txt(330, 498, [E], size: 9pt)
  txt(610, 460, [818], size: 9pt)

  // ============ 剖面 C-D ============
  txt(300, 540, [剖面 C-D], size: 10pt)
  draw.line(P(285, 548), P(410, 548), stroke: thin)
  txt(490, 535, [1:200], size: 10pt)
  draw.line(P(120, 580), P(770, 610), stroke: mid)
  draw.line(P(140, 570), P(140, 605), stroke: mid)
  draw.line(P(210, 578), P(210, 630), stroke: mid)
  draw.line(P(490, 590), P(490, 635), stroke: mid)
  draw.line(P(530, 592), P(530, 630), stroke: mid)
  draw.line(P(770, 610), P(770, 630), stroke: mid)
  for i in range(20) {
    draw.line(P(150 + i * 30, 582 + i * 1.5), P(158 + i * 30, 592 + i * 1.5), stroke: thin)
  }

  // ============ 剖面 A-B ============
  txt(390, 672, [剖面 A-B], size: 10pt)
  draw.line(P(370, 680), P(500, 680), stroke: thin)
  txt(620, 670, [1:100], size: 10pt)
  draw.line(P(130, 765), P(770, 790), stroke: mid)
  draw.line(P(130, 760), P(130, 790), stroke: mid)
  draw.line(P(245, 760), P(245, 840), stroke: mid)
  draw.line(P(270, 762), P(270, 800), stroke: thin)
  draw.line(P(480, 775), P(480, 825), stroke: mid)
  draw.line(P(540, 778), P(540, 810), stroke: mid)
  draw.line(P(540, 800), P(770, 800), stroke: mid)
  draw.line(P(770, 790), P(770, 810), stroke: mid)
  for i in range(26) {
    draw.line(P(140 + i * 24, 768 + i * 0.9), P(148 + i * 24, 778 + i * 0.9), stroke: thin)
  }
  for i in range(5) {
    draw.line(P(150, 750 + i * 8), P(200, 752 + i * 8), stroke: thin)
  }

  // ============ 图签与说明 ============
  txt(640, 610, [老厂渠（AWK）], size: 10pt, angle: 55deg)
  txt(1160, 100, [伊萨尔堰], size: 9pt, angle: 90deg)
  txt(1000, 560, [O.W. 渠道改建], size: 10pt)
  txt(1000, 595, [旧乌彭博恩电站], size: 10pt)
  txt(1000, 625, [渠道入口加固工程], size: 7pt)
  txt(900, 430, [变电站迁建……], size: 7pt)
  txt(920, 465, [变更图 / 10/1], size: 8pt)
  txt(790, 695, [土地所有者：], size: 8pt)
  txt(950, 692, [制图者：], size: 8pt)
  txt(965, 778, [39], size: 20pt, weight: "bold")
  txt(790, 840, [E-94-29 786], size: 10pt, weight: "bold")
  // 较小标注
  txt(215, 372, [78], size: 8pt)
  txt(455, 640, [1:200], size: 8pt)
})
