// =====================================================================
//  图 ch10_fig03 —— (a)(b) TiO2 薄膜 SEM 表面/截面形貌（矢量示意近似）；
//  (c) 光降解动力学 ln(Abs/Abs_0) 随时间变化（Blank、Reference、Sputtered）
//  原图：figures/ch10_fig03.png（685×291），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 291, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 291 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let rnd(i) = calc.abs(calc.fract(calc.sin(i * 12.9898 + 5.3) * 43758.5453))
#let ggreen = rgb("#2f9a4a")
#let bblue = rgb("#1f3f9f")

// 颗粒状形貌（示意）
#let grain(x0, y0, x1, y1, n, rmin, rmax, seed) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#6f6f6f"), stroke: st(ink, 0.5pt))
  for k in range(n) {
    let x = x0 + 4 + rnd(seed + k * 3.1) * (x1 - x0 - 8)
    let y = y0 + 4 + rnd(seed + k * 7.7) * (y1 - y0 - 8)
    let r = rmin + rnd(seed + k * 11.3) * (rmax - rmin)
    let g = 110 + rnd(seed + k * 5.9) * 90
    circle(x, y, r, fill: rgb(calc.clamp(int(g), 0, 255), calc.clamp(int(g), 0, 255), calc.clamp(int(g), 0, 255)), stroke: st(rgb(60, 60, 60), 0.4pt))
    circle(x - r * 0.3, y - r * 0.3, r * 0.45, fill: rgb(calc.clamp(int(g + 30), 0, 255), calc.clamp(int(g + 30), 0, 255), calc.clamp(int(g + 30), 0, 255)), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 291), fill: white, stroke: none)

  // ================= (a) =================
  txt(2, 22, [(a)], size: 15pt)
  grain(0, 6, 196, 146, 240, 3.2, 6.2, 1)
  // 截面插图
  draw.rect(P(82, 4), P(192, 44), fill: rgb("#3a3a3a"), stroke: st(white, 1.2pt))
  for k in range(22) {
    let x = 86 + k * 4.6
    let h = 18 + rnd(k * 3.7 + 2) * 14
    draw.rect(P(x, 40 - h), P(x + 3.6, 40), fill: rgb(int(140 + rnd(k) * 70), int(140 + rnd(k) * 70), int(140 + rnd(k) * 70)), stroke: none)
  }
  ln((152, 38), (186, 38), stroke: st(white, 2.4pt))
  txt(168, 30, [500 nm], size: 8.5pt, fill: white)
  // 标尺 300nm
  ln((150, 138), (188, 138), stroke: st(white, 2.6pt))
  txt(168, 128, [300 nm], size: 11pt, fill: white)

  // ================= (b) =================
  txt(2, 168, [(b)], size: 15pt)
  grain(0, 152, 196, 290, 360, 1.8, 3.8, 41)
  draw.rect(P(98, 152), P(194, 198), fill: rgb("#3a3a3a"), stroke: st(white, 1.2pt))
  for k in range(26) {
    let x = 102 + k * 3.5
    let h = 22 + rnd(k * 4.3 + 7) * 16
    draw.rect(P(x, 194 - h), P(x + 2.8, 194), fill: rgb(int(140 + rnd(k + 3) * 70), int(140 + rnd(k + 3) * 70), int(140 + rnd(k + 3) * 70)), stroke: none)
  }
  ln((154, 190), (188, 190), stroke: st(white, 2.4pt))
  txt(170, 184, [500 nm], size: 8.5pt, fill: white)
  ln((150, 280), (188, 280), stroke: st(white, 2.6pt))
  txt(168, 270, [300 nm], size: 11pt, fill: white)

  // ================= (c) 降解曲线 =================
  txt(332, 20, [(c)], size: 15pt)
  let cx0 = 364
  let cx1 = 674
  let cy0 = 8
  let cy1 = 272
  rect(cx0, cy0, cx1, cy1, stroke: st(ink, 1.2pt))
  let X(t) = cx0 + (cx1 - cx0) * t / 9.0
  let Y(v) = cy1 - (cy1 - cy0) * (v + 3.5) / 3.7
  for t in (0, 2, 4, 6, 8) {
    ln((X(t), cy1), (X(t), cy1 + 6), stroke: st(ink, 1.0pt))
    txt(X(t), cy1 + 16, str(t), size: 12pt)
  }
  for v in (0, -1, -2, -3) {
    ln((cx0, Y(v)), (cx0 - 6, Y(v)), stroke: st(ink, 1.0pt))
    txt(cx0 - 10, Y(v), str(v).replace("-", "−"), size: 12pt, anchor: "east")
  }
  txt(322, (cy0 + cy1) / 2, [ln(Abs/Abs₀)], size: 13pt, angle: 90deg)
  txt((cx0 + cx1) / 2, cy1 + 34, [时间（小时）], size: 13pt)
  // Blank 绿色拟合线
  draw.line(P(X(0), Y(0)), P(X(8.8), Y(-0.86)), stroke: st(ggreen, 2.2pt))
  // Reference（绿）与 Sputtered（蓝）曲线
  let pref = ()
  let pspu = ()
  for k in range(61) {
    let t = k / 60 * 8.8
    let noise1 = (rnd(k * 1.7) - 0.5) * 0.03
    let noise2 = (rnd(k * 2.9 + 5) - 0.5) * 0.04
    pref.push((X(t), Y(-0.105 * t + noise1)))
    pspu.push((X(t), Y(-0.30 * t + noise2 - 0.02 * calc.sin(t * 1.5))))
  }
  draw.line(..pref.map(p => P(p.at(0), p.at(1))), stroke: st(ggreen, 2.4pt))
  draw.line(..pspu.map(p => P(p.at(0), p.at(1))), stroke: st(bblue, 2.4pt))
  // 标注
  txt(590, 22, [空白], size: 13pt)
  txt(450, 66, [参考 TiO₂ 薄膜], size: 12pt, fill: ggreen)
  txt(452, 224, [溅射沉积], size: 12pt, fill: bblue)
  txt(452, 242, [TiO₂ 薄膜], size: 12pt, fill: bblue)
})
