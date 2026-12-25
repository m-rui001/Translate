// =============================================================
// 图 ch11_fig2 —— 新皮质锥体神经元形态及轴突内微偶极子链示意
// 原图：ch11_fig2.jpg（1200×379）
// 说明：散点/曲线按原图分布手工编码；表格数值逐格录入原图。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 379
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let teal = rgb("#2b8c8c"); let blue = rgb("#3f7fbf")
  // (a) 锥体神经元
  txt(12, 34, "a", size: 24pt, weight: "bold")
  ell(k, 145, 165, 26, 40, fill: rgb("#cfe3e3"), stroke: st(teal, 1.2pt))
  // 顶树突与分支
  for i in range(18) {
    let ph = i * 0.83 + 0.4
    let pts = ()
    let y0 = 250 + 45 * calc.cos(ph)
    for j in range(14) {
      let t = j / 13.0
      let x = 145 + (i - 8.5) * 35 * t + 22 * calc.sin(6 * t + ph)
      let y = y0 - 215 * t * (0.55 + 0.25 * calc.sin(ph * 0.7))
      pts.push((k.P)(x + 40 * t * calc.cos(ph), y))
    }
    draw.line(..pts, stroke: st(if calc.rem(i, 3) == 0 { blue } else { teal }, 0.8pt))
  }
  // 基树突
  for i in range(12) {
    let ph = i * 0.9 + 1.7
    draw.catmull((k.P)(145, 195), (k.P)(145 + 95 * calc.cos(ph), 260 + 60 * calc.sin(ph)), (k.P)(145 + 140 * calc.cos(ph), 335 + 50 * calc.sin(ph)), stroke: st(teal, 0.8pt))
  }
  // 轴突
  draw.catmull((k.P)(145, 198), (k.P)(130, 260), (k.P)(128, 355), stroke: st(teal, 1.2pt))
  // (b) 一串电流源/汇（空心圆）
  txt(360, 50, "b", size: 24pt, weight: "bold")
  for i in range(29) {
    let x = 380 + i * 28
    let y = 175 + i * 1.2
    circle(x, y, 6, fill: if i == 14 { rgb("#d62728") } else { white }, stroke: st(ink, 0.9pt))
  }
  draw.catmull((k.P)(360, 160), (k.P)(700, 190), (k.P)(1180, 215), stroke: st(rgb("#666666"), 1.0pt))
  txt(600, 290, "沿轴突的微电流源与汇", size: 11pt)
})
