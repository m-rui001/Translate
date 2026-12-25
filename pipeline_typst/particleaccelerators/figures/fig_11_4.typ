// =====================================================================
// 图 11.5  CBETA ERL 布局（永磁 8 通道线性 FFAG 回路，42/78/114/150 MeV）
// 原图：fig_11_4.png（1063×547 px）
// 束流线流程：Injector → Splitter RX → Linac → Splitter SX → Dump，下方为 FFAG arc。
// 中央插图为 FFAG Girder（QF1、BD1、QF2、BD2、QF3、BD3、QF4、BD4 磁铁）。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1063, 547, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.1pt, lang: "en")

#let mag = rgb("#c05040")
#let red = rgb("#c02020")
#let blue = rgb("#3a4a9a")

#context canvas({
  rect(0, 0, 1063, 547, fill: white, stroke: none)

  // ---- 注入器（左上斜放的束流线组件）----
  txt(175, 20, [注入器], size: 12pt)
  pl(((30, 35), (230, 62), (230, 82), (30, 55)), fill: rgb("#d8d8c8"), stroke: st(rgb("#777777"), 0.6pt), close: true)
  for i in range(0, 9) {
    rect(45 + i * 20, 38 + i * 2.5, 53 + i * 20, 58 + i * 2.5, fill: rgb("#a8a090"), stroke: none)
  }
  // 注入器到 splitter 的束流
  curve(((230, 70), (270, 80), (290, 100), (305, 120)), stroke: st(red, 1.4pt))

  // ---- Splitter RX（红色/蓝色磁铁与小弧）----
  txt(50, 140, [分束器 RX], size: 12pt)
  for i in range(0, 5) {
    circle(135 + i * 26, 130 + (if calc.odd(i) { -12 } else { 12 }), 6, fill: mag, stroke: none)
  }
  curve(((118, 128), (160, 112), (205, 150), (255, 150)), stroke: st(blue, 1.5pt))
  curve(((118, 145), (172, 165), (222, 140), (262, 152)), stroke: st(mag, 1.5pt))

  // ---- Linac（中央）----
  txt(520, 60, [直线加速器], size: 12pt)
  rect(402, 95, 512, 128, fill: rgb("#5aa0c8"), stroke: st(rgb("#2a6a8a"), 0.8pt))
  for i in range(0, 6) {
    rect(435 + i * 40, 98, 465 + i * 40, 126, fill: rgb("#d8d8d8"), stroke: st(rgb("#888888"), 0.6pt))
  }
  ln((330, 128), (402, 118), stroke: st(blue, 1.4pt))
  ln((512, 120), (565, 120), stroke: st(blue, 1.4pt))
  curve(((330, 140), (420, 150), (500, 135), (560, 150)), stroke: st(red, 1.4pt))

  // ---- Splitter SX 与 Dump（右侧）----
  txt(955, 120, [分束器 SX], size: 12pt)
  for i in range(0, 5) {
    circle(845 + i * 26, 160 - (if calc.odd(i) { -10 } else { 10 }), 6, fill: mag, stroke: none)
  }
  curve(((800, 155), (850, 145), (900, 180), (960, 160)), stroke: st(blue, 1.5pt))
  curve(((800, 168), (850, 188), (900, 158), (960, 172)), stroke: st(mag, 1.5pt))
  // Dump
  txt(1005, 40, [收集器], size: 12pt)
  curve(((900, 150), (940, 125), (990, 125)), stroke: st(mag, 1.6pt))
  pl(((990, 118), (1050, 118), (1050, 132), (990, 132)), fill: rgb("#d0d0d0"), stroke: st(rgb("#888888"), 0.6pt), close: true)
  pl(((1040, 118), (1058, 110), (1058, 140), (1040, 132)), fill: rgb("#d0d0d0"), stroke: st(rgb("#888888"), 0.6pt), close: true)

  // ---- FFAG arc（下方大圆环：由小矩形磁铁段组成）----
  // 圆心 (270, 400)，rx=260，ry=130；从左上到右下近似马蹄形
  let cx = 268
  let cy = 305
  let rx = 262
  let ry = 192
  for i in range(0, 70) {
    let a = calc.pi * (0.08 + 1.02 * i / 69)
    let xx = cx - rx * calc.cos(a)
    let yy = cy + ry * calc.sin(a)
    // 沿切线方向的小磁铁块
    let tx = rx * calc.sin(a)
    let ty = ry * calc.cos(a)
    let ang = calc.atan2(ty, tx)
    let c = calc.cos(ang) * 7
    let s = calc.sin(ang) * 7
    let dx = -calc.sin(ang) * 4
    let dy = calc.cos(ang) * 4
    pl(((xx - c - dx, yy - s - dy), (xx + c - dx, yy + s - dy), (xx + c + dx, yy + s + dy), (xx - c + dx, yy - s + dy)),
       fill: rgb("#d8c0b8"), stroke: st(rgb("#9a7a70"), 0.5pt), close: true)
  }
  txt(530, 530, [FFAG 弧区], size: 12pt)

  // 束流从 Splitter 沿环进入
  curve(((118, 160), (20, 220), (0, 290), (50, 335)), stroke: st(mag, 1.6pt, dash: "dashed"))
  curve(((930, 180), (1020, 210), (1060, 290), (1010, 350)), stroke: st(mag, 1.6pt, dash: "dashed"))

  // ---- 中央插图：FFAG Girder ----
  rect(328, 207, 785, 452, fill: white, stroke: 1.4pt)
  txt(375, 232, [FFAG 桁架], size: 12pt, anchor: "left")
  // 弯转的 Girder 梁
  pl(((350, 300), (760, 330), (760, 355), (350, 325)), fill: rgb("#b8b8b8"), stroke: st(rgb("#666666"), 0.8pt), close: true)
  // 8 个磁铁（灰块）与标签
  let names = ([QF1], [BD1], [QF2], [BD2], [QF3], [BD3], [QF4], [BD4])
  for i in range(0, 8) {
    let xx = 362 + i * 52
    let yy = 295 + i * 5.2
    rect(xx, yy - 34, xx + 26, yy + 16, fill: rgb("#8a8a96"), stroke: st(rgb("#50505a"), 0.6pt))
    txt(xx + 13, yy + 46, names.at(i), size: 4.9pt)
  }
  // 中央插入的绿色低温/RF 组件
  rect(455, 220, 480, 320, fill: rgb("#6aa060"), stroke: st(rgb("#3a5a3a"), 0.8pt))
  rect(560, 252, 582, 340, fill: rgb("#5a7ab0"), stroke: st(rgb("#2a3a5a"), 0.8pt))
  // 束流线（蓝/红）
  ln((340, 315), (760, 345), stroke: st(blue, 1.4pt))
  ln((340, 322), (760, 352), stroke: st(red, 1.4pt, dash: "dashed"))
  // 引出线（指向右下）
  ln((785, 330), (930, 230), stroke: st(ink, 1.2pt))
  ln((785, 462), (930, 230), stroke: st(ink, 1.2pt))
})
