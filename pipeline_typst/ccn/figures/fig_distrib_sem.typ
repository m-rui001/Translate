// 分布式语义表征：多个功能域（动作、触觉、听觉、视觉、正字法、语音）重叠团块
#set page(width: 13cm, height: 11.15cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 499
#let H = 428
#let K = kit(W, H, wcm: 13.0)
#let (P, txt, ln, curve, arr, dash) = (K.P, K.txt, K.ln, K.curve, K.arr, K.dash)
#let blob(pts, label, lx, ly, fs: 9pt) = {
  curve(pts, stroke: st(ink, 2.0pt), close: true)
  txt(lx, ly, label, size: fs)
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 功能团块（黑线闭合手绘状）
  blob(((28, 140), (50, 80), (120, 50), (200, 60), (238, 110), (220, 170), (150, 190), (70, 180)), [动觉], 140, 64)
  blob(((190, 52), (268, 30), (336, 50), (360, 102), (330, 150), (250, 160), (200, 130)), [视觉], 300, 60)
  blob(((150, 120), (200, 100), (250, 120), (260, 170), (230, 220), (160, 230), (120, 190)), [触觉], 184, 208)
  blob(((300, 120), (360, 100), (430, 130), (452, 190), (430, 250), (350, 260), (300, 220)), [听觉], 380, 216)
  blob(((28, 130), (100, 130), (140, 180), (120, 250), (60, 280), (24, 240), (18, 180)), [动作], 60, 172)
  // 小字子域
  txt(96, 128, [视觉], size: 5pt, style: "italic")
  txt(132, 146, [形式], size: 5pt, style: "italic")
  txt(155, 152, [3-D], size: 5pt, style: "italic")
  txt(362, 152, [形式], size: 5pt, style: "italic")
  txt(396, 170, [颜色], size: 5pt, style: "italic")
  txt(410, 196, [运动], size: 5pt, style: "italic")
  txt(180, 118, [音素], size: 6pt)
  txt(120, 170, [字母], size: 5pt, style: "italic")
  txt(110, 120, [字母], size: 5pt, style: "italic")
  txt(230, 146, [形状], size: 5pt, style: "italic")
  txt(254, 180, [大小], size: 5pt, style: "italic")
  // 底部两个椭圆：orthography / phonology
  curve(((60, 330), (100, 296), (210, 292), (250, 330), (210, 366), (100, 366)), stroke: st(ink, 2.0pt), close: true)
  txt(155, 332, [正字法], size: 9pt)
  curve(((300, 330), (340, 296), (430, 296), (462, 336), (430, 372), (340, 372)), stroke: st(ink, 2.0pt), close: true)
  txt(382, 334, [音系], size: 9pt)
  // 团块与底部椭圆间的双向箭头
  arr((90, 294), (110, 220), t: 0.8pt, scale: 0.35, both: true)
  arr((190, 292), (170, 240), t: 0.8pt, scale: 0.35, both: true)
  arr((250, 298), (240, 232), t: 0.8pt, scale: 0.35, both: true)
  arr((340, 294), (300, 180), t: 0.8pt, scale: 0.35, both: true)
  arr((400, 304), (380, 262), t: 0.8pt, scale: 0.35, both: true)
  arr((275, 330), (300, 330), t: 0.8pt, scale: 0.35, both: true)
})
