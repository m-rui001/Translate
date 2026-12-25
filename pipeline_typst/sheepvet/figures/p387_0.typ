// =====================================================================
// p387_0 —— 血硒浓度与羔羊活重反应（g/day）关系曲线
// 原图：p387_0.jpg（900×558）
// 内容：横轴 Blood selenium (nmol/L) 0–500，纵轴 Liveweight response (g/day) 0–100；
//       单条蓝色递减曲线（约 25 nmol/L 起，88→0）。
// 说明：坐标按原图像素量取（x 0→222，每 100 为 110.6px；y 0→438，每 20 为 76.6px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 900
#let H = 558
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-blue = rgb("#2f78c8")

#let X(v) = 222 + v * 1.106
#let Y(v) = 438 - v * 3.83

#let pts = ((25, 88), (30, 82), (35, 72), (40, 60), (45, 50), (50, 43), (60, 34), (70, 28), (85, 22), (100, 18), (120, 14), (140, 11), (170, 8), (200, 6.5), (250, 4.8), (300, 3.6), (350, 2.8), (400, 2.2), (420, 2.0))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(P(222, 438), P(820, 438), stroke: st(rgb("#888888"), 0.8pt))
  draw.line(P(222, 438), P(222, 55), stroke: st(rgb("#888888"), 0.8pt))
  for i in range(0, 6) {
    let v = i * 100
    let x = X(v)
    draw.line(P(x, 438), P(x, 446), stroke: st(rgb("#888888"), 0.8pt))
    txt(x, 470, str(v), size: 9pt)
  }
  for i in range(0, 6) {
    let v = i * 20
    let y = Y(v)
    draw.line(P(214, y), P(222, y), stroke: st(rgb("#888888"), 0.8pt))
    txt(206, y, if v == 0 {[0]} else {str(v)}, size: 9pt, anchor: "east")
  }
  txt(520, 505, [血硒（nmol/L）], size: 10pt, weight: "bold")
  txt(80, 240, [活重], size: 10pt, weight: "bold")
  txt(80, 262, [响应], size: 10pt, weight: "bold")
  txt(80, 284, [（g/日）], size: 10pt, weight: "bold")

  pl(pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-blue, 2.4pt))
})
