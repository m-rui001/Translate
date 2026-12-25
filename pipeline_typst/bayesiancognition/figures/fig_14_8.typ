// 图 14.8 —— 四类路径/规划问题（原图 454×454）
#import "_kit.typ": *
#let W = 454
#let H = 454
#let K = kit(W, H, wcm: 9.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 9.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 四个小迷宫屏幕 (a)-(d) 2×2
    for p in range(4) {
      let c = calc.rem(p, 2); let r = calc.quo(p, 2)
      let x0 = 36 + c * 204; let y0 = 56 + r * 190
      txt(x0, y0 - 22, [(] + ("一只","b","c","d").at(p) + ")", size: 9pt)
      rect(x0, y0, x0 + 170, y0 + 120, fill: rgb("#1a1a1a"), stroke: st(ink, 1.0pt))
      rect(x0 + 12, y0 + 18, x0 + 158, y0 + 52, fill: white, stroke: none)
      rect(x0 + 12, y0 + 60, x0 + 158, y0 + 78, fill: rgb("#2a2a2a"), stroke: none)
      rect(x0 + 12, y0 + 84, x0 + 140, y0 + 104, fill: white, stroke: none)
      // 终点
      rect(x0 + 142, y0 + 4, x0 + 160, y0 + 22, fill: rgb("#f0e020"), stroke: st(ink, 0.8pt))
      txt(x0 + 151, y0 + 13, [Ex], size: 5.5pt)
      // 路径箭头
      let path = if p == 0 { ((30, 70), (140, 70)) } else if p == 1 { ((30, 70), (30, 20), (140, 20)) } else if p == 2 { ((30, 70), (30, 20), (140, 20), (140, 70)) } else { ((30, 70), (30, 20), (140, 20), (140, 94)) }
      draw.line(..path.map(q => (K.P)(x0 + q.at(0), y0 + q.at(1))), stroke: st(white, 1.2pt), mark: (end: "stealth", scale: 0.35))
      txt(x0 + 30, y0 + 92, [S], size: 6pt)
    }
  })
}
