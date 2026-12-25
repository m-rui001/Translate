// =============================================================
// 图 ch04_fig1 —— TTFields 疗法：便携发生器、换能器、患者佩戴与电极阵列
// 原图：ch04_fig1.jpg（1200×513）
// 说明：示意图按原图像素量取，曲线/柱高按原图读数手工近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 513
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.4pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  // 面板 A：袋、发生器、换能器
  txt(15, 32, "A", size: 17.7pt, weight: "bold")
  txt(160, 120, "挎包", size: 20.4pt, weight: "bold")
  // 灰色袋子
  pl(((265,220),(430,150),(520,145),(560,170),(590,260),(565,460),(300,460),(270,260)), fill: rgb("#666666"), stroke: st(ink, 1pt), close: true)
  pl(((430,150),(455,290),(520,340),(565,460),(300,460),(360,330),(400,210)), fill: rgb("#777777"), stroke: st(ink, 0.8pt), close: true)
  txt(20, 300, "发生器", size: 19.0pt)
  // 发生器（深灰盒）
  pl(((20,415),(150,385),(210,395),(205,455),(160,480),(35,460)), fill: rgb("#444444"), stroke: st(ink, 1pt), close: true)
  txt(185, 390, "换能器阵列", size: 19.0pt)
  // 换能器陶瓷片组
  for i in range(5) { pl(((300+i*28,450),(345+i*28,425),(380+i*28,455),(340+i*28,490)), fill: rgb("#c8a06a"), stroke: st(rgb("#7a5a30"), 1pt), close: true) }
  // 面板 B：佩戴发生器的患者（照片的矢量示意）
  txt(360, 40, "B", size: 17.7pt, weight: "bold")
  rect(370, 70, 650, 513, fill: rgb("#e8eef7"), stroke: none)
  // 患者头部
  ell(k, 500, 190, 70, 88, fill: rgb("#e9bfa3"), stroke: st(ink, 0.8pt))
  pl(((450,130),(500,95),(550,120),(560,180),(535,160),(500,140),(465,160)), fill: rgb("#f0d58c"), stroke: st(ink, 0.6pt), close: true)
  // 肩部与衣服
  pl(((420,300),(480,245),(530,245),(625,300),(635,513),(390,513)), fill: rgb("#5b7db1"), stroke: none, close: true)
  // 斜挎带与袋子
  pl(((430,270),(545,410),(575,460),(500,500),(465,395),(405,310)), fill: rgb("#444444"), stroke: none, close: true)
  // 面板 C、D：头部电极阵列示意
  for (px, py, lab, back) in ((700, 20, "C", false), (700, 285, "D", true)) {
    rect(px, py, 1190, py+215, fill: rgb("#dfe8f0"), stroke: st(ink, 0.5pt), radius: 10pt)
    ell(k, px+200, py+115, 112, 102, fill: rgb("#d0d0d0"), stroke: st(ink, 0.8pt))
    if back { ell(k, px+200, py+110, 82, 94, fill: rgb("#d98f8f"), stroke: st(rgb("#a33"), 1pt)) } else { ell(k, px+180, py+100, 85, 88, fill: rgb("#d98f8f"), stroke: st(rgb("#a33"), 1pt)) }
    // 换能器条带
    for j in range(4) { rect(px+95+j*55, py+25, px+112+j*55, py+115, fill: rgb("#f2d16b"), stroke: st(ink, 0.7pt), radius: 4pt) }
    txt(px+25, py+30, lab, size: 16.3pt, weight: "bold")
  }
})
