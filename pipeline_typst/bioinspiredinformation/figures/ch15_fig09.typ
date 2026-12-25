// =====================================================================
//  图 ch15_fig09 —— 四种耦合/刺激条件下振荡器输出幅值时域响应
//  (a) 1.2 V 单脉冲后快速衰减的规则尖峰；(b) 1.2 V 等间隔尖峰；
//  (c) 幅值约 0.6 V 的密集振荡；(d) 幅值 0.2–1.2 V 的簇状/不规则振荡
//  原图：figures/ch15_fig09.png（685×357）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 357, wcm: 14.0)
#let (P, rect, txt, pl, u) = (kit.P, kit.rect, kit.txt, kit.pl, kit.u)
#set page(width: 14.0cm, height: 357 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let bluec = rgb("#4a90c8")
#let rf(k) = calc.rem((k + 1) * 1103515245 + 12345, 2147483647) / 2147483647

#let panel(x0, y0, w, h, tag, xmax, ymax, yticks, xlab, xscale) = {
  txt(x0 - 16, y0 - 8, tag, size: 8pt)
  rect(x0, y0, x0 + w, y0 + h, fill: white, stroke: st(rgb("#aaaaaa"), 0.6pt))
  draw.line(P(x0, y0), P(x0, y0 + h), stroke: st(ink, 0.7pt))
  draw.line(P(x0, y0 + h), P(x0 + w, y0 + h), stroke: st(ink, 0.7pt))
  for v in yticks {
    let y = y0 + h - v / ymax * h
    draw.line(P(x0, y), P(x0 - 3, y), stroke: st(ink, 0.5pt))
    txt(x0 - 4, y, [#(calc.round(v, digits: 1))], size: 5.5pt, anchor: "east")
  }
  for i in range(5) {
    let t = i / 4 * xmax
    let x = x0 + i / 4 * w
    draw.line(P(x, y0 + h), P(x, y0 + h + 3), stroke: st(ink, 0.5pt))
    txt(x, y0 + h + 10, [#(calc.round(t, digits: 3))], size: 5.5pt)
  }
  txt(x0 - 24, y0 + h / 2, [幅值 [V]], size: 6.5pt, angle: 90deg)
  txt(x0 + w / 2, y0 + h + 22, [时间 [s]], size: 6.5pt)
  txt(x0 + w + 12, y0 + h + 4, xscale, size: 5.5pt)
}

#context canvas({
  draw.rect(P(0, 0), P(685, 357), fill: white, stroke: none)

  // (a) 左上：1.2 V 尖峰，间隔 ~0.0011
  panel(52, 26, 268, 88, [(a)], 0.004, 1.4, (0, 0.4, 0.8, 1.2), [], [×10⁻²])
  let pts = ()
  for k in range(4) {
    let t0 = k * 0.0011
    for j in range(20) {
      let t = t0 + j / 19 * 0.0010
      let v = if j < 9 { 0.04 + j * 0.01 } else if j == 9 { 1.2 } else { 0.05 + 0.88 * calc.exp(-(j - 9) * 0.9) }
      pts.push((52 + t / 0.004 * 268, 114 - v / 1.4 * 88))
    }
  }
  pl(pts, stroke: st(bluec, 0.6pt))

  // (b) 右上：1.2 V 等间隔
  panel(388, 26, 268, 88, [(b)], 0.02, 1.4, (0, 0.4, 0.8, 1.2), [], [×10⁻²])
  let pts = ()
  for k in range(12) {
    let t0 = k * 0.00165
    for j in range(14) {
      let t = t0 + j / 13 * 0.0014
      let v = if j == 0 { 1.2 } else { 0.3 + 0.05 * calc.sin(j) }
      pts.push((388 + t / 0.02 * 268, 114 - v / 1.4 * 88))
    }
  }
  pl(pts, stroke: st(bluec, 0.6pt))

  // (c) 左下：0.6 V 高频振荡 0-0.02 s
  panel(52, 190, 268, 88, [(c)], 0.02, 1.4, (0, 0.4, 0.8, 1.2), [], [])
  let pts = ()
  for i in range(320) {
    let t = i / 319 * 0.02
    let v = 0.42 + 0.16 * calc.sin(t * 3.14159 * 2 * 240) + 0.05 * rf(i)
    pts.push((52 + t / 0.02 * 268, 278 - v / 1.4 * 88))
  }
  pl(pts, stroke: st(bluec, 0.5pt))

  // (d) 右下：簇状/不规则振荡
  panel(388, 190, 268, 88, [(d)], 0.02, 1.4, (0, 0.4, 0.8, 1.2), [], [])
  let pts = ()
  for i in range(500) {
    let t = i / 499 * 0.02
    let burst = if (t > 0.001 and t < 0.004) or (t > 0.006 and t < 0.009) or (t > 0.011 and t < 0.015) or (t > 0.017) { 1.0 } else { 0.55 }
    let v = 0.15 + 0.9 * burst * (0.4 + 0.6 * calc.abs(calc.sin(t * 3.14159 * 2 * 180))) + 0.1 * rf(i)
    pts.push((388 + t / 0.02 * 268, 278 - calc.min(v, 1.3) / 1.4 * 88))
  }
  pl(pts, stroke: st(bluec, 0.45pt))
})