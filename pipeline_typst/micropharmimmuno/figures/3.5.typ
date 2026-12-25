// =====================================================================
// 图 3.5 —— 泪器（lacrimal apparatus）：泪腺、泪管、泪点、泪囊与鼻泪管
// 原图：3.5.png（720×381）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 720
#let H = 381
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

#let skin = rgb("#f8e0d2")
#let skin-d = rgb("#e8c0b0")
#let gland = rgb("#b8d890")
#let gland-d = rgb("#88a860")
#let lid = rgb("#f0c8b8")
#let lid-d = rgb("#c89080")
#let sclera = rgb("#fbf8f4")
#let iris = rgb("#5a3a24")
#let iris-l = rgb("#8a5a38")
#let pinko = rgb("#e86090")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 面部皮肤背景（粉肤色椭圆区域）----
  let face = range(40).map(i => {
    let t = i / 40 * 2 * calc.pi
    (310 + 260 * calc.cos(t), 205 + 170 * calc.sin(t))
  })
  curve(face, fill: rgb("#fbece2"), stroke: none, close: true)

  // ---- 眼睑（上下眼睑皮肤）----
  curve(((60, 236), (120, 150), (230, 122), (330, 140), (392, 192), (410, 236), (392, 280),
         (320, 310), (210, 318), (120, 296), (68, 264)),
        fill: lid, stroke: st(lid-d, 1.6pt), close: true)
  // 眼裂（巩膜）
  let eye = ((96, 234), (140, 196), (210, 178), (286, 186), (346, 212), (376, 236),
             (340, 262), (276, 278), (204, 282), (140, 270), (104, 252))
  curve(eye, fill: sclera, stroke: st(rgb("#b88878"), 2pt), close: true)
  // 虹膜与瞳孔
  circle(238, 230, 48, fill: iris, stroke: st(rgb("#3a2418"), 2pt))
  circle(238, 230, 34, fill: iris-l, stroke: none)
  circle(238, 230, 22, fill: rgb("#1a1210"), stroke: none)
  circle(222, 214, 8, fill: rgb("#fbf4ea"), stroke: none)
  // 眼裂上缘（睑缘）
  curve(((94, 234), (140, 192), (212, 172), (290, 180), (350, 208), (380, 236)), stroke: st(rgb("#9a6a58"), 2.6pt))
  // 睫毛（上睑）
  for i in range(11) {
    let t = i / 10
    let x = 132 + t * 208
    let y = 186 - 12 * calc.sin(t * calc.pi) + 22 * t * t
    draw.line(P(x, y), P(x - 4 + 10 * t, y - 14), stroke: st(rgb("#3a2a1e"), 2.2pt))
  }
  // 睫毛（下睑）
  for i in range(7) {
    let t = i / 6
    let x = 150 + t * 170
    let y = 276 + 12 * calc.sin(t * calc.pi)
    draw.line(P(x, y), P(x - 2 + 6 * t, y + 12), stroke: st(rgb("#3a2a1e"), 1.8pt))
  }
  // 眉毛（棕色弧线）
  curve(((116, 164), (168, 138), (238, 134), (300, 148), (342, 168)), stroke: st(rgb("#8a6248"), 7pt))

  // ---- 泪腺（绿色分叶腺体，左上）----
  let gl = ((112, 96), (140, 76), (176, 72), (212, 82), (238, 102), (246, 126),
            (228, 146), (202, 154), (178, 166), (152, 160), (130, 142), (112, 122))
  curve(gl, fill: gland, stroke: st(gland-d, 1.6pt), close: true)
  // 分叶小圆
  for (x, y, r) in ((138, 100, 16), (168, 92, 17), (200, 98, 16), (226, 120, 15), (172, 124, 17), (144, 132, 14), (200, 136, 15), (128, 118, 11)) {
    circle(x, y, r, fill: rgb("#c8e2a0"), stroke: st(gland-d, 1.2pt))
  }

  // ---- 泪小管（绿色细管，自泪腺 → 上睑/泪点）----
  draw.line(P(176, 158), P(196, 186), P(250, 190), P(308, 212), P(318, 236), stroke: st(gland-d, 7pt))
  draw.line(P(176, 158), P(196, 186), P(250, 190), P(308, 212), P(318, 236), stroke: st(gland, 4.4pt))
  draw.line(P(214, 162), P(268, 196), P(320, 238), stroke: st(gland-d, 7pt))
  draw.line(P(214, 162), P(268, 196), P(320, 238), stroke: st(gland, 4.4pt))

  // ---- 泪点（两个粉色小环）----
  circle(316, 236, 8, fill: rgb("#fbece2"), stroke: st(pinko, 3pt))
  circle(324, 258, 8, fill: rgb("#fbece2"), stroke: st(pinko, 3pt))
  // 泪点 → 泪囊的细管
  curve(((324, 242), (350, 250), (392, 252), (414, 250)), stroke: st(gland-d, 6pt))
  curve(((324, 242), (350, 250), (392, 252), (414, 250)), stroke: st(gland, 3.6pt))
  curve(((332, 262), (360, 274), (394, 282), (418, 274)), stroke: st(gland-d, 6pt))
  curve(((332, 262), (360, 274), (394, 282), (418, 274)), stroke: st(gland, 3.6pt))

  // ---- 泪囊（右侧竖向绿色囊）----
  let sac = ((420, 188), (444, 176), (470, 190), (480, 222), (476, 262), (464, 292),
             (446, 300), (428, 288), (420, 258), (416, 220))
  curve(sac, fill: gland, stroke: st(gland-d, 1.8pt), close: true)
  // ---- 鼻泪管（向下延伸）----
  let nd = ((444, 300), (452, 336), (462, 356), (478, 372), (490, 362), (480, 340),
            (474, 310), (466, 292))
  curve(nd, fill: gland, stroke: st(gland-d, 1.8pt), close: true)

  // ---- 蓝色流向箭头 ----
  let blue = rgb("#3aa8e0")
  let btri(x, y, ang) = {
    let a = ang / 1rad
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    let px = -dy
    let py = dx
    pl(((x + 10 * dx, y + 10 * dy), (x - dx * 4 + px * 7, y - dy * 4 + py * 7),
        (x - dx * 4 - px * 7, y - dy * 4 - py * 7)), fill: blue, stroke: none, close: true)
  }
  btri(330, 258, 0deg)
  btri(372, 262, 20deg)
  btri(430, 240, 70deg)
  btri(432, 274, 15deg)
  btri(448, 306, 80deg)
  btri(464, 340, 70deg)

  // ---- 标注与引线 ----
  txt(4, 10, [泪腺], size: 9pt, anchor: "west")
  draw.line(P(114, 18), P(140, 74), stroke: st(ink, 1.4pt))
  txt(250, 62, [泪], size: 9pt, anchor: "west")
  txt(250, 82, [导管], size: 9pt, anchor: "west")
  draw.line(P(304, 90), P(300, 196), stroke: st(ink, 1.4pt))
  draw.line(P(318, 90), P(330, 196), stroke: st(ink, 1.4pt))
  txt(496, 182, [泪囊], size: 9pt, anchor: "west")
  draw.line(P(490, 190), P(478, 208), stroke: st(ink, 1.4pt))
  txt(506, 352, [鼻泪管], size: 9pt, anchor: "west")
  draw.line(P(498, 360), P(480, 342), stroke: st(ink, 1.4pt))
  txt(14, 352, [泪点], size: 9pt)
  draw.line(P(174, 338), P(312, 238), stroke: st(ink, 1.4pt))
  draw.line(P(174, 344), P(322, 260), stroke: st(ink, 1.4pt))
})
