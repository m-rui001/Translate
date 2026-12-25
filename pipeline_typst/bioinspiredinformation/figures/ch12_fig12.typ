// =====================================================================
//  图 ch12_fig12 —— 悬臂梁位移随时间响应（左：阶跃建立过程；右：稳定振荡）
//  左图 t∈[0,0.1] s，x 由 0 快速上升至约 258 nm 并保持；
//  右图 t∈[0.999,1.000] s，x 在约 200–870 nm 间近似正弦振荡
//  原图：figures/ch12_fig12.png（685×223）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 223, wcm: 14.0)
#let (P, rect, txt, pl, u) = (kit.P, kit.rect, kit.txt, kit.pl, kit.u)
#set page(width: 14.0cm, height: 223 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let olive = rgb("#9a9a1a")
#let boxstroke = st(rgb("#333333"), 0.7pt)

#let panel(x0, y0, x1, y1) = {
  rect(x0, y0, x1, y1, fill: white, stroke: boxstroke)
}

#context canvas({
  draw.rect(P(0, 0), P(685, 223), fill: white, stroke: none)

  // ================= 左图：建立过程 =================
  let lx0 = 8
  let lx1 = 285
  let ly0 = 8
  let ly1 = 186
  panel(lx0, ly0, lx1, ly1)
  let LX(t) = lx0 + t / 0.1 * (lx1 - lx0)
  let LY(v) = ly1 - v / 260 * (ly1 - ly0)
  for v in (0, 50, 100, 150, 200, 250) {
    let y = LY(v)
    draw.line(P(lx0, y), P(lx0 - 3, y), stroke: st(ink, 0.6pt))
    txt(lx0 - 4, y, [#v], size: 6.5pt, anchor: "east")
    draw.line(P(lx0, y), P(lx1, y), stroke: st(rgb("#e0e0e0"), 0.4pt))
  }
  for t in (0.00, 0.02, 0.04, 0.06, 0.08, 0.10) {
    let x = LX(t)
    draw.line(P(x, ly1), P(x, ly1 + 3), stroke: st(ink, 0.6pt))
    txt(x, ly1 + 10, [#(calc.round(t, digits: 2))], size: 6.5pt)
  }
  txt(lx0 - 24, 96, [x [nm]], size: 7pt, angle: 90deg)
  txt((lx0 + lx1) / 2, 216, [t [s]], size: 7pt)
  // 稀疏数据点拟合的阶跃曲线
  let pts = ()
  for i in range(30) {
    let t = i / 29 * 0.1
    let x = 258 * (1 - calc.exp(-t / 0.004))
    pts.push((LX(t), LY(x)))
  }
  pl(pts, stroke: st(olive, 0.9pt))

  // ================= 右图：稳定振荡 =================
  let rx0 = 360
  let rx1 = 678
  let ry0 = 8
  let ry1 = 186
  panel(rx0, ry0, rx1, ry1)
  let RX(t) = rx0 + (t - 0.999) / 0.001 * (rx1 - rx0)
  let RY(v) = ry1 - (v - 200) / 670 * (ry1 - ry0)
  for v in (200, 400, 600, 800) {
    let y = RY(v)
    draw.line(P(rx0, y), P(rx0 - 3, y), stroke: st(ink, 0.6pt))
    txt(rx0 - 4, y, [#v], size: 6.5pt, anchor: "east")
    draw.line(P(rx0, y), P(rx1, y), stroke: st(rgb("#e0e0e0"), 0.4pt))
  }
  for (i, t) in ((0, [0.9990]), (1, [0.9992]), (2, [0.9994]), (3, [0.9996]), (4, [0.9998]), (5, [1.0000])) {
    let x = rx0 + i / 5 * (rx1 - rx0)
    draw.line(P(x, ry1), P(x, ry1 + 3), stroke: st(ink, 0.6pt))
    txt(x, ry1 + 10, t, size: 6.5pt)
  }
  txt(rx0 - 24, 96, [x [nm]], size: 7pt, angle: 90deg)
  txt((rx0 + rx1) / 2, 216, [t [s]], size: 7pt)
  let pts2 = ()
  for i in range(81) {
    let t = 0.999 + i / 80 * 0.001
    let x = 535 + 335 * calc.sin(2 * 3.14159 * 5500 * (t - 0.999))
    pts2.push((RX(t), RY(x)))
  }
  pl(pts2, stroke: st(olive, 0.9pt))
})