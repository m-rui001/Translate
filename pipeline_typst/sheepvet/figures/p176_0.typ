// =====================================================================
// p176_0 —— 配种次数与妊娠比例/每只配种母羊胚胎数关系
// 原图：p176_0.jpg（823×490）
// 内容：横轴 Number of services 1–3；纵轴 Proportion 0–1.6；
//       蓝线菱形 = proportion pregnant；深红线方形 = embryos present/ewe served。
// 说明：坐标按原图像素量取（x 1→125，每 1 次约 186px；y 0→398，每 1 为 235px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 823
#let H = 490
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let c-blue = rgb("#2f78c8")
#let c-red = rgb("#b01030")

#let X(v) = 125 + (v - 1) * 186
#let Y(v) = 398 - v * 235

// 数据（配种次数, 比例）
#let blue = ((1, 0.54), (2, 0.66), (3, 0.90))
#let red = ((1, 0.67), (2, 0.97), (3, 1.39))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(118, 398), P(560, 398), stroke: st(rgb("#888888"), 0.8pt))
  draw.line(P(118, 398), P(118, 20), stroke: st(rgb("#888888"), 0.8pt))
  // x 刻度 1–3
  for i in range(0, 3) {
    let v = i + 1
    let x = X(v)
    draw.line(P(x, 398), P(x, 405), stroke: st(rgb("#888888"), 0.8pt))
    txt(x, 422, str(v), size: 7.6pt)
  }
  // y 刻度 0–1.6 每 0.4
  for i in range(0, 5) {
    let v = i * 0.4
    let y = Y(v)
    draw.line(P(110, y), P(118, y), stroke: st(rgb("#888888"), 0.8pt))
    txt(104, y, if i == 0 {[0]} else {str(v)}, size: 7.6pt, anchor: "east")
  }
  txt(310, 463, [配种次数], size: 9pt, weight: "bold")
  txt(45, 200, [比例], size: 9pt, weight: "bold", angle: -90deg)

  // ---------------- 两条折线 ----------------
  pl(blue.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-blue, 2pt))
  for p in blue {
    let x = X(p.at(0)); let y = Y(p.at(1))
    draw.line(P(x, y - 6), P(x + 6, y), P(x, y + 6), P(x - 6, y), close: true, fill: c-blue, stroke: none)
  }
  pl(red.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-red, 2pt))
  for p in red {
    let x = X(p.at(0)); let y = Y(p.at(1))
    draw.rect(P(x - 5.5, y - 5.5), P(x + 5.5, y + 5.5), fill: c-red, stroke: none)
  }

  // ---------------- 图例 ----------------
  draw.line(P(535, 205), P(575, 205), stroke: st(c-blue, 2pt))
  draw.line(P(555, 199), P(561, 205), P(555, 211), P(549, 205), close: true, fill: c-blue, stroke: none)
  txt(583, 205, [妊娠比例], size: 7.6pt, anchor: "west")
  draw.line(P(535, 276), P(575, 276), stroke: st(c-red, 2pt))
  draw.rect(P(549, 270), P(561, 282), fill: c-red, stroke: none)
  txt(583, 270, [每只母羊胚胎数], size: 7.6pt, anchor: "west")
  txt(583, 288, [已配种], size: 7.6pt, anchor: "west")
})
