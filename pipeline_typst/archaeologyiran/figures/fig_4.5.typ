// =====================================================================
// 图 4.5 —— 来自 Mar Tarik 的旧石器时代中期石器
// 原图：figures/fig_4.5.jpg（1125×396）
// 说明：16 组石器，分上下两排（左半 1–7，右半 8–16），多视图以短
//       横线相连；手绘不规则轮廓 + 剥片疤线 + 点状石皮。
//       保留原图编号 1–16 与右下角 0–5 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1125
#let H = 396
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let stone = rgb("#efeee9")
#let stone-d = rgb("#d2d0c8")

// 单个石器：不规则多边形 + 剥片线 + 点状石皮
#let flake(cx, cy, rx, ry, seed: 1, dark: false, dots: 0.5, scar: 6) = {
  let n = 16
  let pts = ()
  for i in range(n) {
    let a = 2 * calc.pi * i / n
    let k = 0.90 + 0.08 * calc.sin(i * 2.1 + seed * 2.3) + 0.05 * calc.cos(i * 3.7 + seed)
    pts.push(P(cx + rx * k * calc.cos(a), cy + ry * k * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: if dark { stone-d } else { stone }, stroke: (paint: ink, thickness: 0.55pt))
  for j in range(scar) {
    let a1 = 2 * calc.pi * (j + 0.4) / scar + 0.3 * seed
    let r0 = 0.25 + 0.12 * calc.sin(j * 2.1 + seed)
    let x1 = cx + rx * r0 * calc.cos(a1)
    let y1 = cy + ry * r0 * calc.sin(a1)
    let x2 = cx + rx * 0.62 * calc.cos(a1 + 0.22)
    let y2 = cy + ry * 0.62 * calc.sin(a1 + 0.22)
    let xm = cx + rx * 0.48 * calc.cos(a1 - 0.1)
    let ym = cy + ry * 0.48 * calc.sin(a1 - 0.1)
    draw.line(P(x1, y1), P(xm, ym), P(x2, y2), stroke: (paint: ink, thickness: 0.32pt))
  }
  let cnt = int(24 * dots)
  for j in range(cnt) {
    let a = j * 2.399 + seed
    let r = 0.15 + 0.55 * ((j * 0.37) - calc.floor(j * 0.37))
    draw.circle(P(cx + rx * r * calc.cos(a), cy + ry * r * calc.sin(a)), radius: 0.65 * u, fill: ink, stroke: none)
  }
}

// 一组石器（可多视图），编号置于下方
#let group(cx, cy, views, label, label-dy: 44) = {
  for (i, v) in views.enumerate() {
    flake(cx + v.at(0), cy + v.at(1), v.at(2), v.at(3), seed: v.at(4), dark: v.at(5) == 1, dots: 0.35 + 0.2 * (calc.rem(i, 2)), scar: 5 + (calc.rem(i, 3)))
  }
  if views.len() >= 2 {
    for i in range(views.len() - 1) {
      let a = views.at(i)
      let b = views.at(i + 1)
      let x0 = cx + a.at(0) + a.at(2) + 4
      let x1 = cx + b.at(0) - b.at(2) - 4
      if x1 - x0 > 5 {
        let yy = cy + (a.at(1) + b.at(1)) / 2
        draw.line(P(x0, yy), P(x1, yy), stroke: (paint: ink, thickness: 0.55pt))
      }
    }
  }
  draw.content(P(cx, cy + label-dy), text(size: 8.0pt)[#label], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排：左半 1–4，右半 8–11 =================
  group(75, 90, ((0, 0, 34, 50, 1, 0),), 1, label-dy: 74)
  group(205, 90, ((0, 0, 32, 50, 3, 0),), 2, label-dy: 74)
  group(330, 90, ((-12, 0, 22, 48, 5, 0), (28, 0, 18, 46, 6, 1), (72, 0, 36, 48, 7, 0)), 3, label-dy: 74)
  group(480, 90, ((-42, 0, 30, 46, 9, 0),), 4, label-dy: 70)
  group(700, 90, ((0, 0, 36, 46, 11, 0),), 8, label-dy: 70)
  group(810, 90, ((0, 0, 34, 46, 13, 0),), 9, label-dy: 70)
  group(930, 90, ((0, 0, 24, 48, 15, 0), (-58, 0, 24, 44, 16, 1), (52, 0, 38, 44, 17, 0)), 10, label-dy: 74)
  group(1050, 90, ((0, 0, 44, 42, 19, 0),), 11, label-dy: 74)

  // ================= 下排：左半 5–7，右半 12–16 =================
  group(75, 274, ((0, 0, 14, 44, 21, 0),), 5, label-dy: 68)
  group(230, 274, ((0, 0, 44, 44, 23, 0), (-58, 0, 18, 42, 24, 1), (-98, 0, 18, 40, 25, 0)), 6, label-dy: 68)
  group(440, 274, ((0, 0, 24, 44, 27, 0), (54, 0, 20, 42, 28, 1), (96, 0, 36, 44, 29, 0)), 7, label-dy: 68)
  group(650, 274, ((0, 0, 26, 44, 31, 0), (-46, 0, 26, 42, 32, 1), (-86, 0, 30, 44, 33, 0)), 12, label-dy: 68)
  group(840, 274, ((0, 0, 32, 44, 35, 0), (52, 0, 18, 44, 36, 1), (86, 0, 22, 40, 37, 0)), 13, label-dy: 68)
  group(965, 292, ((0, 0, 20, 38, 39, 0),), 14, label-dy: 52)
  group(1022, 286, ((0, 0, 22, 40, 41, 0),), 15, label-dy: 56)
  group(1082, 274, ((0, 0, 16, 42, 43, 0), (26, 0, 20, 42, 44, 1), (52, 0, 14, 42, 45, 0)), 16, label-dy: 68)

  // ================= 比例尺（右下） =================
  let sx = 930
  let sy = 372
  let seg = 26
  for i in range(5) {
    draw.rect(P(sx + i * seg, sy), P(sx + (i + 1) * seg, sy + 5), fill: if calc.rem(i, 2) == 0 { ink } else { white }, stroke: (paint: ink, thickness: 0.45pt))
  }
  for i in range(6) {
    draw.content(P(sx + i * seg, sy - 10), text(size: 6.6pt)[#i], anchor: "center")
  }
  draw.content(P(sx + 5 * seg + 24, sy - 10), text(size: 6.6pt)[cm], anchor: "center")
})
