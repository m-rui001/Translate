// =====================================================================
// 图 10.14 —— 封闭腔内的物体 A1（T = T1）与外围腔壁 A2（T2）
// 原图：figures/fig10-14-zh.png（923×578）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 923
#let H = 578
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 外围封闭腔 A2（不规则椭圆轮廓） =================
  let outer = ((120, 300), (140, 200), (210, 110), (330, 55), (470, 45), (590, 70),
    (665, 130), (700, 220), (705, 310), (680, 400), (600, 455), (480, 460),
    (360, 445), (230, 430), (140, 400), (100, 350))
  let outpts = ()
  for i in range(0, 80) {
    let a = i * 360deg / 80
    // 极坐标近似不规则轮廓
    let rx = 305 + 20 * calc.sin(a * 3)
    let ry = 210 + 18 * calc.cos(a * 2)
    outpts.push((405 + rx * calc.cos(a), 260 + ry * calc.sin(a)))
  }
  pl(outpts, fill: white, stroke: st(ink, 2.0pt), close: true)
  // 外侧斜线阴影
  for i in range(0, 70) {
    let a = i * 360deg / 70
    let rx = 305 + 20 * calc.sin(a * 3)
    let ry = 210 + 18 * calc.cos(a * 2)
    let x0 = 405 + rx * calc.cos(a)
    let y0 = 260 + ry * calc.sin(a)
    let x1 = 405 + (rx + 30) * calc.cos(a + 2deg)
    let y1 = 260 + (ry + 30) * calc.sin(a + 2deg)
    pl(((x0, y0), (x1, y1)), stroke: st(ink, 1.2pt))
  }
  // 右侧加厚阴影线（原图右缘较密）
  for i in range(0, 16) {
    let yy = 130 + i * 20
    pl(((690, yy), (715, yy + 12)), stroke: st(ink, 1.2pt))
  }

  // ================= 内部物体 A1（带斜线填充） =================
  let inner = ((280, 145), (330, 130), (400, 140), (450, 170), (480, 225), (485, 290),
    (460, 345), (420, 385), (350, 400), (285, 395), (230, 360), (195, 300), (180, 240),
    (200, 190), (235, 160))
  let inpts = ((300, 150), (365, 138), (425, 165), (462, 215), (470, 285), (445, 345),
    (400, 382), (330, 395), (265, 380), (215, 335), (192, 270), (205, 205), (245, 168))
  curve(inpts, fill: white, stroke: st(ink, 2.0pt), close: true)
  // 内部斜线
  for i in range(0, 18) {
    let xx = 215 + i * 16
    pl(((xx, 180 + i * 4), (xx + 95, 350 + i * 4)), stroke: st(ink, 0.9pt))
  }
  txt(295, 235, [$T = T_1$], size: 9pt)

  // ================= 引线标注 =================
  // A1
  pl(((455, 175), (505, 165), (545, 165)), stroke: st(ink, 1.1pt))
  txt(555, 170, [$A_1$], size: 9pt, anchor: "west")
  // T2
  pl(((700, 160), (750, 120), (790, 120)), stroke: st(ink, 1.1pt))
  txt(800, 125, [$T_2$], size: 9pt, anchor: "west")
  // A2
  pl(((705, 300), (755, 310), (790, 310)), stroke: st(ink, 1.1pt))
  txt(800, 315, [$A_2$], size: 9pt, anchor: "west")
})
