// 图 2.20 —— 合并过程的随机结果：A–D 拓扑不同、合并时间不同
// 原图 2634×1037，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2634
#let H = 1037
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e0403a")
  let o = rgb("#333333")
  let leaf(x, y) = circle(x, y, 14, stroke: st(rd, 4pt))
  // 面板 A：4 叶，两个浅合并 + 深合并
  txt(50, 100, "A", size: 12.7pt)
  let A = (120, 200, 280, 360)
  for x in A { leaf(x, 900) }
  ln((120, 886), (120, 760), stroke: st(rd, 4pt)); ln((200, 886), (200, 760), stroke: st(rd, 4pt)); ln((120, 760), (200, 760), stroke: st(rd, 4pt))
  ln((160, 760), (160, 260), stroke: st(rd, 4pt))
  ln((280, 886), (280, 700), stroke: st(rd, 4pt)); ln((360, 886), (360, 700), stroke: st(rd, 4pt)); ln((280, 700), (360, 700), stroke: st(rd, 4pt))
  ln((320, 700), (320, 260), stroke: st(rd, 4pt))
  ln((160, 260), (320, 260), stroke: st(rd, 4pt)); ln((240, 260), (240, 220), stroke: st(rd, 4pt))
  // 面板 B：不同拓扑（左侧阶梯，右侧叶）
  txt(700, 100, "B", size: 12.7pt)
  let bx = 760
  for x in (bx, bx + 110, bx + 220, bx + 330) { leaf(x, 900) }
  ln((bx, 886), (bx, 820), stroke: st(rd, 4pt)); ln((bx + 110, 886), (bx + 110, 820), stroke: st(rd, 4pt)); ln((bx, 820), (bx + 110, 820), stroke: st(rd, 4pt))
  ln((bx + 55, 820), (bx + 55, 640), stroke: st(rd, 4pt)); ln((bx + 55, 640), (bx + 220, 640), stroke: st(rd, 4pt))
  ln((bx + 220, 886), (bx + 220, 640), stroke: st(rd, 4pt))
  ln((bx + 137, 640), (bx + 137, 280), stroke: st(rd, 4pt))
  ln((bx + 330, 886), (bx + 330, 280), stroke: st(rd, 4pt))
  ln((bx + 137, 280), (bx + 330, 280), stroke: st(rd, 4pt)); ln((bx + 233, 280), (bx + 233, 240), stroke: st(rd, 4pt))
  // 面板 C：短深树
  txt(1360, 100, "C", size: 12.7pt)
  let cx = 1420
  for x in (cx, cx + 100, cx + 200, cx + 300) { leaf(x, 900) }
  ln((cx, 886), (cx, 790), stroke: st(rd, 4pt)); ln((cx + 100, 886), (cx + 100, 790), stroke: st(rd, 4pt)); ln((cx, 790), (cx + 100, 790), stroke: st(rd, 4pt))
  ln((cx + 50, 790), (cx + 50, 560), stroke: st(rd, 4pt)); ln((cx + 50, 560), (cx + 200, 560), stroke: st(rd, 4pt))
  ln((cx + 200, 886), (cx + 200, 560), stroke: st(rd, 4pt))
  ln((cx + 125, 560), (cx + 125, 270), stroke: st(rd, 4pt)); ln((cx + 300, 886), (cx + 300, 270), stroke: st(rd, 4pt))
  ln((cx + 125, 270), (cx + 300, 270), stroke: st(rd, 4pt)); ln((cx + 212, 270), (cx + 212, 230), stroke: st(rd, 4pt))
  // 面板 D：非常深的树
  txt(1980, 100, "D", size: 12.7pt)
  let dx = 2040
  let lx = (dx, dx + 110, dx + 220, dx + 330, dx + 440, dx + 550)
  for x in lx { leaf(x, 900) }
  ln((lx.at(0), 886), (lx.at(0), 520), stroke: st(rd, 4pt)); ln((lx.at(1), 886), (lx.at(1), 520), stroke: st(rd, 4pt)); ln((lx.at(0), 520), (lx.at(1), 520), stroke: st(rd, 4pt))
  ln((lx.at(1), 520), (lx.at(2), 520), stroke: st(rd, 4pt)); ln((lx.at(2), 886), (lx.at(2), 520), stroke: st(rd, 4pt))
  ln(((lx.at(1) + lx.at(2)) / 2, 520), ((lx.at(1) + lx.at(2)) / 2, 300), stroke: st(rd, 4pt))
  ln((lx.at(3), 886), (lx.at(3), 480), stroke: st(rd, 4pt)); ln((lx.at(4), 886), (lx.at(4), 480), stroke: st(rd, 4pt)); ln((lx.at(3), 480), (lx.at(4), 480), stroke: st(rd, 4pt))
  ln(((lx.at(3) + lx.at(4)) / 2, 480), ((lx.at(3) + lx.at(4)) / 2, 300), stroke: st(rd, 4pt))
  ln((lx.at(5), 886), (lx.at(5), 300), stroke: st(rd, 4pt))
  ln((2040, 300), (lx.at(5), 300), stroke: st(rd, 4pt))
  ln((lx.at(2), 300), (lx.at(2), 170), stroke: st(rd, 4pt)); ln(((lx.at(1) + lx.at(2)) / 2, 300), ((lx.at(1) + lx.at(2)) / 2, 170), stroke: st(rd, 4pt))
  ln(((lx.at(1) + lx.at(2)) / 2, 170), ((lx.at(3) + lx.at(4)) / 2, 170), stroke: st(rd, 4pt))
  ln((lx.at(4), 300), (lx.at(4), 170), stroke: st(rd, 4pt))
  ln(((lx.at(3) + lx.at(4)) / 2, 170), (lx.at(5), 170), stroke: st(rd, 4pt)); ln((lx.at(5), 170), (lx.at(5), 100), stroke: st(rd, 4pt))
})
