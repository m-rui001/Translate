// 图 1.8 —— 剪接依赖内含子 5′ gt 与 3′ ag 定位信号
// 原图 1531×2988（内容集中在上部，保留原图竖版留白）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1531
#let H = 2988
#let wcm = 8.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#2b3fb5")
  let red = rgb("#c0392b")
  let m = 8.5pt
  // DNA 行
  txt(55, 85, "DNA", size: m, fill: blue, anchor: "west", weight: "bold")
  ln((55, 135), (240, 135), stroke: st(blue, 1.8pt))
  txt(20, 250, "5′–GTACAC", size: m, fill: blue, anchor: "west")
  txt(330, 250, "gt", size: m, fill: blue, anchor: "west")
  txt(500, 255, "ac···g", size: m, fill: blue, anchor: "west")
  txt(760, 250, "ag", size: m, fill: blue, anchor: "west")
  txt(900, 250, "GAC–3′", size: m, fill: blue, anchor: "west")
  // 下划线标注外显子
  ln((20, 300), (370, 300), stroke: st(blue, 1.5pt))
  ln((1120, 300), (1500, 300), stroke: st(blue, 1.5pt))
  // 内含子连接处圈注
  circle(395, 215, 72, stroke: st(red, 2.2pt))
  circle(820, 215, 72, stroke: st(red, 2.2pt))
  txt(455, 35, "内含子", size: 8pt, fill: red, anchor: "west")
  txt(570, 35, "JUNCTIONS", size: 8pt, fill: red, anchor: "west")
  ln((520, 85), (440, 145), stroke: st(red, 1.5pt))
  ln((820, 85), (820, 140), stroke: st(red, 1.5pt))
  // 剪接后 mRNA：外显子连接
  txt(45, 510, "SPLICED", size: m, fill: blue, anchor: "west", weight: "bold")
  txt(60, 590, "mRNA", size: m, fill: blue, anchor: "west", weight: "bold")
  ln((55, 640), (245, 640), stroke: st(blue, 1.8pt))
  txt(565, 465, "–GUA CAC GAC–", size: m, fill: blue, anchor: "west")
  ln((565, 530), (1380, 530), stroke: st(blue, 1.6pt))
  pl(((370, 300), (860, 465)), stroke: st(blue, 1.4pt))
  pl(((1130, 300), (1160, 465)), stroke: st(blue, 1.4pt))
  circle(1075, 468, 7, fill: blue)
  // 蛋白行
  txt(85, 800, "蛋白质", size: m, fill: ink, anchor: "west", weight: "bold")
  txt(565, 800, "–VAL–HIS–ASP–", size: m, fill: ink, anchor: "west")
  for x in (670, 940, 1210) {
    ln((x, 540), (x, 740), stroke: st(ink, 1.8pt))
  }
})
