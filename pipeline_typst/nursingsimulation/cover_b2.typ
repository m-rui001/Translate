#import "../_b2coverkit.typ": b2cover
#import "@preview/cetz:0.5.3": canvas

// 封面主视觉：临床模拟训练闭环。
// 外圈为“评估（对勾）→ 模拟演练（播放键）→ 复盘反馈（对话气泡）”三步循环，
// 中央为护理/医疗十字，背景配以心电监护波形；表达通过情境模拟与复盘提升护理胜任力。
#let ns-art(w, c1, c2, c3) = {
  let unit = w / 12.0
  let cdark = rgb("#0f3b3d")
  canvas(length: unit, {
    import "@preview/cetz:0.5.3": draw
    let ci = draw.circle
    let ln = draw.line

    let cx = 6.0
    let cy = 2.65
    let R = 2.0

    // 心电监护波形（细线，位于主视觉之后）
    let pulse = (
      (0.35, cy), (1.55, cy), (1.82, cy), (2.02, cy - 0.18), (2.22, cy),
      (2.72, cy), (2.94, cy - 1.05), (3.24, cy + 0.92), (3.52, cy),
      (3.76, cy), (3.96, cy - 0.12), (4.16, cy), (7.84, cy),
      (8.04, cy - 0.12), (8.24, cy), (8.48, cy), (8.76, cy + 0.92),
      (9.06, cy - 1.05), (9.28, cy), (9.78, cy), (9.98, cy - 0.18),
      (10.18, cy), (10.45, cy), (11.65, cy),
    )
    draw.catmull(..pulse, stroke: (paint: c2.transparentize(48%), thickness: 0.95pt))

    // 柔和光晕
    ci((cx, cy), radius: R + 0.62, fill: c2.transparentize(94%), stroke: none)
    ci((cx, cy), radius: R + 0.30, fill: c2.transparentize(89%), stroke: none)

    // 外圈轨道与箭头
    ci((cx, cy), radius: R, stroke: (paint: c2.transparentize(35%), thickness: 0.8pt))
    let ends = (-90deg, 30deg, 150deg, 270deg)
    for k in range(3) {
      let a0 = ends.at(k) + 21deg
      let a1 = ends.at(k + 1) - 21deg
      let pts = range(25).map(j => {
        let a = a0 + (a1 - a0) * j / 24
        (cx + R * calc.cos(a), cy + R * calc.sin(a))
      })
      draw.catmull(..pts, stroke: (paint: c1.transparentize(12%), thickness: 1.55pt))
      // 末端箭头
      let b = pts.last()
      let a = pts.at(pts.len() - 2)
      let ang = calc.atan2(b.at(1) - a.at(1), b.at(0) - a.at(0))
      let tip = (b.at(0) + calc.cos(ang) * 0.17, b.at(1) + calc.sin(ang) * 0.17)
      let q1 = (b.at(0) + calc.cos(ang + 122deg) * 0.18, b.at(1) + calc.sin(ang + 122deg) * 0.18)
      let q2 = (b.at(0) + calc.cos(ang - 122deg) * 0.18, b.at(1) + calc.sin(ang - 122deg) * 0.18)
      ln(tip, q1, q2, close: true, fill: c1, stroke: none)
    }

    // 三个节点的柔光与圆盘
    let nodeang = (-90deg, 30deg, 150deg)
    let nr = 0.62
    let npos = nodeang.map(a => (cx + R * calc.cos(a), cy + R * calc.sin(a)))
    for p in npos {
      ci(p, radius: nr + 0.16, fill: c2.transparentize(92%), stroke: none)
      ci(p, radius: nr, fill: cdark.lighten(8%).transparentize(4%), stroke: (paint: c2.transparentize(20%), thickness: 1.15pt))
    }

    // 上节点：评估（对勾）
    let p0 = npos.at(0)
    ln(
      (p0.at(0) - 0.26, p0.at(1) + 0.01),
      (p0.at(0) - 0.05, p0.at(1) - 0.23),
      (p0.at(0) + 0.30, p0.at(1) + 0.22),
      stroke: (paint: c3, thickness: 2.0pt, cap: "round", join: "round"),
    )

    // 右下节点：模拟演练（播放三角）
    let p1 = npos.at(1)
    ln(
      (p1.at(0) - 0.14, p1.at(1) - 0.24),
      (p1.at(0) + 0.25, p1.at(1)),
      (p1.at(0) - 0.14, p1.at(1) + 0.24),
      close: true,
      fill: c3,
      stroke: none,
    )

    // 左下节点：复盘反馈（对话气泡）
    let p2 = npos.at(2)
    draw.rect(
      (p2.at(0) - 0.30, p2.at(1) - 0.24),
      (p2.at(0) + 0.30, p2.at(1) + 0.15),
      radius: 0.09,
      fill: none,
      stroke: (paint: c3, thickness: 1.5pt),
    )
    ln(
      (p2.at(0) - 0.12, p2.at(1) - 0.24),
      (p2.at(0) - 0.19, p2.at(1) - 0.38),
      (p2.at(0) + 0.03, p2.at(1) - 0.24),
      stroke: (paint: c3, thickness: 1.5pt, join: "round"),
    )
    for dx in (-0.13, 0.0, 0.13) {
      ci((p2.at(0) + dx, p2.at(1) - 0.04), radius: 0.038, fill: c3, stroke: none)
    }

    // 中央医疗十字
    ci((cx, cy), radius: 1.18, fill: c1.transparentize(86%), stroke: none)
    ci((cx, cy), radius: 0.86, fill: c1, stroke: (paint: c3.transparentize(25%), thickness: 0.9pt))
    let arm = 0.27
    let len = 0.56
    draw.rect((cx - arm, cy - len), (cx + arm, cy + len), fill: cdark, stroke: none)
    draw.rect((cx - len, cy - arm), (cx + len, cy + arm), fill: cdark, stroke: none)
  })
}

#let b2cover-page() = b2cover((
  layout: "band",
  motif: "rings",
  art-fn: ns-art,
  title-font: "serif",
  panel: rgb("#0f3b3d"),
  panel2: rgb("#185558"),
  accent: rgb("#e8a54e"),
  accent2: rgb("#8fd8cc"),
  bg: rgb("#f3f6f4"),
  ink: rgb("#1a2c2c"),
  kicker: "SPRINGER CHAM · 2023 · CC BY 4.0",
  title: ("如何利用模拟", "提升护理胜任力？"),
  orig: "How Can We Use Simulation to Improve Competencies in Nursing?",
  author: ("伊本·阿克塞尔博　英格维尔德·奥内　编",),
  author-en: ("Iben Akselbo & Ingvild Aune",),
  footer: ("原书 How Can We Use Simulation to Improve Competencies in Nursing? · Springer Cham（2023）· CC BY 4.0", "中文全译本 · 坟头草 译"),
  tags: ("护理教育", "模拟教学", "患者安全", "胜任力"),
))
