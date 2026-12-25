// 图 2.44 —— 两个样本的 ARG：无重组（4N 合并）与有重组（R1/L2 分开合并）
// 原图 3117×1319，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3117
#let H = 1319
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e04a3a")
  let bl = rgb("#3050d8")
  let o = rgb("#222222")
  let h = 17pt
  txt(40, 80, "A. NO RECOMBINATION", size: h, anchor: "west")
  txt(1320, 80, "B. WITH RECOMBINATION", size: h, anchor: "west")
  // A
  ln((460, 250), (460, 1120), stroke: st(o, 4pt))
  ln((760, 250), (760, 1120), stroke: st(o, 4pt))
  ln((460, 250), (760, 250), stroke: st(o, 4pt)); ln((600, 250), (600, 200), stroke: st(o, 4pt))
  ln((590, 200), (630, 240), stroke: st(o, 4pt)); ln((610, 200), (650, 240), stroke: st(o, 4pt))
  txt(560, 190, "MRCA", size: 15pt, anchor: "east")
  txt(560, 220, "→", size: 15pt, anchor: "east")
  circle(600, 160, 12, fill: rd)
  circle(720, 160, 12, fill: bl)
  ln((600, 160), (640, 160), stroke: st(o, 4pt))
  txt(520, 150, "L₁, L₂", size: 15pt, fill: rd, anchor: "east")
  txt(740, 150, "R₁, R₂", size: 15pt, fill: bl, anchor: "west")
  // 叶
  circle(360, 1140, 14, fill: rd); circle(430, 1140, 14, fill: bl)
  ln((360, 1126), (360, 1010), stroke: st(o, 4pt)); ln((430, 1126), (430, 1010), stroke: st(o, 4pt))
  ln((360, 1010), (430, 1010), stroke: st(o, 4pt)); ln((400, 1010), (400, 1120), stroke: st(o, 4pt))
  txt(350, 1190, "L₁", size: 15pt, fill: rd); txt(430, 1190, "R₁", size: 15pt, fill: bl)
  circle(760, 1140, 14, fill: rd); circle(830, 1140, 14, fill: bl)
  ln((760, 1126), (760, 1010), stroke: st(o, 4pt)); ln((830, 1126), (830, 1010), stroke: st(o, 4pt))
  ln((760, 1010), (830, 1010), stroke: st(o, 4pt)); ln((800, 1010), (800, 1120), stroke: st(o, 4pt))
  txt(740, 1190, "L₂", size: 15pt, fill: rd); txt(820, 1190, "R₂", size: 15pt, fill: bl)
  // B
  let bx = 1300
  ln((bx, 400), (bx, 890), stroke: st(o, 4pt))
  ln((bx, 400), (bx + 520, 400), stroke: st(o, 4pt)); ln((bx + 520, 400), (bx + 520, 650), stroke: st(o, 4pt))
  ln((bx + 520, 650), (bx + 280, 650), stroke: st(o, 4pt)); ln((bx + 280, 650), (bx + 280, 890), stroke: st(o, 4pt))
  ln((bx + 520, 650), (bx + 420, 650), stroke: st(o, 4pt)); ln((bx + 420, 650), (bx + 420, 780), stroke: st(o, 4pt))
  ln((bx + 420, 780), (bx + 520, 780), stroke: st(o, 4pt)); ln((bx + 520, 780), (bx + 520, 1040), stroke: st(o, 4pt))
  // 重组连接
  ln((bx, 720), (bx + 280, 720), stroke: st(o, 4pt))
  ln((bx + 520, 720), (bx + 280, 720), stroke: st(o, 4pt))
  ln((bx, 400), (bx, 380), stroke: st(o, 4pt))
  // 顶端 MRCA 节点
  ln((bx + 140, 400), (bx + 140, 340), stroke: st(o, 4pt)); ln((bx + 140, 340), (bx + 420, 340), stroke: st(o, 4pt)); ln((bx + 420, 340), (bx + 420, 640), stroke: st(o, 4pt))
  circle(bx + 140, 330, 11, fill: rd); circle(bx + 300, 330, 11, fill: bl)
  ln((bx + 140, 330), (bx + 260, 330), stroke: st(o, 4pt))
  txt(bx + 90, 300, "L₁, L₂", size: 15pt, fill: rd, anchor: "east")
  txt(bx + 330, 300, "R₁, R₂", size: 15pt, fill: bl, anchor: "west")
  // 中间突变
  circle(bx + 280, 460, 11, fill: rd); txt(bx + 230, 460, "L₂", size: 15pt, fill: rd, anchor: "east")
  circle(bx + 520, 470, 11, fill: bl); txt(bx + 560, 470, "R₁, R₂", size: 15pt, fill: bl, anchor: "west")
  circle(bx + 120, 790, 11, fill: rd); txt(bx + 100, 790, "L₁", size: 15pt, fill: rd, anchor: "east")
  circle(bx + 520, 810, 11, fill: bl); txt(bx + 470, 810, "R₁", size: 15pt, fill: bl, anchor: "east")
  // 标签
  txt(1130, 200, "MRCA", size: 15pt, anchor: "east"); txt(1120, 240, "(LEFT)", size: 15pt, anchor: "east")
  arr((1150, 230), (1250, 230), col: o, t: 4pt, scale: 0.8)
  txt(2150, 500, "MRCA", size: 15pt, anchor: "west"); txt(2150, 550, "(RIGHT)", size: 15pt, anchor: "west")
  arr((2130, 530), (1950, 520), col: o, t: 4pt, scale: 0.8)
  txt(1080, 790, "重组", size: 15pt, anchor: "east")
  arr((1150, 790), (1260, 740), col: o, t: 4pt, scale: 0.8)
  // 叶
  let leaves = ((bx + 60, "L₁", rd), (bx + 130, "R₁", bl), (bx + 390, "L₂", rd), (bx + 460, "R₂", bl))
  for (x, lab, col) in leaves {
    circle(x, 1140, 12, fill: col)
    ln((x, 1128), (x, 1100), stroke: st(o, 4pt))
    txt(x, 1190, lab, size: 15pt, fill: col)
  }
})
