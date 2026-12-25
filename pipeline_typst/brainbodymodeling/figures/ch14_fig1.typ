// =============================================================
// 图 ch14_fig1 —— 1990—2018 年网络神经科学年度论文数量
// 原图：ch14_fig1.jpg（1200×430）
// 说明：散点/曲线按原图分布手工编码；表格数值逐格录入原图。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 513
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let m = mapf(55, 18, 1185, 395, (1990, 2018), (0, 3000))
  axes(k, 55, 18, 1185, 395, (1989.5, 2018.5), (0, 3000), xticks: (), yticks: (0,500,1000,1500,2000,2500,3000), ylabel: "发表文献数", label-size: 13pt, tick-size: 12pt, ylab-pad: 90)
  let vals = (20,25,35,50,45,45,50,50,55,75,125,125,145,180,185,195,205,255,320,360,390,430,500,620,720,860,1580,1990,2220,2540,2920)
  for i in range(29) {
    let yr = 1990 + i
    let xx = (m.x)(yr)
    rect(xx - 10, (m.y)(vals.at(i)), xx+10, (m.y)(0), fill: ink, stroke: none)
    txt(xx, 420, str(yr), size: 9pt, angle: -90deg)
  }
  txt(620, 497, "发表年份", size: 13pt)
})
