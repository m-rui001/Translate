// 图 3.16 —— 基因型矩阵分解：G = Λ × F + ε（LOADINGS / FACTORS / ERRORS）
// 原图 1568×556 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 556
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#3a3ad0")
  let rd = rgb("#f0503a")
  let gy = rgb("#c8c8c8")
  let w = 5pt
  let hd = ("Segoe Print", "Comic Sans MS")
  // 顶部公式
  txt(180, 70, "G", size: 11.5pt, font: hd); txt(390, 70, "=", size: 11.5pt, font: hd)
  txt(650, 70, "Λ", size: 12.7pt, font: hd); txt(770, 70, "×", size: 10.5pt, font: hd); txt(860, 70, "F", size: 11.5pt, font: hd)
  txt(1090, 70, "+", size: 12.1pt, font: hd); txt(1280, 70, "ε", size: 11.5pt, font: hd)
  // G 矩阵框
  rect(70, 140, 380, 490, fill: gy, stroke: st(o, w))
  ln((60, 120), (60, 500), stroke: st(o, w)); ln((60, 120), (90, 120), stroke: st(o, w)); ln((60, 500), (90, 500), stroke: st(o, w))
  ln((390, 120), (390, 500), stroke: st(o, w)); ln((360, 120), (390, 120), stroke: st(o, w)); ln((360, 500), (390, 500), stroke: st(o, w))
  ln((150, 130), (300, 130), stroke: st(blue, 4pt)); txt(225, 120, "L", size: 9.4pt, font: hd, fill: blue)
  txt(25, 300, "I", size: 9.4pt, font: hd, fill: blue)
  rect(150, 300, 175, 325, fill: rd, stroke: none)
  txt(225, 540, "基因型", size: 8.8pt, font: hd)
  // 等号
  txt(410, 330, "=", size: 11.5pt, font: hd)
  // Λ 矩阵
  rect(470, 160, 720, 460, fill: gy, stroke: st(o, w))
  ln((460, 140), (460, 470), stroke: st(o, w)); ln((460, 140), (490, 140), stroke: st(o, w)); ln((460, 470), (490, 470), stroke: st(o, w))
  ln((730, 140), (730, 470), stroke: st(o, w)); ln((700, 140), (730, 140), stroke: st(o, w)); ln((700, 470), (730, 470), stroke: st(o, w))
  ln((510, 150), (650, 150), stroke: st(blue, 4pt)); txt(580, 140, "K", size: 9.4pt, font: hd, fill: blue)
  txt(420, 320, "I", size: 9.4pt, font: hd, fill: blue)
  rect(490, 250, 700, 270, fill: rd, stroke: none)
  txt(595, 510, "LOADINGS", size: 8.8pt, font: hd)
  // ×
  txt(750, 340, "×", size: 10.5pt, font: hd)
  // F 矩阵
  rect(830, 210, 1230, 420, fill: gy, stroke: st(o, w))
  ln((820, 190), (820, 430), stroke: st(o, w)); ln((820, 190), (850, 190), stroke: st(o, w)); ln((820, 430), (850, 430), stroke: st(o, w))
  ln((1240, 190), (1240, 430), stroke: st(o, w)); ln((1210, 190), (1240, 190), stroke: st(o, w)); ln((1210, 430), (1240, 430), stroke: st(o, w))
  ln((880, 200), (1180, 200), stroke: st(blue, 4pt)); txt(1030, 190, "L", size: 9.4pt, font: hd, fill: blue)
  txt(1270, 330, "K", size: 9.4pt, font: hd, fill: blue)
  rect(930, 240, 950, 400, fill: rd, stroke: none)
  txt(1010, 470, "FACTORS", size: 8.8pt, font: hd)
  // +
  txt(1300, 330, "+", size: 12.1pt, font: hd)
  // ε 矩阵
  rect(1380, 140, 1690, 490, fill: gy, stroke: st(o, w))
  ln((1370, 120), (1370, 500), stroke: st(o, w)); ln((1370, 120), (1400, 120), stroke: st(o, w)); ln((1370, 500), (1400, 500), stroke: st(o, w))
  ln((1720, 120), (1720, 500), stroke: st(o, w)); ln((1690, 120), (1720, 120), stroke: st(o, w)); ln((1690, 500), (1720, 500), stroke: st(o, w))
  ln((1430, 130), (1660, 130), stroke: st(blue, 4pt)); txt(1545, 120, "L", size: 9.4pt, font: hd, fill: blue)
  txt(1760, 300, "I", size: 9.4pt, font: hd, fill: blue)
  rect(1440, 280, 1465, 305, fill: rd, stroke: none)
  txt(1530, 540, "ERRORS", size: 8.8pt, font: hd)
})
