// 图 3.60 —— 隔离+迁移（IM）模型参数：Na, N1/N2, m, T_split, T1/T2, r1/r2
// 原图 1568×762 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 762
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#1a1a1a")
  let w = 9pt
  let hd = ("Segoe Print", "Comic Sans MS")
  // 祖先群体壁
  ln((470, 110), (470, 310), stroke: st(o, w)); ln((600, 110), (600, 310), stroke: st(o, w))
  txt(520, 100, "N", size: 11.8pt, font: hd); txt(565, 80, "A", size: 8pt, font: hd)
  // 分裂斜线
  ln((470, 310), (290, 390), stroke: st(o, w)); ln((600, 310), (760, 390), stroke: st(o, w))
  txt(370, 330, "B", size: 11.8pt, font: hd); txt(402, 348, "1", size: 7.5pt, font: hd)
  txt(690, 320, "B", size: 11.8pt, font: hd); txt(725, 340, "2", size: 7.5pt, font: hd)
  // 左群体壁
  ln((280, 385), (240, 390), stroke: st(o, w))
  ln((275, 390), (265, 520), stroke: st(o, w))
  curve(((265, 520), (225, 660), (140, 740)), stroke: st(o, w))
  ln((300, 400), (350, 390), stroke: st(o, w))
  ln((350, 390), (340, 530), stroke: st(o, w))
  curve(((340, 530), (380, 660), (430, 720)), stroke: st(o, w))
  txt(275, 480, "N", size: 11.8pt, font: hd); txt(322, 500, "1", size: 7.5pt, font: hd)
  // 右群体壁
  ln((760, 390), (740, 530), stroke: st(o, w))
  curve(((730, 530), (680, 660), (610, 720)), stroke: st(o, w))
  ln((690, 400), (700, 530), stroke: st(o, w))
  curve(((830, 530), (880, 660), (960, 720)), stroke: st(o, w))
  ln((760, 390), (830, 530), stroke: st(o, w))
  txt(770, 470, "N", size: 11.8pt, font: hd); txt(815, 490, "2", size: 7.5pt, font: hd)
  // 迁移双向箭头
  ln((380, 490), (700, 490), stroke: st(o, 6pt))
  arr((390, 490), (350, 490), col: o, t: 6pt, scale: 1.2); arr((390, 490), (430, 490), col: o, t: 6pt, scale: 1.2)
  arr((690, 490), (730, 490), col: o, t: 6pt, scale: 1.2); arr((690, 490), (650, 490), col: o, t: 6pt, scale: 1.2)
  txt(530, 480, "m", size: 10.7pt, font: hd)
  // 虚线
  ln((110, 470), (400, 470), stroke: st(o, 3pt), dash: "dashed")
  ln((600, 560), (950, 560), stroke: st(o, 3pt), dash: "dashed")
  // T_split 箭头
  arr((55, 380), (55, 740), col: o, t: 8pt, scale: 1.1, both: true)
  txt(95, 450, "T", size: 10.7pt, font: hd); txt(130, 480, "SPLIT", size: 7pt, font: hd)
  arr((1010, 380), (1010, 740), col: o, t: 8pt, scale: 1.1, both: true)
  txt(1055, 450, "T", size: 10.7pt, font: hd); txt(1090, 480, "SPLIT", size: 7pt, font: hd)
  // T1/r1 与 T2/r2
  arr((230, 530), (230, 735), col: o, t: 6pt, scale: 1.0, both: true)
  txt(180, 580, "T", size: 9.1pt, font: hd); txt(205, 610, "1", size: 6pt, font: hd)
  txt(255, 580, "r", size: 9.1pt, font: hd); txt(280, 610, "1", size: 6pt, font: hd)
  arr((870, 590), (870, 720), col: o, t: 6pt, scale: 1.0, both: true)
  txt(800, 620, "T", size: 9.1pt, font: hd); txt(825, 650, "2", size: 6pt, font: hd)
  txt(890, 620, "r", size: 9.1pt, font: hd); txt(915, 650, "2", size: 6pt, font: hd)
})
