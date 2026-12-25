// 图 3.29 —— 遗传漂移：祖先频率 p0 到现代频率 p1；E[p1]=p0，方差与 T/2N 成正比
// 原图 1568×672 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 672
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let w = 10pt
  let hd = ("Segoe Print", "Comic Sans MS")
  txt(20, 50, "祖先", size: 10.9pt, anchor: "west", font: hd)
  txt(20, 120, "频率", size: 10.9pt, anchor: "west", font: hd)
  txt(20, 430, "MODERN", size: 10.9pt, anchor: "west", font: hd)
  txt(20, 500, "频率", size: 10.9pt, anchor: "west", font: hd)
  txt(530, 100, "p", size: 12.7pt, font: hd); txt(590, 115, "0", size: 7.7pt, font: hd)
  txt(540, 560, "p", size: 12.7pt, font: hd); txt(600, 575, "1", size: 7.7pt, font: hd)
  ln((565, 180), (565, 520), stroke: st(o, w))
  arr((565, 520), (565, 545), col: o, t: 10pt, scale: 0.8)
  txt(360, 350, "漂变", size: 9pt, font: hd)
  // 分布曲线
  let pts = ()
  for i in range(0, 61) {
    let x = 680 + i * 3.8
    let y = 310 - 130 * calc.exp(-calc.pow((i - 30) / 12, 2) / 2)
    pts.push((x, y))
  }
  curve(pts, stroke: st(o, w))
  ln((690, 340), (940, 340), stroke: st(o, w))
  ln((818, 330), (818, 355), stroke: st(o, w))
  txt(810, 400, "p", size: 10pt, font: hd); txt(855, 410, "0", size: 6.3pt, font: hd)
  txt(900, 210, "−", size: 9pt, font: hd)
  curve(((865, 215), (900, 205), (930, 210)), stroke: st(o, 8pt))
  txt(960, 200, "p", size: 10.9pt, font: hd); txt(1005, 212, "1", size: 6.8pt, font: hd)
  // 公式
  txt(1080, 210, "E[p", size: 12.7pt, font: hd); txt(1185, 222, "1", size: 7.3pt, font: hd); txt(1220, 210, "] = p", size: 12.7pt, font: hd); txt(1345, 222, "0", size: 7.3pt, font: hd)
  txt(1060, 420, "E[(p", size: 12.7pt, font: hd); txt(1170, 432, "1", size: 7.3pt, font: hd); txt(1210, 420, "−p", size: 12.7pt, font: hd); txt(1270, 432, "0", size: 7.3pt, font: hd); txt(1310, 420, ")", size: 12.7pt, font: hd)
  txt(1350, 390, "2", size: 7.3pt, font: hd)
  txt(1385, 420, "] = c ·", size: 12.2pt, font: hd)
  txt(1510, 400, "T", size: 10.9pt, font: hd)
  ln((1500, 445), (1555, 445), stroke: st(o, 6pt))
  txt(1490, 500, "2N", size: 10.4pt, font: hd)
})
