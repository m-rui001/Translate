// =====================================================================
// p174_0 —— 阴囊周长与双侧睾丸重量关系直线图
// 原图：p174_0.jpg（766×451）
// 内容：横轴 Scrotal circumference (cm) 20–50，纵轴 Combined testicular weight (g) 0–800；
//       两条上升直线：蓝线（斜率高，约 22.5cm→140 到 38cm→640）与
//       深红线（斜率低，约 33.5cm→420 到 44cm→670）。
// 说明：坐标按原图像素量取（x 轴 20 → 120，每 1cm 约 17px；y 轴 0 → 310，每 1g 约 0.3575px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 766
#let H = 451
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-blue = rgb("#2f78c8")
#let c-red = rgb("#b02030")

// 像素换算：x 轴 20 → 120，每 1cm 17px；y 轴 0 → 310，每 1g 0.3575px
#let X(v) = 120 + (v - 20) * 17
#let Y(v) = 310 - v * 0.3575

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(120, 310), P(650, 310), stroke: st(rgb("#888888"), 0.8pt))
  draw.line(P(120, 310), P(120, 25), stroke: st(rgb("#888888"), 0.8pt))
  // x 刻度 20–50 每 5
  for i in range(0, 7) {
    let v = 20 + i * 5
    let x = X(v)
    draw.line(P(x, 310), P(x, 317), stroke: st(rgb("#888888"), 0.8pt))
    txt(x, 332, str(v), size: 8pt)
  }
  // y 刻度 0–800 每 200
  for i in range(0, 5) {
    let v = i * 200
    let y = Y(v)
    draw.line(P(112, y), P(120, y), stroke: st(rgb("#888888"), 0.8pt))
    txt(106, y, if v == 0 {[0]} else {str(v)}, size: 8pt, anchor: "east")
  }
  // 轴标题
  txt(390, 418, [阴囊周长（cm）], size: 9pt, weight: "bold")
  txt(38, 160, [双侧睾丸总重（g）], size: 9pt, weight: "bold", angle: -90deg)

  // ---------------- 两条直线 ----------------
  // 蓝线：约 (22.5 cm, 140 g) → (38.5 cm, 640 g)
  draw.line(P(X(22.5), Y(140)), P(X(38.5), Y(640)), stroke: st(c-blue, 2.2pt))
  // 深红线：约 (33.5 cm, 420 g) → (44 cm, 670 g)
  draw.line(P(X(33.5), Y(420)), P(X(44), Y(670)), stroke: st(c-red, 2.2pt))
})
