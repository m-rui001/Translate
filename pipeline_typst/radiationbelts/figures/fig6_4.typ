// =====================================================================
// 图 6.4 —— 电子与哨声模波包相互作用的试验粒子模拟（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig6_4.png（1161×576 px）
// 三列：Case A（small A, low λ）、Case B（large A, low λ）、Case C（large A, high λ）；
// 上行：赤道投掷角 α_eq [deg]，下行：能量 E [keV]；横轴磁纬 λ [Deg]。
// 蓝色为不同初始相位的试验粒子束，红色为发生显著加速/散射的粒子。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1161
#let H = 576
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

#let cblu = rgb("#3f4fb8")
#let cred = rgb("#e05050")

#canvas({
  bg(W, H, u)

  // 三列布局参数
  let cols = (
    (x0: 108, x1: 418, title: "情形 A", sub: "小 A，低 λ",
     lam0: -9.0, lam1: -2.0, al0: 69.95, al1: 70.05, e0: 168.26, e1: 168.35,
     kind: "A", letters: ("(a)", "(b)")),
    (x0: 474, x1: 786, title: "情形 B", sub: "大 A，低 λ",
     lam0: -9.0, lam1: 0.0, al0: 63.0, al1: 72.0, e0: 161.0, e1: 171.0,
     kind: "B", letters: ("(e)", "(f)")),
    (x0: 828, x1: 1128, title: "情形 C", sub: "大 A，高 λ",
     lam0: -30.0, lam1: 0.0, al0: 10.0, al1: 60.0, e0: 490.0, e1: 800.0,
     kind: "C", letters: ("(i)", "(j)")),
  )

  let row-y = ((y0: 75, y1: 265), (y0: 315, y1: 505))

  for (ci, c) in cols.enumerate() {
    // 列标题
    draw.content(P((c.x0 + c.x1) / 2, 26, u), anchor: "center", text(font: pfont, size: 12pt)[#c.title])
    draw.content(P((c.x0 + c.x1) / 2, 46, u), anchor: "center", text(font: pfont, size: 10pt)[#c.sub])

    // 上下两个面板
    for (ri, r) in row-y.enumerate() {
      let y0 = r.y0
      let y1 = r.y1
      draw.rect(P(c.x0, y0, u), P(c.x1, y1, u), fill: none, stroke: (paint: ink, thickness: lw(1.0, u)))
      draw.content(P(c.x0 + 22, y0 + 16, u), anchor: "center", text(font: pfont, size: 8pt)[#c.letters.at(ri)])

      let X(lam) = c.x0 + (lam - c.lam0) / (c.lam1 - c.lam0) * (c.x1 - c.x0)
      let ymin = if ri == 0 { c.al0 } else { c.e0 }
      let ymax = if ri == 0 { c.al1 } else { c.e1 }
      let Y(v) = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)

      // 横轴刻度
      let ticks = if c.kind == "C" { (-30, -25, -20, -15, -10, -5, 0) } else if c.kind == "B" { (-9, -8, -7, -6, -5, -4, -3, -2, -1, 0) } else { (-9, -8, -7, -6, -5, -4, -3, -2) }
      for tk in ticks {
        let xx = X(tk)
        draw.line(P(xx, y1, u), P(xx, y1 + 4 * u, u), stroke: (paint: ink, thickness: lw(0.8, u)))
        if ri == 1 { draw.content(P(xx, y1 + 16, u), anchor: "center", text(font: pfont, size: 7pt)[#tk]) }
      }
      // 纵轴刻度
      let yt = if c.kind == "A" {
        if ri == 0 { (69.96, 69.98, 70.00, 70.02, 70.04) } else { (168.26, 168.28, 168.30, 168.32, 168.34) }
      } else if c.kind == "B" {
        if ri == 0 { (64, 66, 68, 70, 72) } else { (162, 164, 166, 168, 170) }
      } else {
        if ri == 0 { (10, 20, 30, 40, 50, 60) } else { (500, 600, 700, 800) }
      }
      for v in yt {
        let yy = Y(v)
        draw.line(P(c.x0, yy, u), P(c.x0 - 4 * u, yy, u), stroke: (paint: ink, thickness: lw(0.8, u)))
        draw.content(P(c.x0 - 8, yy, u), anchor: "east", text(font: pfont, size: 7pt)[#v])
      }

      // 试验粒子束曲线
      if c.kind == "A" {
        // 大部分粒子在 λ>-5 后分裂为小幅振荡
        for j in range(0, 15) {
          let amp = 0.035 * (0.35 + 0.65 * j / 14)
          let ps = ()
          for k in range(0, 61) {
            let lam = c.lam0 + k / 60 * (c.lam1 - c.lam0)
            let yv = if lam < -5.1 { 0.0 } else { amp * calc.sin((lam + 5.1) * 9.0 + j * 0.42) * calc.min(1, (lam + 5.1) / 0.8) }
            let base = if ri == 0 { 70.0 } else { 168.30 }
            ps.push((X(lam), Y(base + yv)))
          }
          draw.line(..tr(ps, u), stroke: (paint: cblu, thickness: lw(0.7, u)))
        }
      } else if c.kind == "B" {
        // 在 λ≈-6.3 处从 70 陡降/展宽
        for j in range(0, 25) {
          let target = if ri == 0 { 64 + j * 0.14 } else { 162.5 + j * 0.2 }
          let ps = ()
          for k in range(0, 61) {
            let lam = c.lam0 + k / 60 * (c.lam1 - c.lam0)
            let base = if ri == 0 { 70.0 } else { 168.5 }
            let t = calc.min(1, calc.max(0.0, (lam + 6.4) / 0.45))
            let yv = base + (target - base) * t + (if lam > -6.0 { 0.8 * (if ri == 0 { 1 } else { 0.6 }) * calc.sin((lam + 6.0) * 6.5 + j * 0.5) * (1 - calc.exp(-(lam + 6.0) * 2.2)) } else { 0 })
            ps.push((X(lam), Y(yv)))
          }
          draw.line(..tr(ps, u), stroke: (paint: cblu, thickness: lw(0.65, u)))
        }
      } else {
        // Case C：基态 20 deg / 500 keV；λ>-23 后展宽，部分上升
        for j in range(0, 18) {
          let target = if ri == 0 { 14 + j * 1.05 } else { 495 + j * 2.8 }
          let ps = ()
          for k in range(0, 61) {
            let lam = c.lam0 + k / 60 * (c.lam1 - c.lam0)
            let base = if ri == 0 { 20.0 } else { 500.0 }
            let t = calc.min(1, calc.max(0.0, (lam + 23.5) / 1.6))
            let yv = base + (target - base) * t + (if lam > -23 { (if ri == 0 { 1.2 } else { 3.0 }) * calc.sin((lam + 23) * 4.0 + j * 0.6) * (1 - calc.exp(-(lam + 23) * 0.8)) } else { 0 })
            ps.push((X(lam), Y(yv)))
          }
          draw.line(..tr(ps, u), stroke: (paint: cblu, thickness: lw(0.65, u)))
        }
        // 红色显著升高的单个粒子
        let psr = ()
        for k in range(0, 61) {
          let lam = c.lam0 + k / 60 * (c.lam1 - c.lam0)
          let base = if ri == 0 { 20.0 } else { 500.0 }
          let t = calc.min(1, calc.max(0.0, (lam + 22.5) / 8.6))
          let yv = base + (if ri == 0 { 40.0 } else { 320.0 }) * t * t
          psr.push((X(lam), Y(yv)))
        }
        draw.line(..tr(psr, u), stroke: (paint: cred, thickness: lw(1.0, u)))
      }
    }

    // 轴标签
    if ci == 0 {
      draw.content(P(58, 170, u), anchor: "center", rotate(-90deg, reflow: true,
        text(font: pfont, size: 9pt)[$α_("eq")$ \[°\]]))
      draw.content(P(58, 410, u), anchor: "center", rotate(-90deg, reflow: true,
        text(font: pfont, size: 9pt)[E \[keV\]]))
    }
    draw.content(P((c.x0 + c.x1) / 2, 530, u), anchor: "center", text(font: pfont, size: 9pt)[$λ$ \[°\]])
  }
})
