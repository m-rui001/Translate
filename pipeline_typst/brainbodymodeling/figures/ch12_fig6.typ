// =============================================================
// 图 ch12_fig6 —— 放电率随时间偏差的李雅普诺夫指数与种群/细胞/投影数量关系
// 原图：ch12_fig6.jpg（685×557）
// 说明：散点/曲线按原图分布手工编码；表格数值逐格录入原图。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 685
#let H = 557
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let tri = (fill: ink)
  let marker = (end: "triangle", scale: 0.35, fill: ink)
  // 左上
  let m1 = mapf(70,15,340,240,(1.5,9.5),(-2.5,1.5))
  axes(k, 70,15,340,240,(1.5,9.5),(-2.5,1.5), xticks: (2,3,4,5,6,7,8,9), yticks: (-2.5,-2.0,-1.5,-1.0,-0.5,0,0.5,1.0,1.5), xlabel: "群体数量", ylabel: "李雅普诺夫指数", label-size: 10pt, tick-size: 8pt, ylab-pad: 50, xlab-pad: 28)
  ln((70, (m1.y)(0)), (340, (m1.y)(0)), stroke: st(ink, 0.7pt, dash: "dotted"))
  for i in range(260) {
    let pop = 2 + calc.rem(i * 1.17, 7.4)
    let y = 0.55 * calc.sin(i * 1.7) + 0.25 * calc.sin(i * 0.31)
    if calc.rem(i, 13) == 0 { y = -1.8 + 0.3 * calc.sin(i) }
    let x = (m1.x)(pop); let yy = (m1.y)(y)
    pl(((x, yy - 5),(x - 4, yy+4),(x+4, yy+4)), fill: ink, stroke: none, close: true)
  }
  // 右上
  let m2 = mapf(500,15,960,240,(0,3000),(-2.5,1.5))
  axes(k, 500,15,960,240,(0,3000),(-2.5,1.5), xticks: (0,500,1000,1500,2000,2500,3000), yticks: (-2.5,-2.0,-1.5,-1.0,-0.5,0,0.5,1.0,1.5), xlabel: "细胞总数", ylabel: "李雅普诺夫指数", label-size: 10pt, tick-size: 8pt, ylab-pad: 50, xlab-pad: 28)
  ln((500, (m2.y)(0)), (960, (m2.y)(0)), stroke: st(ink, 0.7pt, dash: "dotted"))
  for i in range(420) {
    let cell = 60 + calc.rem(i * 91.7, 2700)
    let y = 0.45 * calc.sin(i * 1.37) + 0.20 * calc.sin(i * 0.23) * calc.exp(-cell/2200)
    if i < 4 { y = -1.7 }
    let x = (m2.x)(cell); let yy = (m2.y)(y)
    pl(((x, yy - 4),(x - 3.5, yy+3.5),(x+3.5, yy+3.5)), fill: ink, stroke: none, close: true)
  }
  // 下方
  let m3 = mapf(200,295,680,525,(1.5,7.0),(-2.5,1.5))
  axes(k, 200,295,680,525,(1.5,7.0),(-2.5,1.5), xticks: (2,3,4,5,6,7), yticks: (-2.5,-2.0,-1.5,-1.0,-0.5,0,0.5,1.0,1.5), xlabel: "投射总数 (10⁴)", ylabel: "李雅普诺夫指数", label-size: 10pt, tick-size: 8pt, ylab-pad: 50, xlab-pad: 28)
  ln((200, (m3.y)(0)), (680, (m3.y)(0)), stroke: st(ink, 0.7pt, dash: "dotted"))
  for i in range(520) {
    let xproj = 1.8 + calc.rem(i * 1.13, 4.7)
    let y = 0.48 * calc.sin(i * 1.9) + 0.22 * calc.sin(i * 0.41) * calc.exp(-(xproj - 1.8)/2.2)
    if i < 5 { y = -2.0 + 0.2 * i }
    let x = (m3.x)(xproj); let yy = (m3.y)(y)
    pl(((x, yy - 4),(x - 3.5, yy+3.5),(x+3.5, yy+3.5)), fill: ink, stroke: none, close: true)
  }
})
