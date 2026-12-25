// =====================================================================
// 图 6.2 —— 机器执行轨迹的逐指令验证（从起始配置到最终输出）
// 原图：figures/fig6.2.png（576×444）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 576
#let H = 444
#let k = kit(W, H, wcm: 11.5)
#let (P, rect, circle, ln, pl, txt) = (k.P, k.rect, k.circle, k.ln, k.pl, k.txt)

#set page(width: 11.5cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans", "Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lw = st(ink, 0.9pt)
  // 顶部三个黑点（省略号）
  circle(280, 35, 8, fill: ink, stroke: none)
  circle(280, 53, 8, fill: ink, stroke: none)
  circle(280, 71, 8, fill: ink, stroke: none)
  // 黑块箭头（向上）
  let blockarrow(y0, y1) = {
    pl(((272, y1), (272, y0 + 22), (242, y0 + 22), (290, y0), (338, y0 + 22), (308, y0 + 22), (308, y1)),
      fill: ink, stroke: none, close: true)
  }
  blockarrow(100, 145)
  rect(80, 125, 535, 165, fill: white, stroke: lw)
  txt(307, 145, [执行单条机器指令的简单电路], size: 10.5pt)

  blockarrow(180, 225)
  // 轨迹状态行（8 个圆）
  rect(10, 190, 568, 247, stroke: lw)
  for i in range(8) { circle(38 + i * 72.5, 218, 27, fill: white, stroke: st(ink, 0.7pt)) }

  blockarrow(258, 295)
  rect(80, 275, 535, 315, fill: white, stroke: lw)
  txt(307, 295, [执行单条机器指令的简单电路], size: 10.5pt)

  blockarrow(320, 360)
  rect(10, 345, 568, 402, stroke: lw)
  for i in range(8) { circle(38 + i * 72.5, 373, 27, fill: white, stroke: st(ink, 0.7pt)) }

  txt(288, 424, [起始配置], size: 10.5pt)
})
