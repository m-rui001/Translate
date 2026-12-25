// =====================================================================
// p173_0 —— 睾丸重量与每日精子产量关系直线图
// 原图：p173_0.jpg（792×476）
// 内容：横轴 Testes weight (g) 300–700，纵轴 Daily sperm output (million) 4000–12000；
//       单条蓝色直线（约 350 g→4300 到 700 g→11400）。
// 说明：坐标按原图像素量取（x 轴 300 → 165，每 50g 约 73px；y 轴 4000 → 368，每 2000 约 79px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 792
#let H = 476
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-blue = rgb("#2f78c8")

// 像素换算：x 轴 300 → 165，每 1g 为 1.46px；y 轴 4000 → 368，每 1 million 为 0.0395px
#let X(v) = 165 + (v - 300) * 1.46
#let Y(v) = 368 - (v - 4000) * 0.0395

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(150, 368), P(760, 368), stroke: st(rgb("#888888"), 0.8pt))
  draw.line(P(150, 368), P(150, 30), stroke: st(rgb("#888888"), 0.8pt))
  // x 刻度 300–700 每 50
  for i in range(0, 9) {
    let v = 300 + i * 50
    let x = X(v)
    draw.line(P(x, 368), P(x, 375), stroke: st(rgb("#888888"), 0.8pt))
    txt(x, 388, str(v), size: 8pt)
  }
  // y 刻度 4000–12000 每 2000
  for i in range(0, 5) {
    let v = 4000 + i * 2000
    let y = Y(v)
    draw.line(P(142, y), P(150, y), stroke: st(rgb("#888888"), 0.8pt))
    txt(136, y, str(v), size: 8pt, anchor: "east")
  }
  // 轴标题
  txt(460, 435, [睾丸重量（g）], size: 9pt, weight: "bold")
  txt(88, 200, [日精子产量（百万）], size: 9pt, weight: "bold", angle: -90deg)

  // ---------------- 直线 ----------------
  draw.line(P(X(350), Y(4300)), P(X(700), Y(11400)), stroke: st(c-blue, 2.2pt))
})
