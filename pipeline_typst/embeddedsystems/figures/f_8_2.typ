// 图 8.2 组合逻辑门网络：或门、与门与输出 f/g/h/i
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 208 / 540, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(540, 208, wcm: 12)
  bg()
  // 输入标签 a=0, b=0, c=1, d, e=1
  txt(20, 26, [$a  0$], px: 18)
  txt(20, 62, [$b  0$], px: 18)
  txt(20, 108, [$c  1$], px: 18)
  txt(20, 144, [$d$], px: 18)
  txt(20, 176, [$e  1$], px: 18)
  pl(((62, 26), (96, 26), (96, 40), (120, 40)), lw: 0.8)
  pl(((62, 62), (96, 62), (96, 46), (120, 46)), lw: 0.8)
  // 第一个或门 ≥1
  rect(120, 24, 180, 64, fill: white, stroke: ink, lw: 0.9)
  txt(150, 44, [≥1], px: 22)
  arr(180, 44, 250, 44, lw: 0.8, scale: 0.3)
  txt(205, 28, $f$, px: 18, style: "italic")
  txt(250, 44, [0/1], px: 17)
  // c,d 或门
  pl(((62, 108), (100, 108), (100, 122), (120, 122)), lw: 0.8)
  pl(((62, 144), (100, 144), (100, 128), (120, 128)), lw: 0.8)
  rect(120, 106, 180, 146, fill: white, stroke: ink, lw: 0.9)
  txt(150, 126, [≥1], px: 22)
  arr(180, 126, 210, 126, lw: 0.8, scale: 0.3)
  txt(214, 126, $g$, px: 18, style: "italic")
  txt(240, 126, [1], px: 17)
  // 与门 &
  pl(((275, 44), (295, 44), (295, 106), (330, 106)), lw: 0.8)
  pl(((240, 126), (295, 126), (295, 112), (330, 112)), lw: 0.8)
  rect(330, 86, 390, 126, fill: white, stroke: ink, lw: 0.9)
  txt(360, 106, [&], px: 24)
  arr(390, 106, 440, 106, lw: 0.8, scale: 0.3)
  txt(410, 88, $h$, px: 18, style: "italic")
  txt(445, 106, [1/0], px: 17)
  // 第三个与门 i
  pl(((62, 176), (430, 176), (430, 150), (450, 150)), lw: 0.8)
  pl(((405, 106), (405, 138), (450, 138)), lw: 0.8)
  rect(450, 128, 510, 168, fill: white, stroke: ink, lw: 0.9)
  txt(480, 148, [&], px: 24)
  arr(510, 148, 545, 148, lw: 0.8, scale: 0.3)
  txt(520, 128, $i$, px: 18, style: "italic")
  txt(540, 168, [1/0], px: 17)
})
