// =====================================================================
//  图 ch02_fig07 —— 四种模式下的开关概率–电压分布：
//  (a) 正向、陡峭 (b) 负向、平缓 (c) 正向、极陡 (d) 负向、中等
//  原图：figures/ch02_fig07.png（685×717），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, teal

#let W = 685
#let kit = kit(685, 717, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 717 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let blue = rgb("#1f4ea8")
#let red = rgb("#c02020")

// 单个子图：x0,y0 为绘图区左上角；Wp,Hp 绘图区宽高；xmin,xmax 电压范围
// curve(dir, center, slope, xmin, xmax) 返回 sigmoid 概率
#let panel(px0, py0, pw, ph, xmin, xmax, col, sig-style, points, dashes, ann) = {
  // sig-style: "增" 递增 / "减" 递减；center, k
  let (kind, center, k) = sig-style
  let X(v) = px0 + pw * (v - xmin) / (xmax - xmin)
  let Y(p) = py0 + ph * (1 - p)
  // 外框
  rect(px0, py0, px0 + pw, py0 + ph, stroke: st(ink, 1.0pt))
  // 刻度
  let nt = 5
  for kk in range(11) {
    let f = kk / 10
    let xx = px0 + pw * f
    ln((xx, py0 + ph), (xx, py0 + ph - (if calc.rem(kk, 2) == 0 { 8 } else { 4 })), stroke: st(ink, 0.7pt))
    ln((xx, py0), (xx, py0 + (if calc.rem(kk, 2) == 0 { 8 } else { 4 })), stroke: st(ink, 0.7pt))
    let yy = py0 + ph * f
    ln((px0, yy), (px0 + (if calc.rem(kk, 2) == 0 { 8 } else { 4 }), yy), stroke: st(ink, 0.7pt))
    ln((px0 + pw, yy), (px0 + pw - (if calc.rem(kk, 2) == 0 { 8 } else { 4 }), yy), stroke: st(ink, 0.7pt))
  }
  // x 轴数字
  for kk in range(6) {
    let v = xmin + (xmax - xmin) * kk / 5
    txt(X(v), py0 + ph + 18, str(v), size: 8pt)
  }
  // y 轴数字
  for kk in range(6) {
    txt(px0 - 14, Y(kk / 5), str(kk / 5), size: 8pt)
  }
  txt(px0 + pw / 2, py0 + ph + 42, [电压（V）], size: 9.5pt)
  txt(px0 - 38, py0 + ph / 2, [概率], size: 9.5pt, angle: 90deg, )
  // 曲线（sigmoid）
  let pts = ()
  for kk in range(81) {
    let v = xmin + (xmax - xmin) * kk / 80
    let z = k * (v - center)
    let p = if kind == "增" { 1 / (1 + calc.exp(-z)) } else { 1 / (1 + calc.exp(z)) }
    pts.push((X(v), Y(p)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(col, 2.0pt))
  // 数据点
  for (v, p) in points { circle(X(v), Y(p), 5, fill: col, stroke: none) }
  // 竖向虚线
  for (dv, ytop) in dashes {
    draw.line(P(X(dv), py0 + 4), P(X(dv), ytop), stroke: st(ink, 1.6pt, dash: "dashed"))
  }
  // 注释
  for (ax, ay, body, sz) in ann { txt(ax, ay, body, size: sz) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 717), fill: white, stroke: none)

  // ============ (a) ============
  txt(10, 22, [(a)], size: 13pt)
  panel(60, 42, 270, 240, 0.0, 2.5, blue,
    ("增", 0.96, 7.5),
    ((0.32, 0.0), (0.45, 0.008), (0.55, 0.014), (0.65, 0.03), (0.72, 0.04), (0.80, 0.17), (0.85, 0.40), (0.95, 0.69), (1.03, 0.80)),
    ((0.74, 300), (1.45, 300)),
    ((252, 100, [Δ$V_(s w)$], 9.5pt), (256, 118, [= 0.72 V], 9.5pt),
     (232, 196, [$d = 10.71$], 9.5pt), (232, 218, [$V_0 = 1.04$], 9.5pt)),
  )

  // ============ (b) ============
  txt(356, 22, [(b)], size: 13pt)
  panel(398, 42, 270, 240, -2.5, 0.0, blue,
    ("减", -1.42, 5.2),
    ((-1.75, 0.99), (-1.6, 0.94), (-1.42, 0.85), (-1.28, 0.74), (-1.15, 0.65), (-1.02, 0.56),
     (-0.78, 0.40), (-0.68, 0.30), (-0.55, 0.19), (-0.45, 0.07), (-0.32, 0.03), (-0.15, 0.0), (-0.05, 0.0)),
    ((-1.85, 300), (-0.52, 300)),
    ((566, 100, [Δ$V_(s w)$], 9.5pt), (566, 118, [= 1.33 V], 9.5pt),
     (448, 180, [$d = -5.85$], 9.5pt), (438, 206, [$V_0 = -1.24$], 9.5pt)),
  )

  // ============ (c) ============
  txt(10, 394, [(c)], size: 13pt)
  panel(60, 412, 270, 240, 0.0, 2.5, red,
    ("增", 0.90, 14.0),
    ((0.40, 0.0), (0.52, 0.004), (0.62, 0.02), (0.70, 0.04), (0.78, 0.07), (0.86, 0.40), (0.90, 0.80), (0.99, 0.97), (1.06, 0.99)),
    ((0.71, 660), (1.10, 660)),
    ((252, 462, [Δ$V_(s w)$], 9.5pt), (256, 480, [= 0.39 V], 9.5pt),
     (232, 560, [$d = 19.89$], 9.5pt), (232, 584, [$V_0 = 0.82$], 9.5pt)),
  )

  // ============ (d) ============
  txt(356, 394, [(d)], size: 13pt)
  panel(398, 412, 270, 240, -2.5, 0.0, red,
    ("减", -1.06, 10.0),
    ((-1.55, 0.99), (-1.35, 0.95), (-1.25, 0.71), (-1.12, 0.70), (-0.95, 0.30), (-0.82, 0.09),
     (-0.70, 0.04), (-0.60, 0.01), (-0.48, 0.005), (-0.35, 0.0)),
    ((-1.40, 668), (-0.72, 668)),
    ((566, 462, [Δ$V_(s w)$], 9.5pt), (566, 480, [= 0.68 V], 9.5pt),
     (448, 548, [$d = -11.41$], 9.5pt), (438, 574, [$V_0 = -1.07$], 9.5pt)),
  )
})
