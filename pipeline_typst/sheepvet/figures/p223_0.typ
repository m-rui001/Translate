// =====================================================================
// p223_0 —— 不同放牧密度（High SR / Low SR）下母羊产奶量随周龄变化
// 原图：p223_0.jpg（942×622）
// 内容：横轴 Weeks 0–10，纵轴 Milk production (kg/week) 0–10；
//       黑实线 Low SR（先升至 8.1 峰值后下降至约 2）；
//       黄绿虚线 High SR（由 6 降至约 1）；底部图例。
// 说明：坐标按原图像素量取（x 周 0→105，每 1 周 75px；y 0→420，每 1 单位 33.2px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 942
#let H = 622
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

#let c-green = rgb("#8f9a1a")

// 像素换算：周 0→105，每 1 周 75px；产量 0→420，每 1 为 33.2px
#let X(w) = 105 + w * 75
#let Y(v) = 420 - v * 33.2

#let low = ((1, 7.4), (1.5, 8.2), (2, 8.8), (2.3, 8.9), (2.7, 8.5), (3.2, 7.5), (3.8, 6.8), (4.3, 6.3), (4.7, 5.3), (5.1, 4.6), (5.5, 4.4), (5.9, 4.6), (6.3, 4.9), (6.8, 4.9), (7.2, 4.3), (7.7, 3.6), (8.2, 2.9), (8.7, 2.3), (9.2, 2.0), (9.8, 1.95), (10.2, 1.95))
#let high = ((1, 5.9), (1.5, 5.7), (2, 5.4), (2.5, 5.0), (3, 3.8), (3.5, 3.2), (4, 3.0), (4.5, 2.6), (5, 2.0), (5.5, 1.6), (6, 1.4), (6.5, 1.2), (7, 1.1), (8, 1.0), (9, 0.95), (10, 0.9))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(P(105, 420), P(870, 420), stroke: st(rgb("#aaaaaa"), 0.8pt))
  draw.line(P(105, 420), P(105, 88), stroke: st(rgb("#aaaaaa"), 0.8pt))
  // x 刻度 0–10
  for i in range(0, 11) {
    let x = X(i)
    draw.line(P(x, 420), P(x, 427), stroke: st(rgb("#aaaaaa"), 0.8pt))
    txt(x, 442, str(i), size: 8pt)
  }
  // y 刻度 0–10 每 2
  for i in range(0, 6) {
    let v = i * 2
    let y = Y(v)
    draw.line(P(98, y), P(105, y), stroke: st(rgb("#aaaaaa"), 0.8pt))
    if v > 0 { txt(92, y, str(v), size: 8pt, anchor: "east") }
  }
  txt(87, 420, [0], size: 8pt, anchor: "east")
  txt(485, 468, [周], size: 9pt, weight: "bold")
  txt(40, 250, [产奶量（kg/周）], size: 9pt, weight: "bold", angle: -90deg)

  // 两条曲线
  pl(high.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-green, 2pt, dash: (array: (4pt, 2.6pt))))
  pl(low.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#222222"), 2.2pt))

  // 图例
  draw.line(P(340, 560), P(390, 560), stroke: st(c-green, 2pt, dash: (array: (4pt, 2.6pt))))
  txt(398, 560, [高放牧率], size: 8pt, anchor: "west")
  draw.line(P(480, 560), P(530, 560), stroke: st(rgb("#222222"), 2.2pt))
  txt(538, 560, [低放牧率], size: 8pt, anchor: "west")
})
