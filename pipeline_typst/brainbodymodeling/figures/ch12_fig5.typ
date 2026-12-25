// =============================================================
// 图 ch12_fig5 —— 变异系数随种群数、细胞总数和总投影数的变化及指数衰减拟合
// 原图：ch12_fig5.jpg（1200×977）
// 说明：散点/曲线按原图分布手工编码；表格数值逐格录入原图。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 977
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let red = rgb("#b23a3a")
  // 左上
  let m1 = mapf(80,30,535,470,(2,9.5),(0,0.9))
  axes(k, 80,30,535,470,(2,9.5),(0,0.9), xticks: (2,3,4,5,6,7,8,9), yticks: (0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9), xlabel: "群体数量", ylabel: "变异系数", label-size: 13pt, tick-size: 10pt, ylab-pad: 55, xlab-pad: 35)
  let xs1 = (2,2.2,2.4,2.6,2.8,3,3.2,3.4,3.6,3.8,4,4.5,5,5.5,6,6.5,7,7.5,8,8.5,9)
  let base1 = (0.82,0.75,0.67,0.56,0.45,0.36,0.28,0.24,0.22,0.20,0.21,0.24,0.20,0.22,0.19,0.18,0.23,0.21,0.16,0.19,0.18)
  for rep in range(7) { for i in range(xs1.len()) {
    let yy = calc.max(0.05, base1.at(i) * (0.82 + 0.055 * rep) + 0.025 * calc.sin(i * 2.3 + rep))
    if yy < 0.88 { circle((m1.x)(xs1.at(i)), (m1.y)(yy), 1.7, fill: ink) }
  }}
  dline(k, m1, (2,2.5,3,3.5,4,5,6,7,8,9.5), (0.57,0.43,0.34,0.29,0.255,0.225,0.207,0.198,0.197,0.197), col: red, t: 1.2pt)
  // 右上
  let m2 = mapf(710,30,1165,470,(0,3000),(0,0.9))
  axes(k, 710,30,1165,470,(0,3000),(0,0.9), xticks: (0,500,1000,1500,2000,2500,3000), yticks: (0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9), xlabel: "细胞总数", ylabel: "变异系数", label-size: 13pt, tick-size: 9pt, ylab-pad: 55, xlab-pad: 35)
  let xs2 = (0,50,100,150,200,250,300,350,400,450,500,600,700,800,900,1000,1200,1400,1600,1800,2000,2300,2700)
  let base2 = (0.83,0.68,0.57,0.52,0.48,0.42,0.36,0.32,0.30,0.28,0.27,0.25,0.24,0.23,0.22,0.20,0.18,0.25,0.24,0.24,0.27,0.26,0.24)
  for rep in range(6) { for i in range(xs2.len()) {
    if xs2.at(i) > 60 and rep > 1 { continue }
    let yy = calc.max(0.10, base2.at(i) * (0.80 + 0.07 * rep) + 0.03 * calc.sin(i * 1.9 + rep))
    circle((m2.x)(xs2.at(i)), (m2.y)(yy), 1.7, fill: ink)
  }}
  dline(k, m2, (0,50,100,150,200,300,500,800,1200,2000,2700), (0.70,0.52,0.40,0.35,0.32,0.30,0.29,0.285,0.281,0.281,0.281), col: red, t: 1.2pt)
  // 左下
  let m3 = mapf(80,540,535,950,(1.5,7.0),(0,0.9))
  axes(k, 80,540,535,950,(1.5,7.0),(0,0.9), xticks: (1.5,2.0,2.5,3.0,3.5,4.0,4.5,5.0,5.5,6.0,6.5,7.0), yticks: (0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9), xlabel: "投射总数 (10⁴)", ylabel: "变异系数", label-size: 13pt, tick-size: 8.5pt, ylab-pad: 55, xlab-pad: 35)
  for i in range(85) {
    let x = 1.9 + calc.rem(i * 1.37, 4.6)
    let y = 0.12 + 0.60 * calc.exp(-(x - 1.9) / 1.4) * (0.55 + 0.45 * calc.sin(i * 2.1) * calc.sin(i * 2.1)) + 0.08 * calc.sin(i * 0.8)
    circle((m3.x)(x), (m3.y)(calc.max(0.10, calc.min(0.85, y))), 2.4, fill: ink)
  }
  dline(k, m3, (1.9,2.2,2.5,3.0,3.5,4.0,4.5,5.0,5.5,6.0,6.5), (0.76,0.62,0.49,0.36,0.32,0.295,0.275,0.26,0.255,0.25,0.25), col: red, t: 1.4pt)
  // 表格函数
  let tab1 = (("模型","ExpDec1"),("方程","y = A1·exp(−x/t1) + y0"),("拟合对象","变异系数"),("y0","0.19679 ± 0.01982"),("A1","2.60645 ± 0.84894"),("t1","1.02098 ± 0.17788"),("约化卡方","0.00973"),("R² (COD)","0.69944"),("校正 R²","0.69325"))
  let tab2 = (("模型","ExpDec1"),("方程","y = A1·exp(−x/t1) + y0"),("拟合对象","变异系数"),("y0","0.28174 ± 0.01862"),("A1","0.87438 ± 0.19316"),("t1","29.88818 ± 6.69104"),("约化卡方","0.0171"),("R² (COD)","0.47216"),("校正 R²","0.46128"))
  for (ox, oy, tw, th, tb) in ((600,10,640,245,tab1),(680,525,500,430,tab2)) {
    let rh = th / 9.0
    rect(ox, oy, ox+tw, oy+th, fill: white, stroke: st(ink, 0.9pt))
    for i in range(1,9) { ln((ox, oy+i*rh), (ox+tw, oy+i*rh), stroke: st(ink, 0.6pt)) }
    ln((ox+tw*0.33, oy), (ox+tw*0.33, oy+th), stroke: st(ink, 0.7pt))
    ln((ox+tw*0.48, oy+rh), (ox+tw*0.48, oy+th), stroke: st(ink, 0.6pt))
    for i in range(9) {
      let (a,b) = tb.at(i)
      let yy = oy + i*rh + rh/2
      let wt = if i == 0 { "bold" } else { "regular" }
      txt(ox+8, yy, a, size: 9pt, anchor: "west")
      txt(ox+tw*0.58, yy, b, size: 8.5pt, weight: wt)
    }
  }
})
