// =====================================================================
// p143_0 —— 牧草干物质消化率（DMD）与采食量/毛产量关系示意
// 原图：p143_0.jpg（657×390）
// 内容：横轴 ME 供给（0–2500，每 500 一格），纵轴（0–12，每 2 一格）；
//       三条上升曲线：60% DMD（灰）、50% DMD（橙）、40% DMD（蓝）。
// 说明：坐标按原图像素量取（原点 (50,300)，x 500 → 115，y 每单位 22.5px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 657
#let H = 390
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let c-gray = rgb("#9a9a9a")
#let c-orange = rgb("#d08020")
#let c-blue = rgb("#2f78c0")

// 像素换算：x 0 → 50，500 → 115（每单位 0.13px）；y 0 → 300，每单位 22.5px
#let X(v) = 50 + v * 0.13
#let Y(v) = 300 - v * 22.5

// 三条曲线的数据点（x, y）
#let d60 = ((500, 2.8), (1000, 7.0), (1500, 8.8), (2000, 9.8))
#let d50 = ((500, 1.8), (1000, 4.6), (1500, 6.2), (2000, 7.0))
#let d40 = ((500, 0.8), (1000, 2.2), (1500, 3.1), (2000, 4.0))

#let pts(l) = l.map(p => (X(p.at(0)), Y(p.at(1))))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(50, 300), P(650, 300), stroke: st(rgb("#666666"), 0.8pt))
  draw.line(P(50, 300), P(50, 28), stroke: st(rgb("#666666"), 0.8pt))
  // x 刻度：0, 500, …, 2500
  for i in range(0, 6) {
    let v = i * 500
    let x = X(v)
    draw.line(P(x, 300), P(x, 307), stroke: st(rgb("#666666"), 0.8pt))
    txt(x, 322, if v == 0 {[0]} else {str(v)}, size: 8.5pt)
  }
  // y 刻度 0–12 每 2
  for i in range(0, 7) {
    let v = i * 2
    let y = Y(v)
    draw.line(P(43, y), P(50, y), stroke: st(rgb("#666666"), 0.8pt))
    if v == 0 { txt(38, y, [0], size: 8.5pt, anchor: "east") } else { txt(38, y, str(v), size: 8.5pt, anchor: "east") }
  }
  // 轴标题
  txt(340, 358, [代谢能摄入（MJ/日）], size: 9pt, weight: "bold")
  txt(16, 160, [产毛量（g/日）], size: 9pt, weight: "bold", angle: -90deg)

  // ---------------- 三条曲线 ----------------
  pl(pts(d60), stroke: st(c-gray, 2pt))
  pl(pts(d50), stroke: st(c-orange, 2pt))
  pl(pts(d40), stroke: st(c-blue, 2pt))
  // 曲线末端标注
  txt(520, Y(9.8), [60% 干物质消化率], size: 8pt, fill: rgb("#555555"), anchor: "west")
  txt(520, Y(7.0) + 12, [50% 干物质消化率], size: 8pt, fill: rgb("#a05a10"), anchor: "west")
  txt(520, Y(4.0) + 12, [40% 干物质消化率], size: 8pt, fill: rgb("#1f5a9a"), anchor: "west")
})
