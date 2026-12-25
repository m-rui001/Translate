// 图 1.5  沃康松自动鸭的内部构造（原图 886×812）
// 语义：铜版画风格的鸭形自动机剖面：头 H、喙 J、颈 C、舌/喉管 T、发条 A、泵 B、
//       磨谷机构 C、肠管 F、底座 D、脚 M，下方为英文图题与字母说明。
#import "_kit.typ": *

#fig(886, 812, wcm: 13.0, h => {
  let (P, rect, ellipse, circle, ln, pl, arc, txt, curve) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.arc, h.txt, h.curve)
  rect(0, 0, 886, 812, fill: white)
  let inkc = rgb("#1d1d1d")
  let fillc = rgb("#f4f4f2")
  let dark = rgb("#3a3a3a")
  let thin = st(inkc, 2.2pt)
  let hat = st(inkc, 1.4pt)

  // ---------- 鸭体大轮廓 ----------
  // 头与上颈、喙
  let head = ((160, 120), (170, 70), (214, 34), (270, 20), (330, 30), (370, 58), (384, 110),
              (376, 176), (356, 222), (320, 250), (280, 254), (252, 234), (244, 196), (210, 178), (160, 170))
  curve(head, fill: fillc, stroke: thin, close: true)
  // 喙（向左）
  pl(((160, 100), (84, 124), (82, 140), (120, 142), (84, 168), (90, 180), (166, 154), (168, 116)),
     fill: rgb("#e9e9e6"), stroke: thin, close: true)
  ln((112, 132), (158, 132), stroke: thin)
  // 头部阴影/排线
  for i in range(0, 6) {
    curve(((220 + i * 14, 40 + i * 3), (250 + i * 14, 34 + i * 3), (274 + i * 14, 46 + i * 3)), stroke: st(rgb("#777777"), 0.6pt))
  }
  // 下颈与躯干（S 形）
  let body = (
    (244, 196), (280, 254), (272, 360), (260, 470), (258, 560), (286, 640), (340, 690),
    (420, 720), (520, 726), (620, 716), (700, 690), (764, 640), (800, 570), (818, 490),
    (806, 424), (760, 376), (692, 360), (618, 362), (540, 380), (470, 380),
    (420, 360), (392, 320), (384, 250), (372, 176), (384, 110),
  )
  curve(body, fill: rgb("#ededeb"), stroke: thin, close: true)
  // 胸腹底缘
  curve(((170, 470), (180, 560), (220, 640), (290, 700), (380, 736), (480, 744), (580, 738), (660, 720)),
        stroke: thin)
  // 颈部机械管道（粗弯管 C）
  let tube = ((248, 230), (272, 300), (292, 380), (316, 440), (352, 474), (392, 470), (410, 430),
              (412, 360), (404, 280), (382, 226))
  curve(tube, fill: rgb("#d9d9d6"), stroke: thin, close: true)
  // 管内活塞杆
  ln((300, 280), (352, 456), stroke: st(dark, 3pt))
  for i in range(0, 6) {
    let y = 280 + i * 30
    ln((250, y), (392, y - 40), stroke: st(rgb("#888888"), 0.6pt))
  }

  // ---------- 躯干内腔 ----------
  // 发条机构（A）：上部半圆机壳
  let case = ((410, 356), (452, 318), (540, 302), (630, 308), (720, 336), (774, 372), (756, 392), (690, 372),
              (600, 358), (500, 364), (444, 384), (418, 374))
  curve(case, fill: rgb("#e2e2df"), stroke: thin, close: true)
  // 机壳内齿轮与轴
  for (x, y, r) in ((500, 344, 15), (548, 336, 11), (612, 342, 17), (668, 356, 11)) {
    circle(x, y, r, fill: rgb("#efefec"), stroke: st(dark, 1.6pt))
    circle(x, y, r * 0.4, fill: dark, stroke: none)
  }
  for i in range(0, 9) {
    ln((494 + i * 5, 340), (494 + i * 5, 350), stroke: st(dark, 1.2pt))
  }
  // 顶部胶囊与柱子
  for (x, y, w) in ((500, 300, 40), (562, 296, 36), (630, 300, 40)) {
    rect(x, y, x + w, y + 12, fill: rgb("#d0d0cc"), stroke: st(dark, 1pt), radius: 3pt)
  }

  // 泵 B（两个竖直圆筒）
  rect(430, 400, 466, 486, fill: rgb("#e6e6e3"), stroke: thin, radius: 4pt)
  rect(486, 394, 520, 482, fill: rgb("#e6e6e3"), stroke: thin, radius: 4pt)
  ln((448, 404), (448, 480), stroke: st(dark, 2pt))
  ln((502, 398), (502, 478), stroke: st(dark, 2pt))
  // 连杆
  ln((392, 470), (480, 410), stroke: st(dark, 2.4pt))
  ln((392, 470), (536, 420), stroke: st(dark, 2.4pt))

  // 磨谷机构（C 位置，两个大圆盘）
  circle(322, 512, 46, fill: rgb("#e2e2df"), stroke: thin)
  circle(322, 512, 12, fill: dark, stroke: none)
  circle(404, 530, 36, fill: rgb("#e2e2df"), stroke: thin)
  circle(404, 530, 10, fill: dark, stroke: none)
  circle(238, 520, 26, fill: rgb("#e2e2df"), stroke: thin)
  circle(238, 520, 8, fill: dark, stroke: none)
  for i in range(0, 12) {
    let a = (i * 30) * 1deg
    ln((322 + 38 * calc.cos(a), 512 + 38 * calc.sin(a)), (322 + 46 * calc.cos(a), 512 + 46 * calc.sin(a)), stroke: st(dark, 1.4pt))
  }

  // 底座机构 D、齿条
  pl(((244, 556), (330, 590), (460, 604), (520, 600), (520, 676), (452, 676), (330, 650), (250, 620)),
     fill: rgb("#e4e4e0"), stroke: thin, close: true)
  for i in range(0, 10) {
    ln((262 + i * 26, 578 + i * 3), (262 + i * 26, 630 + i * 4), stroke: st(dark, 1.6pt))
  }
  rect(420, 604, 470, 690, fill: rgb("#dededb"), stroke: thin)
  rect(476, 610, 520, 668, fill: rgb("#e9e9e6"), stroke: thin)
  circle(498, 640, 14, fill: rgb("#efefec"), stroke: st(dark, 1.8pt))
  circle(498, 640, 5, fill: dark, stroke: none)

  // 肠道盘管 F（右侧大团弯管）
  let coils = (
    (520, 410), (640, 392), (742, 406), (800, 458), (812, 530), (778, 598), (704, 630),
    (646, 610), (640, 552), (694, 512), (760, 510), (760, 452), (690, 444), (620, 456),
    (566, 480), (544, 540), (560, 600), (600, 650),
  )
  curve(coils, stroke: st(inkc, 20pt), close: false)
  curve(coils, stroke: st(rgb("#ededeb"), 13pt), close: false)
  // 再叠几段内管
  curve(((600, 470), (700, 468), (790, 486), (800, 540), (740, 566), (664, 566), (612, 586)), stroke: st(inkc, 16pt))
  curve(((600, 470), (700, 468), (790, 486), (800, 540), (740, 566), (664, 566), (612, 586)), stroke: st(rgb("#ededeb"), 10pt))

  // 脚（M，蹼足）
  pl(((430, 668), (462, 690), (520, 712), (560, 724), (516, 740), (488, 730), (506, 756), (474, 752),
      (458, 736), (446, 762), (426, 744), (438, 720), (410, 700)), fill: rgb("#dededb"), stroke: thin, close: true)
  // 尾/后支架
  ln((742, 644), (760, 700), stroke: thin)
  pl(((720, 648), (784, 620), (800, 640), (760, 664)), fill: rgb("#e6e6e3"), stroke: thin, close: true)
  // 签名
  txt(720, 700, [A. Huguet], size: 8pt, fill: dark, font: "Segoe Script", angle: -16deg)

  // ---------- 部件字母标注 ----------
  let lab(x, y, s) = { txt(x, y, s, size: 12pt, fill: inkc, font: "Times New Roman", weight: "bold") }
  lab(286, 66, [H])
  lab(174, 136, [J])
  lab(262, 356, [C])
  lab(300, 388, [T])
  lab(468, 346, [A])
  lab(452, 392, [B])
  lab(232, 530, [F])
  lab(462, 652, [D])
  lab(578, 698, [M])

  // ---------- 图题与说明 ----------
  let serif = "Times New Roman"
  txt(443, 744, [沃康松自动鸭的内部结构。], size: 14.5pt, fill: inkc, anchor: "center", font: serif, weight: "bold")
  txt(443, 774, [$A$, clockwork; $B$, pump; $C$, mill for grinding grain; $F$, intestinal tube;], size: 9.5pt, fill: inkc, anchor: "center", font: serif)
  txt(443, 796, [$J$, bill; $H$, head; $M$, feet.], size: 9.5pt, fill: inkc, anchor: "center", font: serif)
})
