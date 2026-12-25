// 图 2.35 —— 合并模拟数据结构与算法伪代码（A. 节点结构 B. 构建随机树 C. 添加突变）
// 原图 797×1568，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 797
#let H = 1568
#let wcm = 8.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#3050d8")
  let rd = rgb("#e04a3a")
  let o = rgb("#333333")
  let h = 6.6pt
  // A
  txt(10, 40, "A. DATA STRUCTURE", size: h, anchor: "west")
  txt(360, 135, "PARENT", size: h)
  arr((360, 230), (360, 160), col: o, t: 2pt, scale: 0.5)
  txt(340, 320, "NODE", size: 7.7pt, fill: bl)
  pl(((470, 260), (490, 270), (490, 400), (470, 410)), stroke: st(o, 2pt))
  txt(510, 310, "时间", size: 6.1pt, anchor: "west")
  txt(510, 385, "突变", size: 6.1pt, anchor: "west")
  arr((340, 350), (190, 470), col: o, t: 2pt, scale: 0.5)
  arr((380, 350), (530, 470), col: o, t: 2pt, scale: 0.5)
  txt(190, 520, "CHILD 1", size: 6.1pt)
  txt(460, 520, "CHILD 2", size: 6.1pt)
  // B
  txt(10, 640, "B. BUILD RANDOM TREE", size: h, anchor: "west")
  txt(30, 735, "ACTIVE", size: h, anchor: "west")
  txt(40, 790, "LINEAGES", size: h, anchor: "west")
  // 三列活性谱系
  for x in (230, 305, 380) {
    ln((x, 660), (x, 870), stroke: st(rd, 2pt), mark: (end: "stealth", scale: 0.5, fill: rd))
  }
  circle(230, 880, 6, stroke: st(rd, 2pt))
  circle(305, 880, 6, stroke: st(rd, 2pt))
  circle(380, 880, 6, stroke: st(rd, 2pt))
  // 合并
  ln((470, 880), (470, 760), stroke: st(rd, 2pt)); ln((560, 880), (560, 760), stroke: st(rd, 2pt))
  ln((470, 760), (470, 680), stroke: st(rd, 2pt)); ln((470, 760), (510, 760), stroke: st(rd, 2pt)); ln((510, 760), (510, 680), stroke: st(rd, 2pt))
  ln((560, 760), (470, 720), stroke: st(rd, 2pt))
  circle(510, 700, 6, stroke: st(rd, 2pt)); ln((510, 694), (510, 675), stroke: st(rd, 2pt))
  circle(470, 880, 6, stroke: st(rd, 2pt)); circle(560, 880, 6, stroke: st(rd, 2pt))
  arr((600, 760), (570, 730), col: o, t: 1.4pt, scale: 0.4)
  txt(610, 690, "MERGE", size: 6.1pt, anchor: "west")
  txt(690, 730, "+", size: 6.1pt, anchor: "west")
  txt(640, 790, "DRAW", size: 6.1pt, anchor: "west")
  txt(640, 830, "新", size: 6.1pt, anchor: "west")
  txt(640, 870, "时间", size: 6.1pt, anchor: "west")
  // C
  txt(10, 960, "C. ADD MUTATIONS, DROP THROUGH", size: h, anchor: "west")
  txt(360, 1030, "TREE", size: h, anchor: "west")
  txt(130, 1090, "ADD", size: h, anchor: "west")
  txt(80, 1140, "突变", size: h, anchor: "west")
  curve(((330, 1110), (360, 1090), (420, 1090), (450, 1110)), stroke: st(o, 2pt), mark: (end: "stealth", scale: 0.4, fill: o))
  // 树
  ln((400, 1120), (400, 1260), stroke: st(rd, 2pt))
  ln((430, 1150), (400, 1120), stroke: st(rd, 2pt))
  circle(400, 1110, 6, stroke: st(rd, 2pt))
  circle(410, 1140, 5, fill: bl)
  circle(380, 1180, 5, fill: bl)
  ln((360, 1260), (380, 1180), stroke: st(rd, 2pt))
  ln((380, 1180), (320, 1300), stroke: st(rd, 2pt), mark: (end: "stealth", scale: 0.6, fill: rd))
  ln((380, 1180), (450, 1300), stroke: st(rd, 2pt), mark: (end: "stealth", scale: 0.6, fill: rd))
  circle(380, 1180, 5, fill: white, stroke: st(rd, 2pt))
  arr((490, 1190), (490, 1280), col: o, t: 1.6pt, scale: 0.5)
  txt(500, 1210, "INHERITED", size: 6.1pt, anchor: "west")
  txt(510, 1260, "DOWNWARD", size: 6.1pt, anchor: "west")
  txt(540, 1310, "IN TREE", size: 6.1pt, anchor: "west")
})
