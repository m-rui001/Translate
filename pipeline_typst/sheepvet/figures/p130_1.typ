// =====================================================================
// p130_1 —— 面板 B：可消化蛋白摄入与净毛生长率关系（平台较低）
// 原图：p130_1.jpg（829×522）
// 内容：横轴 Digestible protein leaving the stomach (g/d) 0–160，
//       纵轴 Clean wool growth rate (g/d) 0–30；
//       三条折线（灰 20%、红 15%、蓝 10%）约 75 g/d 后即进入平台：
//       灰约 15、红约 10.9、蓝约 8.3。
// 说明：坐标按原图像素量取（原点 (87,434)，x 每 20 约 86px，y 每 5 约 65px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 829
#let H = 522
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let c-gray = rgb("#9a9a9a")
#let c-red = rgb("#c0392b")
#let c-blue = rgb("#2f6fc0")
#let axis-col = rgb("#b0b0b0")

// 像素换算：x 轴 0 → 87，每单位 4.3px；y 轴 0 → 434，每单位 13px
#let X(v) = 87 + v * 4.3
#let Y(v) = 434 - v * 13

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(87, 434), P(775, 434), stroke: st(axis-col, 0.8pt))
  draw.line(P(87, 434), P(87, 35), stroke: st(axis-col, 0.8pt))
  for v in (40, 80, 120, 160) {
    draw.line(P(X(v), 434), P(X(v), Y(30)), stroke: st(rgb("#eeeeee"), 0.5pt))
  }
  for v in (5, 10, 15, 20, 25) {
    draw.line(P(87, Y(v)), P(X(160), Y(v)), stroke: st(rgb("#eeeeee"), 0.5pt))
  }
  for i in range(0, 9) {
    let v = i * 20
    let x = X(v)
    draw.line(P(x, 434), P(x, 441), stroke: st(axis-col, 0.8pt))
    txt(x, 454, str(v), size: 6.4pt)
  }
  for i in range(0, 7) {
    let v = i * 5
    let y = Y(v)
    draw.line(P(80, y), P(87, y), stroke: st(axis-col, 0.8pt))
    txt(74, y, str(v), size: 6.4pt, anchor: "east")
  }
  txt(410, 480, [离开胃的可消化蛋白（g/日）], size: 7.6pt, weight: "bold")
  txt(28, 240, [净毛生长速率（g/日）], size: 7.6pt, weight: "bold", angle: -90deg)

  // ---------------- 三条折线 ----------------
  // 灰（20%）：(25,4.6) → 平台 (75,15.0) → (150,15.0)
  pl(((X(25), Y(4.6)), (X(75), Y(15.0)), (X(150), Y(15.0))), stroke: st(c-gray, 1.8pt))
  // 红（15%）：(25,3.8) → 平台 (75,10.9) → (150,10.9)
  pl(((X(25), Y(3.8)), (X(75), Y(10.9)), (X(150), Y(10.9))), stroke: st(c-red, 1.8pt))
  // 蓝（10%）：(25,2.9) → 平台 (75,8.4) → (150,8.4)
  pl(((X(25), Y(2.9)), (X(75), Y(8.4)), (X(150), Y(8.4))), stroke: st(c-blue, 1.8pt))

  // ---------------- 标注 ----------------
  txt(120, 75, [B], size: 12pt, weight: "bold")
  txt(680, 234, [20%], size: 6.6pt, weight: "bold")
  txt(680, 287, [15%], size: 6.6pt, weight: "bold")
  txt(680, 320, [10%], size: 6.6pt, weight: "bold")
})
