// =====================================================================
// p134_0 —— 白三叶比例与羔羊生长率（g/day）关系折线图
// 原图：p134_0.jpg（980×629）
// 内容：横轴 Percentage clover 0–100，纵轴 Lamb growth rate (g/day) 0–350；
//       两条带圆点标记的直线：红线（较高，约 212→42 g/day）与
//       蓝线（约 323→199 g/day）。
// 说明：坐标按原图像素量取（原点 (68,547.5)，x 每 10 约 87.4px，
//       y 每 50 约 72.6px），两端点由原图直线端点量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 980
#let H = 629
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let c-red = rgb("#b01020")
#let c-blue = rgb("#103a80")

// 像素换算：x 轴 0 → 68，每 10 比例 87.4px；y 轴 0 → 547.5，每 1 g/day 为 1.4514px
#let X(v) = 68 + v * 8.74
#let Y(v) = 547.5 - v * 1.4514

// 两条直线端点（比例%, 生长率 g/day）
#let red-vals = (212, 187, 146, 100, 67, 42)
#let blue-vals = (323, 303, 276, 255, 229, 199)
#let xs = (0, 20, 40, 60, 80, 100)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(68, 547.5), P(950, 547.5), stroke: st(rgb("#888888"), 0.8pt))
  draw.line(P(68, 547.5), P(68, 15), stroke: st(rgb("#888888"), 0.8pt))
  // x 刻度 0–100 每 10
  for i in range(0, 11) {
    let v = i * 10
    let x = X(v)
    draw.line(P(x, 547.5), P(x, 555), stroke: st(rgb("#888888"), 0.8pt))
    txt(x, 570, str(v), size: 7.6pt)
  }
  // y 刻度 0–350 每 50
  for i in range(0, 8) {
    let v = i * 50
    let y = Y(v)
    draw.line(P(60, y), P(68, y), stroke: st(rgb("#888888"), 0.8pt))
    txt(55, y, if v == 0 {[0]} else {str(v)}, size: 7.6pt, anchor: "east")
  }
  // 轴标题
  txt(520, 600, [三叶草比例], size: 9pt, weight: "bold")
  txt(26, 282, [羔羊生长速率（g/日）], size: 9pt, weight: "bold", angle: -90deg)

  // ---------------- 两条直线与圆点 ----------------
  let rpts = ()
  let bpts = ()
  for i in range(0, 6) {
    rpts.push((X(xs.at(i)), Y(red-vals.at(i))))
    bpts.push((X(xs.at(i)), Y(blue-vals.at(i))))
  }
  pl(rpts, stroke: st(c-red, 2pt))
  pl(bpts, stroke: st(c-blue, 2pt))
  for pt in rpts { circle(pt.at(0), pt.at(1), 3.6, fill: c-red, stroke: none) }
  for pt in bpts { circle(pt.at(0), pt.at(1), 3.6, fill: c-blue, stroke: none) }
})
