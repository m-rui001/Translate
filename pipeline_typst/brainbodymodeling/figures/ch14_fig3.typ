// =============================================================
// 图 ch14_fig3 —— H 反射脊髓运动回路模型跨膜电位与 12/47/82 ms 动作电位触发
// 原图：ch14_fig3.jpg（1200×740）
// 说明：散点/曲线按原图分布手工编码；表格数值逐格录入原图。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 740
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  // 坐标轴
  arr((38, 295), (1200, 295), scale: 0.7); arr((38, 730), (38, 15), scale: 0.7)
  for i in range(1, 18) { let x = 38 + i*65; ln((x, 295), (x, 285), stroke: st(ink, 1pt)) }
  for i in range(1, 11) { let y = 295 - i*55; ln((38, y), (48, y), stroke: st(ink, 1pt)) }
  // 波形（灰色）
  let xs = (40,45,48,49,50,52,54,56,60,64,70,78,88,100,115,130,148,165,180,200,220,240,265,290,310,318,325,335,350,368,385,400,418,440,460,480,490,494,498,505,515,530,550,575,600,625,650,675,700,725,750,780,810,840,870,900,930,960,1000,1050,1100,1150,1195)
  let ys = (295,295,290,230,180,78,130,120,215,285,350,485,520,530,545,530,490,430,365,345,360,420,480,505,500,460,350,250,285,370,400,420,450,480,545,555,520,475,430,350,290,310,380,420,455,470,450,430,420,425,440,470,505,530,510,455,380,320,300,295,293,293,293,293,293,293)
  let pts = ()
  for i in range(calc.min(xs.len(), ys.len())) { pts.push((k.P)(xs.at(i), ys.at(i))) }
  draw.line(..pts, stroke: st(rgb("#777777"), 1.5pt))
  // 红色箭头
  for x in (78, 312, 490) {
    ln((x, 445), (x, 340), stroke: st(rgb("#e31a1c"), 5pt))
    pl(((x - 13, 340),(x+13, 340),(x, 303)), fill: rgb("#e31a1c"), stroke: none, close: true)
  }
})
