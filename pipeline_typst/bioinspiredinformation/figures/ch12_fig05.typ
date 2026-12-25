// =====================================================================
//  图 ch12_fig05 —— 听神经纤维放电率直方图（Firing Rate vs Time）
//  0–450 ms 强放电（约 200–400 spikes/s），随后静息约 150 ms，
//  650–1150 ms 仅约 20 spikes/s 的弱自发活动
//  原图：figures/ch12_fig05.png（590×541）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(590, 541, wcm: 11.0)
#let (P, ln, pl, txt, u) = (kit.P, kit.ln, kit.pl, kit.txt, kit.u)
#set page(width: 11.0cm, height: 541 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(590, 541), fill: white, stroke: none)

  // 绘图区
  let x0 = 130
  let x1 = 588
  let y0 = 20
  let y1 = 498
  // 虚线网格（y = 0,200,400,600,800,1000；x = 0,200,400,600,800,1000 ms）
  for v in (200, 400, 600, 800, 1000) {
    let y = y1 - v / 1000 * (y1 - y0)
    draw.line(P(x0, y), P(x1, y), stroke: st(ink, 0.7pt, dash: (3pt, 3pt)))
    txt(x0 - 10, y, [#v], size: 9pt, anchor: "east")
  }
  for t in (200, 400, 600, 800, 1000) {
    let x = x0 + t / 1100 * (x1 - x0)
    draw.line(P(x, y0), P(x, y1), stroke: st(ink, 0.7pt, dash: (3pt, 3pt)))
  }
  // 轴线
  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 1.2pt))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 1.2pt))
  txt(x0 - 8, y1 + 6, [0], size: 10pt, anchor: "east")
  txt(x0 + 1010 / 1100 * (x1 - x0), y1 + 24, [1000], size: 10pt)
  txt(380, 532, [时间（ms）], size: 13pt)
  txt(28, 260, [发放率（脉冲/秒）], size: 13pt, angle: 90deg)

  // 由确定性伪随机数生成密集放电竖线
  let rf(k) = calc.rem((k + 1) * 1103515245 + 12345, 2147483647) / 2147483647
  // 0–455 ms 强放电
  for i in range(180) {
    let t = i / 180 * 455
    let x = x0 + t / 1100 * (x1 - x0)
    let base = 330 * calc.exp(-t / 160) + 210 + 60 * (rf(i) - 0.5)
    let y = y1 - base / 1000 * (y1 - y0)
    draw.line(P(x, y1), P(x, y), stroke: st(ink, 1.6pt))
  }
  // 455–640 ms 静息（几乎为零）
  // 640–1150 ms 弱自发活动
  for i in range(80) {
    let t = 640 + i / 80 * 460
    if t > 1100 { t = 1100 }
    let x = x0 + t / 1100 * (x1 - x0)
    let base = 18 + 16 * rf(i + 300)
    let y = y1 - base / 1000 * (y1 - y0)
    draw.line(P(x, y1), P(x, y), stroke: st(ink, 1.4pt))
  }
})