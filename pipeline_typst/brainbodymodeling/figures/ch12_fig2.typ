// =============================================================
// 图 ch12_fig2 —— UNCuS 模拟中神经元膜电位随时间变化（去除前 100 ms 瞬态）
// 原图：ch12_fig2.jpg（910×745）
// 说明：散点/曲线按原图分布手工编码；表格数值逐格录入原图。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 910
#let H = 745
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let m = mapf(80, 35, 870, 690, (0, 120), (-80, -50))
  axes(k, 80, 35, 870, 690, (0, 120), (-80, -50), xticks: (0,20,40,60,80,100,120), yticks: (-80,-75,-70,-65,-60,-55,-50), xlabel: "时间 (ms)", ylabel: "膜电位 (mV)", label-size: 13pt, tick-size: 11pt, ylab-pad: 65, xlab-pad: 40)
  // 膜电位轨迹：基线 + 节律性尖峰
  let xs = (); let ys = ()
  for i in range(481) {
    let t = i * 0.25
    let spike = if calc.rem(t, 25) < 1.2 { -45 } else { 0 }
    let v = -68 + 2.2 * calc.sin(t * 0.42) + 0.8 * calc.sin(t * 1.7) + spike * calc.exp(-calc.rem(t, 25) / 0.35)
    xs.push(t); ys.push(v)
  }
  dline(k, m, xs, ys, col: rgb("#2f5fb3"), t: 1.1pt)
})
