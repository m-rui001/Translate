// LTP/LTD 突触示意：突触前末梢、突触后树突与 AMPA/NMDA/mGlu/VGCC 通道及 1-5 步骤
#set page(width: 13cm, height: 13.03cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(548, 549, wcm: 13.0)
#let (P, txt, ln, curve, circle, rect, arr) = (K.P, K.txt, K.ln, K.curve, K.circle, K.rect, K.arr)
#context canvas({
  draw.rect(P(0,0), P(548,549), fill: white, stroke: none)
  // 突触后树突（顶部蓝色带）
  curve(((60, 70), (60, 30), (150, 20), (300, 20), (480, 30), (500, 60), (480, 80), (300, 90), (150, 90)), stroke: st(rgb("#1a3f9a"), 1.4pt), fill: rgb("#b9c8f5"), close: true)
  txt(90, 46, [突触后], size: 7pt)
  txt(470, 40, [树突], size: 7pt)
  // 突触后膜下凹（棘）
  curve(((150, 90), (170, 170), (260, 210), (370, 175), (390, 90)), stroke: st(rgb("#1a3f9a"), 1.4pt), fill: rgb("#c8d4fa"))
  // 突触前末梢（底部红色）
  curve(((100, 460), (120, 380), (200, 300), (280, 268), (360, 300), (430, 380), (450, 470), (330, 500), (220, 500)), stroke: st(rgb("#9a1a1a"), 1.4pt), fill: rgb("#f5a8a8"), close: true)
  txt(80, 520, [突触前], size: 7pt)
  txt(420, 536, [轴突], size: 7pt)
  // 囊泡圆点
  for (x, y) in ((220, 390), (260, 350), (310, 340), (240, 430), (290, 410), (200, 350), (330, 380)) {
    circle(x, y, 8, fill: rgb("#e05050"), stroke: st(rgb("#8a1a1a"), 0.7pt))
  }
  // 受体通道：AMPA（绿）、NMDA（紫）、mGlu（青）、VGCC（橙）
  for (x, col, lbl) in ((180, rgb("#2e9b3a"), [AMPA]), (260, rgb("#c030c0"), [NMDA]), (330, rgb("#30b0c0"), [mGlu])) {
    rect(x, 160, x + 24, 200, fill: col, stroke: st(ink, 0.7pt), radius: 3pt)
    txt(x + 12, 150, lbl, size: 5pt)
  }
  rect(410, 180, 430, 226, fill: rgb("#f0a030"), stroke: st(ink, 0.7pt), radius: 6pt)
  txt(420, 160, [VGCC], size: 5pt)
  // 离子与步骤标注
  txt(360, 240, [Ca++], size: 7pt)
  txt(130, 246, [Na+], size: 7pt)
  txt(380, 268, [Ca++], size: 6pt)
  txt(140, 290, [1. Vm ↑], size: 6pt)
  txt(380, 300, [2. Mg+ unblock], size: 6pt)
  txt(30, 310, [3. Presynaptic], size: 6pt)
  txt(30, 324, [发放], size: 6pt)
  txt(390, 340, [4. Ca++ enters], size: 6pt)
  txt(160, 112, [5. Ca++ Δ], size: 6pt)
  txt(170, 126, [AMPA], size: 6pt)
  // 膜上小通道
  for x in (180, 204, 228) { rect(x, 94, x + 8, 112, fill: rgb("#f0e050"), stroke: st(ink, 0.5pt)) }
})
