// =====================================================================
// p381_0 —— 血清维生素 B12 浓度与羔羊活重反应（g/day）关系曲线
// 原图：p381_0.jpg（900×558）
// 内容：横轴 Serum B12 (pmol/L) 0–500，纵轴 Liveweight response (g/day) 0–160；
//       单条蓝色递减曲线（约 135 pmol/L 起，150→0）。
// 说明：坐标按原图像素量取（x 0→222，每 100 为 110.6px；y 0→438，每 40 为 93px）。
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
#let Y(v) = 438 - v * 2.325

#let pts = ((140, 150), (150, 122), (160, 95), (170, 74), (180, 58), (195, 44), (210, 35), (230, 27), (250, 21), (270, 17), (300, 13), (330, 10), (360, 8), (390, 6), (420, 4.5), (450, 3), (480, 2), (500, 1))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(P(222, 438), P(820, 438), stroke: st(rgb("#888888"), 0.8pt))
  draw.line(P(222, 452), P(222, 65), stroke: st(rgb("#888888"), 0.8pt))
  for i in range(0, 6) {
    let v = i * 100
    let x = X(v)
    draw.line(P(x, 438), P(x, 446), stroke: st(rgb("#888888"), 0.8pt))
    txt(x, 470, str(v), size: 9pt)
  }
  for i in range(0, 5) {
    let v = i * 40
    let y = Y(v)
    draw.line(P(214, y), P(222, y), stroke: st(rgb("#888888"), 0.8pt))
    txt(206, y, if v == 0 {[0]} else {str(v)}, size: 9pt, anchor: "east")
  }
  txt(520, 505, [血清 B#sub[12]（pmol/L）], size: 10pt, weight: "bold")
  txt(80, 240, [活重], size: 10pt, weight: "bold")
  txt(80, 262, [响应], size: 10pt, weight: "bold")
  txt(80, 284, [（g/日）], size: 10pt, weight: "bold")

  pl(pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-blue, 2.4pt))
})
