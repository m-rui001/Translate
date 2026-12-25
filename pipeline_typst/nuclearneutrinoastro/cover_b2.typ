#import "../_b2coverkit.typ": b2cover
#import "@preview/cetz:0.5.3": canvas

// 封面主视觉：双中子星并合 / 核心坍缩的中微子爆发。
// 手写 CeTZ：星野、并合核心与核子簇、向外扩散的涟漪波前、
// 三条逃逸中微子轨迹；暖橙核心与青色波前形成冷暖对比。
#let neutrino-art(w, c1, c2, c3) = {
  let unit = w / 12.0
  canvas(length: unit, {
    import "@preview/cetz:0.5.3": draw
    let ci = draw.circle
    let c = (5.1, 2.55)

    // 星野：确定性稀疏星点，避开中心核心区域
    for k in range(68) {
      let x = 0.22 + calc.rem(k * 37 + 9, 116) * 0.1
      let y = 0.22 + calc.rem(k * 53 + 5, 50) * 0.1
      let dx = x - c.at(0)
      let dy = y - c.at(1)
      if dx * dx + dy * dy > 1.25 {
        let r = if calc.rem(k, 11) == 0 { 0.050 } else { 0.024 }
        let col = if calc.rem(k, 5) == 0 { c1 } else if calc.rem(k, 3) == 0 { c2 } else { c3 }
        ci((x, y), radius: r,
           fill: col.transparentize(if calc.rem(k, 4) == 0 { 8% } else { 55% }), stroke: none)
      }
    }

    // 核心柔光：由外向内叠加的半透明暖色晕
    ci(c, radius: 2.10, fill: c1.transparentize(95%), stroke: none)
    ci(c, radius: 1.55, fill: c1.transparentize(92%), stroke: none)
    ci(c, radius: 1.05, fill: c1.transparentize(86%), stroke: none)

    // 外扩涟漪（椭圆波前）：暖橙与青色交替
    for k in range(9) {
      let rx = 0.85 + k * 0.56
      let ry = 0.38 + k * 0.195
      let col = if calc.rem(k, 3) == 0 { c1 } else { c2 }
      ci(c, radius: (rx, ry),
         stroke: (paint: col.transparentize(calc.max(15%, 82% - k * 8%)),
                  thickness: if calc.rem(k, 3) == 0 { 0.95pt } else { 0.55pt }))
      let a = k * 0.9 + 0.4
      let px = c.at(0) + rx * calc.cos(a)
      let py = c.at(1) + ry * calc.sin(a)
      ci((px, py), radius: if calc.rem(k, 2) == 0 { 0.065 } else { 0.040 },
         fill: col.transparentize(12%), stroke: none)
    }

    // 并合中的两个核心：核子簇（质子/中子）用暖橙、青、白区分
    let p1 = (4.93, 2.68)
    let p2 = (5.47, 2.36)
    for (p, colA, colB) in ((p1, c1, c2), (p2, c2, c1)) {
      ci(p, radius: 0.55, fill: colA.transparentize(88%), stroke: none)
      ci(p, radius: 0.34, fill: colB.transparentize(70%),
         stroke: (paint: c3.transparentize(40%), thickness: 0.5pt))
      for (dx, dy, cc) in (
        (-0.16, 0.02, colA), (-0.04, 0.15, colB), (0.11, 0.12, c3),
        (-0.12, -0.13, colB), (0.09, -0.10, colA), (0.00, 0.00, c3),
      ) {
        ci((p.at(0) + dx, p.at(1) + dy), radius: 0.083,
           fill: cc, stroke: (paint: rgb("#0b1430").transparentize(25%), thickness: 0.3pt))
      }
    }

    // 三条逃逸中微子轨迹：用稀疏小点表示向右侧逃逸的 ν
    for k in range(3) {
      let ty = 3.78 - k * 1.16
      for j in (2, 5, 8, 11, 14, 17, 20, 23) {
        let t = j / 24.0
        let x = 5.3 + t * 6.1
        let y = 2.55 + (ty - 2.55) * t
        let col = if k == 1 { c2 } else { c1 }
        ci((x, y), radius: 0.04, fill: col.transparentize(30%), stroke: none)
      }
    }
  })
}

#let b2cover-page() = b2cover((
  layout: "dark",
  motif: "orbit",
  art-fn: neutrino-art,
  title-font: "serif",
  panel: rgb("#0b1430"),
  panel2: rgb("#16224d"),
  accent: rgb("#ffb454"),
  accent2: rgb("#7fd6e8"),
  kicker: "SPRINGER · SECOND EDITION · 2026 · CC BY 4.0",
  edition: "第二版",
  title: ("核与中微子", "天体物理学中的现代问题"),
  orig: "Modern Problems in Nuclear and Neutrino Astrophysics",
  author: ("Arak M. Mathai　Hans J. Haubold　著",),
  author-en: ("Springer · 2026",),
  footer: ("原书 Modern Problems in Nuclear and Neutrino Astrophysics, 2nd ed. · Springer（2026）· CC BY 4.0", "中文全译本 · 坟头草 译"),
))
