// =====================================================================
// 图 11.2  中微子工厂示意图（质子驱动 → 靶 → 相旋转 → 冷却 → 直线加速器
//            → RLA → FFAG1/FFAG2 → 储存环）
// 原图：fig_11_1.png（712×849 px，纵向流程）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(712, 849, wcm: 10)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let red = rgb("#b02020")
#let blue = rgb("#1f4fa8")
#let green = rgb("#2c8a3a")

#context canvas({
  rect(0, 0, 712, 849, fill: white, stroke: none)

  // ---- 质子驱动器（顶部红色圆环）----
  circle(62, 43, 40, fill: none, stroke: st(red, 1.6pt))
  txt(135, 43, [质子 驱动], size: 11pt, anchor: "left")
  ln((107, 43), (172, 43), stroke: st(green, 1.2pt))

  // ---- 主束流线（左侧竖线）----
  ln((15, 4), (15, 815), stroke: st(red, 1.3pt))
  // 靶
  circle(15, 128, 7, fill: rgb("#333333"), stroke: none)
  txt(18, 150, [靶], size: 10pt, anchor: "left")
  txt(350, 128, [俘获], size: 9pt)
  ln((190, 128), (345, 128), stroke: st(green, 1.2pt))

  // ---- 相旋转段 ----
  ln((15, 150), (15, 275), stroke: st(red, 1.3pt))
  txt(212, 196, [漂移], size: 8.5pt, fill: blue)
  txt(212, 214, [束团], size: 8.5pt, fill: blue)
  txt(212, 232, [旋转], size: 8.5pt, fill: blue)
  pl(((280, 160), (310, 160), (310, 260), (280, 260)), stroke: st(green, 1.2pt))
  txt(360, 210, [相位旋转], size: 10pt)

  // ---- 冷却 ----
  ln((0, 285), (310, 285), stroke: st(green, 1.2pt))
  txt(316, 285, [冷却 (因子 < 10)], size: 10pt, anchor: "left")
  // 弯曲段（蓝色）
  curve(((15, 290), (45, 320), (45, 420), (15, 450)), stroke: st(blue, 2.2pt))

  // ---- Linac 与加速 ----
  txt(205, 390, [直线加速器], size: 11pt, fill: blue)
  ln((30, 380), (330, 380), stroke: st(blue, 1.3pt))
  // RLA（两圈回旋）
  for cy in (525, 640) {
    circle(48, cy, 30, fill: none, stroke: st(red, 1.8pt))
    ln((78, cy), (172, cy), stroke: st(red, 1.3pt))
    txt(100, cy - 10, [RLA], size: 9pt, fill: blue)
  }

  // ---- FFAG 1 / FFAG 2 ----
  circle(62, 720, 32, fill: none, stroke: st(red, 1.8pt))
  circle(66, 795, 36, fill: none, stroke: st(red, 1.8pt))
  txt(140, 700, [FFAG 1], size: 10pt, fill: blue, anchor: "left")
  txt(140, 785, [FFAG 2], size: 10pt, fill: blue, anchor: "left")
  ln((110, 700), (330, 700), stroke: st(green, 0.8pt))
  ln((110, 785), (330, 785), stroke: st(green, 0.8pt))
  pl(((330, 640), (310, 640), (310, 800), (330, 800)), stroke: st(green, 1.1pt))
  txt(354, 610, [加速], size: 10pt)

  // ---- 储存环（底部）----
  curve(((0, 832), (40, 815), (120, 815), (160, 832)), stroke: st(green, 2pt))
  curve(((0, 846), (40, 862), (120, 862), (160, 846)), stroke: st(green, 2pt))
  ln((160, 839), (330, 839), stroke: st(green, 1.2pt))
  txt(395, 739, [储存环], size: 10pt)
})
