// =====================================================================
// 图 3.21 —— 睑腺炎/睑板腺相关眼睑疾病：(a) 眼与眼睑示意；
//             (b) 眼睑缝合手术照片（矢量示意近似，保留缝线与器械）
// 原图：3.21.jpg（936×494）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 494
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let skin = rgb("#fbe0d0")
#let skin-d = rgb("#e8b8a0")
#let skin-l = rgb("#fdeee4")
#let brow = rgb("#8a6a4a")
#let brow-d = rgb("#5a4028")
#let sclera = rgb("#fbf6f0")
#let iris = rgb("#8a5a2a")
#let iris-d = rgb("#4a2e14")
#let iris-l = rgb("#b88040")
#let pinkc = rgb("#f0a8a0")
#let lash = rgb("#3a2a20")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 眼部示意 =================
  // 面部/眼周皮肤（渐变感用同心椭圆近似）
  let oval = range(40).map(i => {
    let t = i / 40 * 2 * calc.pi
    (216 + 198 * calc.cos(t), 222 + 158 * calc.sin(t))
  })
  curve(oval, fill: rgb("#fbe4d4"), stroke: none, close: true)
  let oval2 = range(40).map(i => {
    let t = i / 40 * 2 * calc.pi
    (214 + 176 * calc.cos(t), 220 + 136 * calc.sin(t))
  })
  curve(oval2, fill: rgb("#fbe0cc"), stroke: none, close: true)
  // 眼窝阴影
  curve(((86, 232), (120, 168), (216, 138), (318, 166), (356, 216), (330, 274), (256, 306), (160, 302), (100, 270)),
        fill: skin-l, stroke: st(skin-d, 1.2pt), close: true)

  // ---- 眉毛（棕色，带毛流）----
  curve(((84, 124), (120, 100), (188, 88), (258, 96), (302, 114), (292, 138), (240, 124),
         (184, 120), (128, 134), (92, 148)),
        fill: brow, stroke: st(brow-d, 1.4pt), close: true)
  for i in range(18) {
    let t = i / 17
    let x = 96 + t * 190
    let y = 132 - 22 * calc.sin(t * calc.pi * 0.9) + 8 * t
    draw.line(P(x, y + 8), P(x + 12 + 6 * t, y - 6), stroke: st(brow-d, 1.4pt))
  }

  // ---- 眼裂（白色巩膜）----
  let eye = ((108, 230), (150, 200), (216, 188), (282, 196), (336, 216), (372, 232),
             (338, 254), (282, 268), (216, 274), (152, 268), (116, 250))
  curve(eye, fill: sclera, stroke: st(rgb("#c07868"), 2.4pt), close: true)
  // 内眦（右侧粉色泪阜）
  curve(((336, 222), (364, 226), (374, 234), (356, 240), (332, 244)),
        fill: pinkc, stroke: st(rgb("#c07068"), 1.4pt), close: true)
  // 虹膜（棕色，多层同心）
  circle(228, 228, 46, fill: iris-d, stroke: st(rgb("#2a1a0a"), 2pt))
  circle(228, 228, 40, fill: iris, stroke: none)
  for i in range(24) {
    let a = i * 15deg
    draw.line(P(228 + 22 * calc.cos(a), 228 + 22 * calc.sin(a)),
              P(228 + 38 * calc.cos(a), 228 + 38 * calc.sin(a)), stroke: st(iris-l, 1.2pt))
  }
  circle(228, 228, 22, fill: rgb("#1a120c"), stroke: st(rgb("#0a0604"), 1.6pt))
  // 瞳孔高光
  circle(216, 216, 8, fill: rgb("#fbf6f0"), stroke: none)
  circle(236, 242, 3, fill: rgb("#c8b8a8"), stroke: none)

  // ---- 上下睑缘与睫毛 ----
  curve(((106, 230), (150, 196), (216, 182), (284, 190), (340, 214), (378, 232)), stroke: st(rgb("#8a4a3a"), 3pt))
  curve(((108, 240), (154, 270), (218, 280), (286, 272), (342, 252), (376, 236)), stroke: st(rgb("#a86050"), 2.2pt))
  // 上睫毛（黑，密集）
  for i in range(18) {
    let t = i / 17
    let x = 132 + t * 226
    let y = 196 - 12 * calc.sin(t * calc.pi) + 28 * t * t
    draw.line(P(x, y), P(x - 8 + 14 * t, y - 18 - 4 * calc.sin(t * calc.pi)),
              stroke: st(lash, 2.2pt))
  }
  // 下睫毛
  for i in range(12) {
    let t = i / 11
    let x = 146 + t * 196
    let y = 272 + 10 * calc.sin(t * calc.pi)
    draw.line(P(x, y), P(x - 4 + 8 * t, y + 14), stroke: st(lash, 1.8pt))
  }
  // 上睑褶皱
  curve(((114, 204), (166, 174), (232, 164), (296, 174), (346, 196)), stroke: st(skin-d, 1.8pt))
  // 下睑袋
  curve(((132, 300), (190, 322), (256, 326), (316, 308)), stroke: st(skin-d, 1.6pt))
  txt(216, 478, [(a)], size: 8.8pt)

  // ================= (b) 手术照片（灰度示意）=================
  draw.rect(P(496, 8), P(930, 462), fill: rgb("#c8c8c8"), stroke: st(rgb("#2a2a2a"), 1.4pt))
  // 手术巾（左上亮白布褶）
  let drape = ((498, 12), (720, 12), (700, 80), (630, 96), (540, 90), (500, 68))
  curve(drape, fill: rgb("#e8e8e8"), stroke: st(rgb("#b0b0b0"), 1.2pt), close: true)
  curve(((520, 24), (600, 40), (672, 34)), stroke: st(rgb("#f8f8f8"), 4pt))
  // 患者眼周皮肤（中灰，带明暗）
  let face = ((502, 120), (640, 90), (800, 100), (900, 160), (926, 280), (900, 360), (810, 400), (680, 410), (560, 386), (504, 330))
  curve(face, fill: rgb("#9a9a9a"), stroke: none, close: true)
  // 高光区（眼睑隆起）
  curve(((560, 250), (640, 210), (740, 214), (820, 260), (800, 310), (700, 336), (600, 320)),
        stroke: st(rgb("#c4c4c4"), 14pt))
  // 闭眼缝线（横行眼裂，带 5 针缝合）
  curve(((596, 252), (660, 238), (736, 240), (806, 256), (842, 270)), stroke: st(rgb("#4a4a4a"), 3.4pt))
  // 缝线（小竖线 + 线结）
  for i in range(6) {
    let t = i / 5
    let x = 618 + t * 204
    let y = 244 - 8 * calc.sin(t * calc.pi) + 6 * t
    draw.line(P(x - 2, y - 16), P(x + 4, y + 16), stroke: st(rgb("#2a2a2a"), 2.6pt))
    draw.line(P(x - 8, y + 16), P(x + 10, y + 16), stroke: st(rgb("#2a2a2a"), 2.2pt))
    draw.line(P(x - 8, y + 12), P(x + 10, y + 20), stroke: st(rgb("#2a2a2a"), 2pt))
  }
  // 器械（自左伸入的镊子）
  draw.line(P(500, 300), P(632, 246), stroke: st(rgb("#d8d8d8"), 7pt))
  draw.line(P(500, 310), P(628, 256), stroke: st(rgb("#b0b0b0"), 6pt))
  draw.line(P(500, 300), P(632, 246), stroke: st(rgb("#f0f0f0"), 3pt))
  // 手指（右上、右下的白色手套）
  let finger1 = ((730, 16), (790, 12), (836, 60), (838, 110), (800, 124), (770, 90), (744, 46))
  curve(finger1, fill: rgb("#e0e0e0"), stroke: st(rgb("#b8b8b8"), 1.6pt), close: true)
  circle(800, 84, 13, fill: rgb("#f4f4f4"), stroke: st(rgb("#c8c8c8"), 1.2pt))
  let finger2 = ((852, 262), (906, 238), (928, 270), (926, 332), (890, 380), (850, 384), (830, 350), (840, 300))
  curve(finger2, fill: rgb("#dcdcdc"), stroke: st(rgb("#b8b8b8"), 1.6pt), close: true)
  // 右下金属器械杆
  draw.line(P(848, 404), P(926, 436), stroke: st(rgb("#9a9a9a"), 5pt))
  // 底部小污点
  circle(640, 434, 10, fill: rgb("#5a5a5a"), stroke: none)
  txt(716, 478, [(b)], size: 8.8pt)
})
