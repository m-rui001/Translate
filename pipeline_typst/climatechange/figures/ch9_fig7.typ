// =====================================================================
// 图 9-7 —— 外部辐射强迫分量（过去 800 kyr 北纬 65° 夏季太阳辐射）
// 原图：figures/ch9_fig7.png（886×819？按 886×819 绘制，页面约 10cm）
// 自上而下：夏季 65°N 总辐射（红）、23-kyr、41-kyr、100-kyr 分量（黑）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 886
#let H = 819
#let kit = kit(W, H, wcm: 10.5)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 11.05cm, height: 9.79cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let X(a) = 105 + a * (855 - 105) / 800.0
#let Y(v) = 715 - v * (715 - 55) / 600.0
#let c-red = rgb("#c0392b")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题与图框
  txt(480, 22, [外部辐射强迫分量], size: 17pt)
  rect(105, 55, 855, 715, stroke: st(luma(110), 0.9pt))
  // 纵轴刻度 0..600
  for v in range(0, 601, step: 100) {
    ln((105, Y(v)), (97, Y(v)), stroke: st(luma(90), 0.7pt))
    txt(88, Y(v), str(v), size: 10pt, anchor: "east")
  }
  txt(32, 390, [太阳辐照度（瓦/米²）], size: 12pt, angle: 90deg)
  // 横轴刻度 0..800
  for a in range(0, 801, step: 200) {
    ln((X(a), 715), (X(a), 724), stroke: st(luma(90), 0.7pt))
    txt(X(a), 746, str(a), size: 11pt)
  }
  txt(480, 790, [年龄（距今千年）], size: 13pt)

  // 夏季 65°N 总辐射（红）：以 480 W/m² 为基准的准周期振荡
  let p0 = ()
  for i in range(0, 1601) {
    let a = i * 0.5
    let v = 480 + 22 * calc.sin(a * 2 * calc.pi / 23.0) + 14 * calc.sin(a * 2 * calc.pi / 41.0 + 0.6) + 8 * calc.sin(a * 2 * calc.pi / 100.0) + 6 * calc.sin(a * 2 * calc.pi / 19.0 + 1.2)
    v += 5 * calc.sin(a * 0.011) * calc.sin(a * 0.045)
    p0.push((X(a), Y(v)))
  }
  pl(p0, stroke: st(c-red, 0.9pt))
  txt(520, 92, [北纬 65° 夏季], size: 12pt)

  // 23-kyr 分量
  let p1 = ()
  for i in range(0, 1601) {
    let a = i * 0.5
    let amp = 25 + 10 * calc.sin(a * 0.021 + 0.4)
    let v = 325 + amp * calc.sin(a * 2 * calc.pi / 23.0 + 0.3)
    p1.push((X(a), Y(v)))
  }
  pl(p1, stroke: st(ink, 1.0pt))
  txt(530, 290, [2.3 万年周期贡献], size: 12pt)

  // 41-kyr 分量
  let p2 = ()
  for i in range(0, 1601) {
    let a = i * 0.5
    let amp = 13 + 4 * calc.sin(a * 0.032 + 1.0)
    let v = 170 + amp * calc.sin(a * 2 * calc.pi / 41.0 + 0.5)
    p2.push((X(a), Y(v)))
  }
  pl(p2, stroke: st(ink, 1.0pt))
  txt(560, 475, [4.1 万年周期贡献], size: 12pt)

  // 100-kyr 分量
  let p3 = ()
  for i in range(0, 1601) {
    let a = i * 0.5
    let v = 18 + 3 * calc.sin(a * 2 * calc.pi / 100.0 + 0.4) + 2 * calc.sin(a * 2 * calc.pi / 400.0)
    p3.push((X(a), Y(v)))
  }
  pl(p3, stroke: st(ink, 1.0pt))
  txt(560, 675, [10 万年周期贡献], size: 12pt)
})
