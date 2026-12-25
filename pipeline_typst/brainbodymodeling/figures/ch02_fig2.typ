// =============================================================
// 图 ch02_fig2 —— TTFields 频率与场强对多种癌细胞增殖的影响
// 原图：ch02_fig2.jpg（1200×600）
// 说明：数值曲线按原图像素位置手工量取；坐标轴/刻度/图例逐项还原。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 600
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.4pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let mkC = (mark: (end: "circle", scale: 0.55, fill: ink))
  // 左图
  let ml = mapf(95, 35, 570, 525, (0, 500), (0, 120))
  axes(k, 95, 35, 570, 525, (0, 500), (0, 120), xticks: (0,100,200,300,400,500), yticks: (0,20,40,60,80,100,120), xlabel: "频率 (kHz)", ylabel: "相对细胞数（占对照的 %）", label-size: 7.5pt, tick-size: 6.5pt, ylab-pad: 80, xlab-pad: 40)
  // B16F1 圆点
  dline(k, ml, (0,50,100,150,200,300,500), (100,100,52,75,63,100,100), col: ink, t: 1.2pt, mark: 5pt)
  // MDA-MB - 231 方块
  let pl1 = ((50,100),(100,85),(150,74),(200,85),(300,96),(500,100))
  // U87 三角
  dline(k, ml, (50,100,150,200,300,500), (100,87,72,70,85,100), col: ink, t: 1.0pt, dash: "dashed")
  // 右图
  let mr = mapf(730, 35, 1150, 525, (0, 3.0), (0, 120))
  axes(k, 730, 35, 1150, 525, (0, 3.0), (0, 120), xticks: (0,1,2,3), yticks: (0,20,40,60,80,100,120), xlabel: "TTFields 场强 (V/cm)", ylabel: "相对细胞数（占对照的 %）", label-size: 7.5pt, tick-size: 6.5pt, ylab-pad: 80, xlab-pad: 40)
  // 三条不同细胞系的下降曲线
  dline(k, mr, (0,0.6,1.0,1.2,1.4,1.7,2.0,2.2,2.6), (100,100,82,67,46,27,10,8,15), col: ink, t: 1.2pt, mark: 5pt)
  dline(k, mr, (0,0.6,1.1,1.4,1.7,2.0,2.3,2.6), (100,89,80,76,62,47,20,16), col: ink, t: 1.1pt, mark: 4.5pt)
  dline(k, mr, (0,0.6,1.0,1.2,1.6,2.0,2.2,2.5,3.0), (100,98,90,88,80,76,63,50,26), col: ink, t: 1.1pt, mark: 4pt)
})
