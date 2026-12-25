// 图 14.5 —— 迷宫中的最优路径与“通用性”判断（原图 1040×535）
#import "_kit.typ": *
#let W = 1040
#let H = 535
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle, pl) = (K.rect, K.txt, K.ln, K.arr, K.circle, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 左：网格迷宫（5×5 粗墙）
    txt(20, 40, [(一只)], size: 9.5pt)
    for r in range(5) { for c in range(5) {
      let x = 60 + c * 62; let y = 70 + r * 62
      rect(x, y, x + 62, y + 62, fill: white, stroke: st(ink, 0.9pt))
    }}
    // 蓝色障碍条
    for c in range(1, 4) { rect(60 + c * 62 + 4, 70 + 3 * 62 + 16, 60 + (c + 1) * 62 - 4, 70 + 3 * 62 + 48, fill: rgb("#2f3fa0"), stroke: none) }
    rect(60 + 3 * 62 + 20, 70 + 62, 60 + 3 * 62 + 44, 70 + 3 * 62, fill: rgb("#2f3fa0"), stroke: none)
    // 红色路径
    draw.line((K.P)(90, 100), (K.P)(330, 100), (K.P)(330, 260), (K.P)(245, 260), stroke: st(rgb("#e02020"), 1.4pt))
    // 右：两个折线图
    txt(480, 40, [(b) 速率的泛化], size: 9.5pt)
    for p in range(2) {
      let x0 = 470 + p * 260; let y0 = 110; let w = 210; let h = 200
      ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.9pt))
      ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.9pt))
      for c in range(3) {
        let col = if c == 0 { ink } else if c == 1 { rgb("#2a4ac0") } else { rgb("#d02020") }
        let pts = range(0, 21).map(i => { let t = i / 20.0; (x0 + 8 + t * (w - 16), y0 + h - 10 - (0.15 + 0.7 * t * (0.6 + c * 0.25)) * (h - 20)) })
        draw.line(..pts.map(q => (K.P)(q.at(0), q.at(1))), stroke: st(col, 1.1pt))
      }
      txt(x0 + w / 2, y0 + h + 26, if p == 0 { [试次] } else { [区组] }, size: 8pt)
    }
    txt(22, 432, [(c)], size: 9.5pt)
    txt(400, 400, [无. 的阻碍区组], size: 8.5pt)
  })
}
