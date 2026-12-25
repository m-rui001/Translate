// 图 10.6 —— 文化传递实验：初始刺激与迭代 1/5/10/15/20 的响应分布（原图 1040×812）
#import "_kit.typ": *
#let W = 1040
#let H = 812
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, ellipse, pl) = (K.rect, K.txt, K.ln, K.circle, K.ellipse, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // (a) 单个试次流程：交替的刺激/延迟方块与响应圆
    txt(20, 40, [(一只)], size: 10pt)
    let box(x, y, s, p) = {
      rect(x, y, x + 86, y + 86, fill: white, stroke: st(ink, 1.5pt), radius: 10pt)
      circle(x + 46, y + 44, 26, fill: rgb("#d8d8d8"), stroke: none)
      let (px, py) = p
      circle(x + 12 + px * 62, y + 12 + py * 62, 4, fill: rgb("#e02020"), stroke: none)
    }
    let titles = ([初始种子], [迭代 1], [迭代 2], [迭代 20])
    let xs = (64, 264, 462, 660)
    for k in range(4) {
      txt(xs.at(k) + 74, 78, titles.at(k), size: 9pt, fill: rgb("#3a5a9a"))
      box(xs.at(k), 120, 1, (0.45, 0.45))
      // 后三个方块呈阶梯状
      box(xs.at(k) + 100, 180, 1, (0.62, 0.55))
      if k == 0 {
        box(xs.at(k) + 30, 240, 1, (0.35, 0.62))
        txt(xs.at(k) + 8, 44, [刺激], size: 8pt, angle: -90deg)
        txt(xs.at(k) - 6, 150, [延迟], size: 8pt); txt(xs.at(k) + 14, 170, [(1,000 ms)], size: 7pt)
        txt(xs.at(k) - 54, 220, [抖动探测], size: 8pt); txt(xs.at(k) + 6, 238, [(1,000 ms)], size: 7pt)
        txt(xs.at(k) + 66, 300, [反应], size: 8pt)
      }
      if k > 0 {
        // 向上箭头
        draw.line((K.P)(xs.at(k) + 34, 166), (K.P)(xs.at(k) + 34, 112), stroke: st(ink, 1.0pt), mark: (end: "stealth", scale: 0.45))
      }
    }
    txt(850, 270, [⋯], size: 16pt)
    // (b) 迭代中的三角形响应点云
    txt(20, 350, [(b)], size: 10pt)
    let its = (0, 1, 5, 10, 15, 20)
    for (k, it) in its.enumerate() {
      let cx = 150 + k * 175; let cy = 460
      txt(cx, 392, if it == 0 { [初始种子] } else { "迭代 " + str(it) }, size: 9pt, fill: if it == 0 { rgb("#e02020") } else { rgb("#3a5a9a") })
      // 灰色三角形
      if it >= 5 {
        (K.polygon)(((cx - 60, cy + 40), (cx, cy - 60), (cx + 60, cy + 40)), fill: rgb("#e0e0e0"), stroke: none)
      }
      if it >= 10 { (K.polygon)(((cx - 40, cy + 40), (cx, cy - 30), (cx + 40, cy + 40)), fill: rgb("#d0d0d0"), stroke: none) }
      // 红色散点
      for i in range(90) {
        let u = calc.rem(i * 67 + k * 23 + 3, 101) / 101.0
        let v = calc.rem(i * 41 + k * 31 + 7, 97) / 97.0
        let spread = if k == 0 { 1.0 } else { calc.max(0.15, 1.0 - k * 0.14) }
        let x = cx + (u - 0.5) * 110 * spread
        let y = cy + 30 - v * 80 * spread
        // 后期聚向三角形三顶点
        if k >= 4 {
          let vx = if calc.rem(i, 3) == 0 { -55 } else if calc.rem(i, 3) == 1 { 0 } else { 55 }
          let vy = if calc.rem(i, 3) == 1 { -55 } else { 35 }
          x = cx + vx + (u - 0.5) * 26; y = cy + vy + (v - 0.5) * 20
        }
        if x > cx - 76 and x < cx + 76 and y > 404 and y < 522 { circle(x, y, 1.3, fill: rgb("#e02020"), stroke: none) }
      }
    }
    txt(24, 456, [三角形], size: 9pt); txt(24, 474, [结果], size: 9pt)
    // (c) 四个形状的最终点云
    txt(20, 620, [(c)], size: 10pt)
    let shapes = ([圆形], [三角形], [方形], [五边形])
    for (k, s) in shapes.enumerate() {
      let cx = 170 + k * 224; let cy = 716
      txt(cx, 628, s, size: 9pt)
      for i in range(240) {
        let u = calc.rem(i * 73 + k * 19, 101) / 101.0
        let v = calc.rem(i * 31 + k * 47 + 5, 103) / 103.0
        let ang = u * 6.283
        let rad = 30 + 34 * calc.pow(v, 0.7)
        if v < 0.75 { rad = 46 + 30 * u }
        circle(cx + calc.cos(ang) * rad * 1.05, cy + calc.sin(ang) * rad * 0.82, 0.9, fill: rgb("#555555"), stroke: none)
      }
    }
  })
}
