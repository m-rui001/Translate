// 图 1.75 —— 父亲突变比例随父亲年龄的变化（回归线近似水平，约 0.78）
// 原图 1279×1280
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1279
#let H = 1280
#let wcm = 10.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ox = 190
  let oy = 1080
  let sx = 23
  let sy = 830
  // 网格
  for i in range(0, 11) {
    let y = oy - i * 0.1 * sy
    ln((ox, y), (1240, y), stroke: st(rgb("#e8e8e8"), 0.6pt))
  }
  for xv in (20, 30, 40, 50) {
    let x = ox + (xv - 16) * sx
    ln((x, 60), (x, oy), stroke: st(rgb("#e8e8e8"), 0.6pt))
  }
  // 坐标轴
  ln((ox, oy), (ox, 55), stroke: st(ink, 1.2pt))
  ln((ox, oy), (1245, oy), stroke: st(ink, 1.2pt))
  for (v, lab) in ((0, "0.00"), (0.25, "0.25"), (0.5, "0.50"), (0.75, "0.75"), (1, "1.00")) {
    let y = oy - v * sy
    ln((ox - 7, y), (ox, y), stroke: st(ink, 1pt))
    txt(ox - 12, y, lab, size: 8.1pt, anchor: "east")
  }
  for xv in (20, 30, 40, 50) {
    let x = ox + (xv - 16) * sx
    ln((x, oy), (x, oy + 8), stroke: st(ink, 1pt))
    txt(x, oy + 24, str(xv), size: 8.8pt)
  }
  txt(30, 560, "所有定相突变中父源比例", size: 8.8pt, angle: 90deg)
  txt(700, 1140, "父亲年龄", size: 9.5pt)
  // 置信带
  pl(((ox + 1 * sx, oy - 0.765 * sy), (1100, oy - 0.79 * sy), (1150, oy - 0.795 * sy), (1150, oy - 0.775 * sy), (1100, oy - 0.765 * sy), (ox + 1 * sx, oy - 0.74 * sy)), fill: rgb("#d8d8e8"), stroke: none, close: true)
  // 散点（伪随机近似原图分布）
  for i in range(620) {
    let age = 17 + calc.rem(i * 73, 3000) / 100.0
    if age > 47.5 { continue }
    let u1 = calc.rem(i * 137, 997) / 997.0
    let u2 = calc.rem(i * 251, 1009) / 1009.0
    let val = 0.74 + 0.08 * calc.sin(i * 1.7) + 0.10 * (u1 - 0.5) + 0.06 * calc.cos(i * 2.3) + 0.002 * (age - 30)
    // 加入少量低值离群点
    if u2 < 0.06 { val = val - 0.22 * (0.4 + u1) }
    val = calc.min(1.0, calc.max(0.3, val))
    circle(ox + (age - 16) * sx, oy - val * sy, 4.2, fill: rgb("#7a7a7a").transparentize(55%), stroke: st(rgb("#333333"), 0.5pt))
  }
  // 回归线
  ln((ox + 1.2 * sx, oy - 0.777 * sy), (ox + 31.5 * sx, oy - 0.80 * sy), stroke: st(rgb("#5b5bd6"), 3.4pt))
})
