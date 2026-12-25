// 图 14.9 —— 迷宫中的模型拟合与个体差异（原图 1004×993）
#import "_kit.typ": *
#let W = 1004
#let H = 993
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 顶部迷宫
    let x0 = 220; let y0 = 44; let cs = 44
    for r in range(4) { for c in range(10) {
      rect(x0 + c * cs, y0 + r * cs, x0 + (c + 1) * cs, y0 + r * cs + cs, fill: white, stroke: st(ink, 0.9pt))
    }}
    txt(x0 + 10, y0 + 22, [S], size: 8pt); rect(x0 + 9 * cs + 6, y0 + 6, x0 + 10 * cs - 6, y0 + cs - 6, fill: rgb("#f0d020"), stroke: st(ink, 0.9pt))
    // 下方 4 列模型图
    let models = ([模型 1], [模型 2], [模型 3], [模型 4])
    for p in range(4) {
      let mx = 60 + p * 238
      txt(mx + 90, 270, models.at(p), size: 9pt)
      let plotw = 180; let ploth = 110; let py = 300
      ln((mx, py + ploth), (mx + plotw, py + ploth), stroke: st(ink, 0.8pt)); ln((mx, py), (mx, py + ploth), stroke: st(ink, 0.8pt))
      for k in range(2) {
        let nd = 5 + p * 2
        for i in range(nd) {
          let px = mx + 10 + i * (plotw - 20) / (nd - 1)
          let py2 = py + ploth - 12 - calc.rem(i * 23 + p * 17 + k * 9, 70)
          circle(px, py2, 2.5, fill: if k == 0 { ink } else { rgb("#2a4ac0") }, stroke: none)
        }
      }
      // 底部小虫/机器人
      circle(mx + 90, 470, 22, fill: rgb("#79c8e8"), stroke: st(ink, 1.0pt))
      circle(mx + 82, 464, 6, fill: white, stroke: st(ink, 0.8pt)); circle(mx + 98, 464, 6, fill: white, stroke: st(ink, 0.8pt))
      circle(mx + 82, 464, 2.5, fill: ink); circle(mx + 98, 464, 2.5, fill: ink)
    }
    // 右侧散点
    let sx = 560; let sy = 560; let sw = 320; let sh = 260
    ln((sx, sy + sh), (sx + sw, sy + sh), stroke: st(ink, 0.9pt)); ln((sx, sy), (sx, sy + sh), stroke: st(ink, 0.9pt))
    draw.line((K.P)(sx, sy + sh), (K.P)(sx + sw, sy), stroke: (paint: rgb("#999"), thickness: 0.8pt, dash: (2pt, 3pt)))
    for i in range(36) { circle(sx + 16 + calc.rem(i * 43 + 5, 280), sy + sh - 16 - calc.rem(i * 29 + 11, 220), 2.5, fill: ink, stroke: none) }
  })
}
