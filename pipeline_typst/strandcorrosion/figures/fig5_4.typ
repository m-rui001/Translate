// 图 5.4 单个肋的受力分析与胀裂力产生的扭矩：a 外丝肋微元受力；b 肋截面力分解与方程
#set page(width: 15cm, height: 6.18cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 6.18)

  // ---------- (a) 单个肋的受力分析 ----------
  // 外丝局部圆柱面（斜向矩形面）
  let A = (0.75, 3.15)
  let B = (4.2, 3.85)
  let C = (4.55, 1.75)
  let D = (1.1, 1.05)
  poly((A, B, C, D), fill: rgb("#e4e7c8"), col: ink, th: 0.8pt, close: true)
  // 肋（半椭圆隆起）
  let pts = ()
  for i in range(21) {
    let t = i / 20 * calc.pi
    pts.push((2.15 + 0.95 * calc.cos(t), 2.05 + 0.55 * calc.sin(t)))
  }
  line(..pts, close: true, fill: rgb("#c9cba0"), stroke: 0.75pt + ink)
  // 微元 dA 与受力箭头
  poly(((1.75, 2.18), (2.35, 2.3), (2.3, 2.62), (1.7, 2.5)), fill: rgb("#b7b88e"), col: ink, th: 0.6pt, close: true)
  arrow((1.85, 2.35), (0.75, 2.95), col: red, th: 0.8pt)
  lbl(0.5, 3.05, [$d F_g$], size: 7.5pt, style: "italic")
  arrow((2.1, 2.45), (2.05, 3.55), col: ink, th: 0.8pt)
  lbl(2.05, 3.68, [$d F_n$], size: 7.5pt, style: "italic")
  arrow((2.25, 2.3), (3.15, 1.55), col: red, th: 0.8pt)
  lbl(3.22, 1.48, [$d F_(b u)$], size: 7.5pt, style: "italic")
  arrow((1.7, 2.28), (0.95, 1.45), col: ink, th: 0.8pt)
  lbl(0.8, 1.28, [$d F_("bh")$], size: 7.5pt, style: "italic")
  // 角度 θ、ρ
  line((1.95, 2.35), (2.9, 2.6), stroke: 0.5pt + ink, dash: "dashed")
  lbl(2.72, 2.85, [$θ$], size: 7.5pt, style: "italic")
  lbl(1.32, 2.05, [$ρ$], size: 7.5pt, style: "italic")
  lbl(2.4, 0.75, [(a)], size: 9pt)

  // ---------- (b) 肋截面力分解与胀裂力 ----------
  // 外丝截面（上方灰色椭圆代表肋根钢丝，红色水平箭头 F_rib）
  let cx = 7.3
  let cy = 3.75
  let eps = ()
  for i in range(25) {
    let t = i / 24 * 2 * calc.pi
    eps.push((cx + 0.85 * calc.cos(t), cy + 0.5 * calc.sin(t)))
  }
  line(..eps, close: true, fill: rgb("#e6e6e6"), stroke: 0.8pt + ink)
  // 下方相邻钢丝圆
  circle((cx - 0.25, 2.35), radius: 0.55, fill: rgb("#ececec"), stroke: 0.6pt + ink)
  circle((cx + 0.55, 2.15), radius: 0.55, fill: rgb("#ececec"), stroke: 0.6pt + ink)
  arrow((cx + 0.6, cy + 0.1), (cx + 1.45, cy + 0.1), col: red, th: 1.3pt)
  lbl(cx + 0.78, cy - 0.32, [$F_("rib h")$], size: 7.4pt, style: "italic")
  arrow((cx + 0.6, cy - 0.05), (cx + 1.3, cy - 0.55), col: red, th: 1.3pt)
  lbl(cx + 1.05, cy - 0.85, [$F_("rib v")$], size: 7.4pt, style: "italic")
  // 局部力分解小图（(b) 左侧）
  let sxx = 5.35
  let syy = 3.7
  // 小扇形（肋截面）
  let sp = ()
  for i in range(17) {
    let t = -30deg + 120deg * i / 16
    sp.push((sxx + 0.7 * calc.cos(t), syy + 0.7 * calc.sin(t)))
  }
  poly(sp + ((sxx, syy),), fill: rgb("#e0e0e0"), col: ink, th: 0.6pt, close: true)
  arrow((sxx + 0.35, syy + 0.25), (sxx + 1.15, syy + 0.25), col: red, th: 0.8pt)
  lbl(sxx + 1.05, syy + 0.55, [$F_("rib h")$], size: 6.6pt, style: "italic")
  arrow((sxx + 0.3, syy + 0.15), (sxx + 0.85, syy - 0.35), col: red, th: 0.8pt)
  lbl(sxx + 0.6, syy - 0.62, [$F_("rib v")$], size: 6.6pt, style: "italic")
  lbl(sxx - 0.2, syy + 0.95, [$d F_("bu")$], size: 6.8pt, style: "italic")
  lbl(sxx + 0.5, syy - 0.95, [$F_("rib")$], size: 6.8pt, style: "italic")
  lbl(sxx + 0.15, syy - 1.25, [（劈裂力）], size: 6.2pt)

  // 公式（右侧）
  content((10.15, 5.55), anchor: "north-west", text(size: 7pt)[$F_("rib h") = ∫_0^(2π) d F_("bu") dot sin θ dot d θ$])
  content((10.15, 4.85), anchor: "north-west", text(size: 7pt)[$F_("rib v") = ∫_0^(2π) d F_("bu") dot cos θ dot d θ$])
  content((10.15, 4.15), anchor: "north-west", text(size: 7pt)[$F_("rib") = sqrt(F_("rib h")^2 + F_("rib v")^2)$])
  lbl(10.15, 3.45, [合力], size: 6.8pt)
  // 扭矩示意
  line((10.4, 2.6), (13.9, 2.6), stroke: 0.5pt + ink)
  arrow((10.6, 2.6), (12.1, 2.95), col: ink, th: 0.8pt)
  arrow((12.0, 2.6), (13.5, 2.25), col: red, th: 0.8pt)
  lbl(11.3, 3.0, [$F_("rib")$], size: 7pt, style: "italic")
  lbl(13.1, 2.05, [$M_("rib")$], size: 7pt, style: "italic")
  lbl(7.5, 0.75, [(b)], size: 9pt)
})
