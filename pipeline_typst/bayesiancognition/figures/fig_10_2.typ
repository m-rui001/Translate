// 图 10.2 —— 迭代函数学习的 4 条链 × 9 次迭代（原图 1031×462）
#import "_kit.typ": *
#let W = 1031
#let H = 462
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let rows = ([一只], [b], [c], [d])
    let initf = (
      ((0.15, 0.15), (0.8, 0.82)),  // (a) 正线性
      ((0.15, 0.82), (0.8, 0.15)),  // (b) 负线性
      ((0.15, 0.75), (0.46, 0.15), (0.82, 0.78)), // (c) U 形
      none                            // (d) 随机
    )
    // 每行：初始图（x=38）+ 9 次迭代（x = 112 + n*92）
    for r in range(4) {
      let y0 = 46 + r * 100
      txt(18, y0 + 46, rows.at(r), size: 9.5pt)
      let xs = (36,)
      for n in range(9) { xs.push(118 + n * 95) }
      for (ci, x0) in xs.enumerate() {
        let w = 74; let h = 66
        ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.7pt))
        ln((x0, y0 + h), (x0, y0), stroke: st(ink, 0.7pt))
        for k in range(26) {
          let u = calc.rem(k * 37 + ci * 13 + r * 29, 97) / 97.0
          let v = calc.rem(k * 53 + ci * 17 + r * 31, 101) / 101.0
          let x = 0.05 + 0.9 * u
          let y = 0.0
          if ci == 0 {
            if r == 0 { y = x } else if r == 1 { y = 1 - x } else if r == 2 { y = 4 * x * (1 - x) } else { y = v }
          } else {
            // 向正线性函数收敛
            let target = x
            let wt = calc.min(1.0, ci / 6.0)
            if r == 1 { y = (1 - wt) * (1 - x) + wt * target + (v - 0.5) * 0.18 * (1 - wt) }
            else if r == 2 { y = (1 - wt) * (4 * x * (1 - x)) + wt * target + (v - 0.5) * 0.16 * (1 - wt) }
            else if r == 3 { y = wt * target + (1 - wt) * v + (v - 0.5) * 0.1 * wt }
            else { y = target + (v - 0.5) * (0.22 - ci * 0.02) }
          }
          let px = x0 + 6 + x * (w - 12)
          let py = y0 + h - 6 - y * (h - 12)
          if py > y0 + 2 and py < y0 + h - 2 { circle(px, py, 1.1, fill: ink, stroke: none) }
        }
        if r == 0 and ci > 0 { txt(x0 + w / 2, y0 - 10, [$n = #ci$], size: 8pt) }
      }
    }
  })
}
