// 图 3.8 —— 个体祖源矩阵 Q：行=个体 i，列=群体 k，元素 q_ik
// 原图 1568×581 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 581
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let rd = rgb("#f0503a")
  let gy = rgb("#c8c8c8")
  let w = 6pt
  txt(30, 80, "Q", size: 12.7pt)
  txt(1080, 30, "群体", size: 9.9pt)
  rect(860, 190, 1310, 1100, fill: gy, stroke: none)
  ln((850, 170), (850, 1120), stroke: st(o, w)); ln((850, 170), (880, 170), stroke: st(o, w)); ln((850, 1120), (880, 1120), stroke: st(o, w))
  ln((1320, 170), (1320, 1120), stroke: st(o, w)); ln((1290, 170), (1320, 170), stroke: st(o, w)); ln((1290, 1120), (1320, 1120), stroke: st(o, w))
  for (s, x) in (("1", 860), ("2", 960), ("•", 1040), ("•", 1110), ("•", 1180), ("K", 1260)) {
    txt(x, 130, s, size: 8.3pt)
  }
  txt(520, 500, "个体", size: 9.9pt)
  for (s, y) in (("1", 240), ("2", 330), ("•", 450), ("•", 530), ("•", 610), ("•", 690), ("•", 770), ("•", 850), ("•", 930), ("I", 1080)) {
    txt(800, y, s, size: 8.3pt)
  }
  txt(920, 640, "q", size: 8.3pt, fill: rd)
  txt(955, 648, "i1", size: 6pt, fill: rd)
  for i in range(5) { circle(1030 + i * 26, 640, 5, fill: rd, stroke: none) }
  txt(1180, 640, "q", size: 8.3pt, fill: rd)
  txt(1215, 648, "iK", size: 6pt, fill: rd)
  curve(((1220, 600), (1300, 560), (1370, 530)), stroke: st(rd, 4pt))
  txt(1370, 470, "个体 i 的祖源", size: 9.9pt, fill: rd)
  txt(1350, 550, "", size: 9.9pt, fill: rd)
})
