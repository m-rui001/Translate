// 图 2.75 —— 人类与黑猩猩的共同祖先：平均合并时间 T1 + 2N_HC
// 原图 1777×1469，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1777
#let H = 1469
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let red = rgb("#f06a4a")
  let w = 5pt
  // 谱系边界
  ln((540, 600), (540, 60), stroke: st(o, w)); ln((540, 600), (360, 1220), stroke: st(o, w))
  ln((760, 620), (760, 1220), stroke: st(o, w))
  ln((900, 60), (900, 620), stroke: st(o, w)); ln((900, 620), (1060, 1220), stroke: st(o, w))
  // 虚线 T1
  ln((250, 640), (1180, 640), stroke: st(o, 3pt), dash: "dashed")
  txt(250, 640, "T", size: 11.8pt, anchor: "east"); txt(300, 680, "1", size: 7.5pt)
  // 红色谱系波浪线（从底部到合并）
  curve(((460, 1140), (470, 1060), (490, 980), (480, 900), (500, 820), (510, 740), (500, 660), (520, 580), (540, 500), (560, 420), (575, 340), (600, 260), (640, 180), (680, 120), (700, 80)), stroke: st(red, w))
  curve(((1000, 1140), (1010, 1060), (1020, 980), (1000, 900), (1040, 820), (1030, 740), (1010, 660), (1040, 580), (1030, 500), (1060, 440), (1100, 380), (1120, 320), (1140, 260), (1100, 180), (1060, 120), (1000, 70), (700, 80)), stroke: st(red, w))
  circle(460, 1180, 18, fill: red, stroke: none); circle(1000, 1180, 18, fill: red, stroke: none)
  txt(430, 1280, "人类", size: 10.7pt); txt(1000, 1280, "黑猩猩", size: 10.7pt)
  // 标注
  txt(40, 180, "祖先", size: 10.7pt, anchor: "west")
  txt(40, 270, "群体", size: 10.7pt, anchor: "west")
  txt(40, 360, "大小", size: 10.7pt, anchor: "west"); txt(190, 360, "N", size: 10.7pt, anchor: "west"); txt(230, 380, "HC", size: 7.5pt, anchor: "west")
  curve(((420, 290), (500, 320), (560, 330)), stroke: st(o, 4pt))
  curve(((820, 290), (920, 310), (1000, 330)), stroke: st(o, 4pt), mark: (end: "stealth", scale: 0.9, fill: o))
  txt(1060, 180, "平均时间", size: 10.7pt, anchor: "west")
  txt(1060, 280, "到溯祖", size: 10.7pt, anchor: "west")
  txt(1060, 400, "= T", size: 10.7pt, anchor: "west"); txt(1150, 420, "1", size: 7.5pt, anchor: "west"); txt(1200, 400, "+ 2N", size: 10.7pt, anchor: "west"); txt(1330, 420, "HC", size: 7.5pt, anchor: "west")
  txt(1120, 720, "独立物种", size: 10.7pt, anchor: "west")
  txt(1160, 820, "（无溯祖）", size: 10.7pt, anchor: "west")
  curve(((1260, 780), (1100, 760), (1000, 780)), stroke: st(o, 4pt), mark: (end: "stealth", scale: 0.9, fill: o))
})
