// =============================================================
// 图 ch03_fig3 —— 间歇运行期间最重要传感器的温度变化
// 原图：ch03_fig3.jpg（800×679）
// 说明：示意图按原图像素量取，曲线/柱高按原图读数手工近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 800
#let H = 679
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let m = mapf(80, 35, 765, 605, (0, 220), (37, 43))
  axes(k, 80, 35, 765, 605, (0, 220), (37, 43), xticks: (0,20,40,60,80,100,120,140,160,180,200), yticks: (37,38,39,40,41,42,43), xlabel: "时间 (s)", ylabel: "温度 (°C)", label-size: 13pt, tick-size: 11pt, ylab-pad: 65, xlab-pad: 40)
  let th = (m.y)(40.4)
  ln((80, th), (765, th), stroke: st(ink, 1pt, dash: "dashed"))
  // 四条配置曲线（加热到阈值后冷却，再开启）
  let cs = (rgb("#1f77b4"), rgb("#ff7f0e"), rgb("#2ca02c"), rgb("#d62728"))
  let periods = (55, 66, 78, 90)
  for kk in range(4) {
    let x = 0; let ys = (); let xs = ()
    while x < 220 {
      let t0 = x
      for j in range(10) { let t = t0 + j * periods.at(kk) / 5.0; xs.push(t); ys.push(37.2 + 3.1 * (j/5.0) + 0.15*kk) }
      for j in range(6) { let t = t0 + periods.at(kk) + j * 2.0; xs.push(t); ys.push(40.4 - 1.5 * (j/5.0) - 0.1*kk) }
      x += periods.at(kk)
    }
    // 取有效范围
    let xv = (); let yv = ()
    for j in range(xs.len()) { if xs.at(j) <= 220 { xv.push(xs.at(j)); yv.push(ys.at(j)) } }
    dline(k, m, xv, yv, col: cs.at(kk), t: 1.3pt)
  }
})
