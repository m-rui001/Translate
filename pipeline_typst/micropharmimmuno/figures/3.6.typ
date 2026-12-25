// =====================================================================
// 图 3.6 —— 眼球解剖结构（矢状切面）：角膜、瞳孔、晶状体、玻璃体、
//             视网膜、黄斑、视神经等
// 原图：3.6.png（720×532）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 720
#let H = 532
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let sclera = rgb("#d8e8f0")
#let sclera-d = rgb("#7a9ab0")
#let choroid = rgb("#e8a0b8")
#let retina = rgb("#f4c0a0")
#let retina-d = rgb("#c88060")
#let vitreous = rgb("#f2c878")
#let vitreous-d = rgb("#c89a48")
#let lens = rgb("#8ec8c0")
#let lens-d = rgb("#4a8a82")
#let cornea = rgb("#c8e0ec")
#let skin = rgb("#f8d4c4")
#let skin-d = rgb("#d0a090")
#let iris = rgb("#3a5a8a")
#let iris-l = rgb("#6a8ab8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 眼睑皮肤与睫毛（左上、左下）----
  curve(((96, 140), (140, 60), (220, 28), (300, 26), (330, 44), (250, 42), (176, 70), (140, 142)),
        fill: skin, stroke: st(skin-d, 1.6pt), close: true)
  curve(((96, 420), (150, 470), (230, 500), (320, 502), (330, 480), (250, 476), (176, 450), (140, 400)),
        fill: skin, stroke: st(skin-d, 1.6pt), close: true)
  // 睫毛
  for i in range(10) {
    let t = i / 9
    let x = 122 + t * 74
    let y = 52 + t * 38
    draw.line(P(x, y), P(x - 16, y - 16 + t * 6), stroke: st(rgb("#3a2a1e"), 2.2pt))
  }
  for i in range(10) {
    let t = i / 9
    let x = 122 + t * 74
    let y = 478 - t * 46
    draw.line(P(x, y), P(x - 16, y + 14 - t * 6), stroke: st(rgb("#3a2a1e"), 2.2pt))
  }

  // ---- 眼球各层同心圆（中心 330,270，半径 226/218/210/202）----
  // 巩膜外层（淡蓝白）
  circle(330, 270, 228, fill: sclera, stroke: st(sclera-d, 2.4pt))
  // 脉络膜（粉色环）
  circle(330, 270, 218, fill: choroid, stroke: st(rgb("#c87890"), 1.2pt))
  // 视网膜（橙粉环）
  circle(330, 270, 208, fill: retina, stroke: st(retina-d, 1.4pt))
  // 玻璃体（黄色大腔）
  circle(330, 270, 198, fill: vitreous, stroke: st(vitreous-d, 1.2pt))

  // ---- 眼前段（左侧）：角膜、前房、虹膜、晶状体 ----
  // 角膜（前凸弧，淡蓝半透明）
  let corn = ((132, 150), (114, 200), (108, 270), (114, 340), (132, 390), (160, 384),
              (140, 336), (134, 270), (140, 204), (160, 156))
  curve(corn, fill: rgb("#d4e8f2"), stroke: st(rgb("#6a9ab8"), 2pt), close: true)
  // 角膜后前房（浅色）
  curve(((160, 160), (142, 206), (136, 270), (142, 334), (160, 380), (172, 356), (160, 270), (172, 184)),
        fill: rgb("#eef4f6"), stroke: st(rgb("#a8c0cc"), 1.2pt), close: true)
  // 虹膜（上下两片蓝灰色）
  let ir1 = ((150, 188), (164, 190), (176, 232), (168, 244), (152, 238), (148, 212))
  curve(ir1, fill: iris, stroke: st(rgb("#243e62"), 1.4pt), close: true)
  let ir2 = ((150, 292), (166, 298), (176, 308), (170, 344), (154, 352), (148, 328))
  curve(ir2, fill: iris, stroke: st(rgb("#243e62"), 1.4pt), close: true)
  // 睫状体（虹膜根部三角）
  pl(((164, 236), (182, 226), (180, 246)), fill: retina, stroke: st(retina-d, 1.4pt), close: true)
  pl(((166, 302), (184, 312), (180, 292)), fill: retina, stroke: st(retina-d, 1.4pt), close: true)
  // 晶状体（青绿色双凸椭圆）
  let ln = range(30).map(i => {
    let t = i / 30 * 2 * calc.pi
    (194 + 36 * calc.cos(t), 270 + 64 * calc.sin(t))
  })
  curve(ln, fill: lens, stroke: st(lens-d, 2.2pt), close: true)
  // 晶状体高光
  curve(((176, 228), (170, 258), (170, 290)), stroke: st(rgb("#c8ece8"), 4pt))
  txt(194, 270, [晶状体], size: 8.4pt)
  // 玻璃体管（透明管，自晶状体后方至视盘）
  pl(((230, 270), (520, 286), (522, 300), (230, 286)), fill: rgb("#e4eef4"), stroke: st(rgb("#a8c0cc"), 1.2pt), close: true)

  // ---- 视神经（右下伸出）----
  let on = ((520, 252), (570, 240), (620, 300), (668, 356), (640, 392), (590, 344), (536, 306))
  curve(on, fill: sclera, stroke: st(sclera-d, 2.4pt), close: true)
  // 视神经中央血管（红/蓝）
  curve(((528, 274), (570, 280), (606, 320), (646, 368)), stroke: st(rgb("#d85050"), 4.4pt))
  curve(((532, 288), (566, 296), (598, 330), (636, 376)), stroke: st(rgb("#4a78c8"), 4pt))

  // ---- 视网膜血管分支（自视盘向玻璃体内延伸）----
  let vred = rgb("#d85050")
  let vblue = rgb("#4a78c8")
  for (pts, col) in (
    (((516, 260), (470, 230), (430, 200), (400, 190)), vred),
    (((470, 230), (462, 210), (450, 186)), vred),
    (((430, 200), (420, 216), (404, 226)), vred),
    (((516, 264), (468, 262), (430, 250), (400, 262)), vblue),
    (((468, 262), (456, 282), (440, 300)), vblue),
    (((430, 250), (416, 240), (398, 246)), vblue),
    (((516, 296), (470, 316), (436, 336), (410, 350)), vred),
    (((470, 316), (458, 342), (442, 360)), vred),
    (((516, 300), (476, 330), (446, 354), (420, 372)), vblue),
  ) {
    curve(pts, stroke: st(col, 2.2pt))
  }
  // 视盘点
  circle(524, 278, 9, fill: rgb("#f4d890"), stroke: st(rgb("#a88040"), 1.6pt))

  // ---- 黄斑（fovea：后极部凹陷）----
  draw.line(P(556, 268), P(566, 268), stroke: st(rgb("#b86040"), 2.6pt))
  txt(602, 244, [中央凹], size: 8.6pt)
  draw.line(P(598, 252), P(566, 270), stroke: st(ink, 1.2pt))

  // ---- 标注与引线 ----
  txt(4, 102, [角膜], size: 8.8pt)
  draw.line(P(64, 108), P(126, 246), stroke: st(ink, 1.4pt))
  txt(4, 258, [瞳孔], size: 8.8pt)
  draw.line(P(60, 264), P(152, 264), stroke: st(ink, 1.4pt))
  txt(4, 366, [虹膜], size: 8.8pt)
  draw.line(P(36, 372), P(148, 318), stroke: st(ink, 1.4pt))
  txt(4, 448, [结膜], size: 8.8pt)
  draw.line(P(86, 440), P(140, 388), stroke: st(ink, 1.4pt))
  txt(528, 52, [玻璃体], size: 8.8pt)
  draw.line(P(560, 60), P(410, 150), stroke: st(ink, 1.4pt))
  txt(604, 166, [视网膜], size: 8.8pt)
  draw.line(P(598, 174), P(518, 250), stroke: st(ink, 1.4pt))
  txt(536, 462, [视神经], size: 8.8pt)
  draw.line(P(598, 452), P(576, 374), stroke: st(ink, 1.4pt))
})
