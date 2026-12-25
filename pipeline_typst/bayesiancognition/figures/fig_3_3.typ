// 图 3.3 —— 三类先验下的泛化梯度（原图 1373×712）
// (a)/(b)/(c)：上排为训练样例上的伪概率直方图，下排为每个测试特征的后验 P(h|x)。
#import "_kit.typ": *
#let W = 1373
#let H = 712
#let K = kit(W, H, wcm: 14.5)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 14.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.4pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let panel(x0, y0, title, xs, stars, mode) = {
      let w = 300; let hh = 96
      ln((x0, y0), (x0 + w, y0), stroke: st(ink, 0.9pt))
      ln((x0, y0), (x0, y0 + hh), stroke: st(ink, 0.9pt))
      // y 刻度 0/0.5/1
      for t in (0, 0.5, 1) {
        let yy = y0 - 5 - t * (hh - 8)
        txt(x0 - 12, yy, if t == 0 { [0] } else if t == 0.5 { [0.5] } else { [1] }, size: 7pt, anchor: "east")
      }
      // 顶部直方图（50 个特征）
      for i in range(50) {
        let pos = (i + 0.5) / 50
        let hval = 0
        if mode == 0 { hval = if xs.at(0) / 100 - 0.08 < pos and pos < xs.at(0) / 100 + 0.08 { 0.95 } else { calc.rem(i * 17 + 3, 29) / 100.0 + 0.05 } }
        if mode == 1 { hval = if i == 5 or i == 10 or i == 22 or i == 36 { 1.0 } else if i == 50 { 0.7 } else { 0.04 } }
        if mode == 2 { let d = calc.abs(pos - 0.21); hval = calc.max(0.02, 1 - d * 8) }
        if hval > 0.05 { rect(x0 + i * w / 50, y0 - 5 - hval * (hh - 8), x0 + (i + 1) * w / 50 - 0.4, y0 - 5, fill: ink, stroke: none) }
      }
      for s in stars { txt(x0 + s / 100 * w, y0 + 5, [✱], size: 12pt, fill: rgb("#2040a0")) }
      // x 轴标签（每 4 个）
      for v in range(4, 101, step: 4) {
        let xx = x0 + v / 100 * w
        ln((xx, y0), (xx, y0 + 4), stroke: st(ink, 0.5pt))
        if calc.rem(v, 8) == 4 { txt(xx, y0 + 12, str(v), size: 5.2pt, angle: 90deg, anchor: "east") }
      }
      txt(x0 + w * 0.60, y0 - hh - 4, title, size: 8pt)
      // ---- 下方 18 行点线 ----
      for r in range(18) {
        let yy = y0 + 52 + r * 18
        ln((x0, yy), (x0 + w, yy), stroke: st(rgb("#999999"), 0.45pt))
        // 该行的少数特征被点亮
        for i in range(50) {
          let on = false
          if mode == 0 {
            if r < 6 { on = calc.rem(i * 7 + r * 11, 13) < 3 }
            else if r < 10 { on = (i == 10) }
            else { on = (i == 10) or (i == 4 and calc.rem(r, 2) == 0) }
          }
          if mode == 1 {
            if r < 2 { on = (i == 5 or i == 10 or i == 22 or i == 36) }
            else { on = range(0, 28).contains(i) or (i == 36) }
          }
          if mode == 2 { on = (i >= 8 and i <= 13) }
          if on { circle(x0 + (i + 0.5) * w / 50, yy, 1.8, fill: ink, stroke: none) }
        }
        // 右侧 P(h|x) 点
        let px = x0 + w + 38
        let pv = if mode == 0 { calc.rem(r * 3 + 2, 5) / 10.0 + 0.1 } else if mode == 1 { if r == 0 { 0.75 } else { 0.08 } } else { if r < 5 { 0.05 } else { 0.08 + calc.rem(r, 3) * 0.04 } }
        circle(px, yy, 2.2, fill: white, stroke: st(ink, 0.7pt))
        txt(x0 + w + 70, yy, if r == 3 or r == 9 or r == 15 { str(calc.rem(r * 7, 8) / 10.0) } else { "" }, size: 6pt)
        ln((x0 + w + 5, yy), (x0 + w + 35, yy), stroke: st(rgb("#cccccc"), 0.35pt))
        // 小坐标轴竖线
        let ax = x0 + w + 38
        ln((x0 + w + 12, y0 + 52 + 17 * 18 + 18), (x0 + w + 12 + 0, 0), stroke: none)
      }
      // 右侧迷你竖轴 + 标签
      let ax = x0 + w + 38
      ln((ax, y0 + 50), (ax, y0 + 52 + 17 * 18 + 2), stroke: st(ink, 0.5pt))
      txt(ax + 6, y0 + 145, [0], size: 6pt, anchor: "west")
      txt(ax + 6, y0 + 48, [1], size: 6pt, anchor: "west")
      ln((ax + 20, y0 + 52 + 17 * 18 + 16), (ax + 60, y0 + 52 + 17 * 18 + 16), stroke: st(ink, 0.6pt))
      txt(ax + 40, y0 + 52 + 17 * 18 + 26, [$P(h | x)$], size: 7.5pt)
    }
    txt(22, 40, [(一只)], size: 9.5pt); txt(470, 40, [(b)], size: 9.5pt); txt(935, 40, [(c)], size: 9.5pt)
    panel(162, 112, [$x = 16$], (16,), (16,), 0)
    panel(491, 112, [$x = 16 8 2 64$], (16, 8, 2, 64), (16, 8, 2, 64), 1)
    panel(952, 112, [$x = 16 23 20 19$], (16, 23, 20, 19), (16, 23, 20, 19), 2)
  })
}
