// 图 12.3 —— 基于特征的相似性与类别归纳（原图 1035×880）
#import "_kit.typ": *
#let W = 1035
#let H = 880
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 上：特征空间中的点与边界示意
    txt(30, 40, [(一只) 特征空间], size: 9.5pt)
    let x0 = 80; let y0 = 70; let w = 860; let h = 320
    rect(x0, y0, x0 + w, y0 + h, fill: white, stroke: st(ink, 0.9pt))
    // 两类点
    for i in range(30) {
      let u = calc.rem(i * 67 + 13, 101) / 101.0
      let v = calc.rem(i * 37 + 29, 97) / 97.0
      circle(x0 + 60 + u * 330, y0 + 40 + v * 220, 3, fill: rgb("#2a4ac0"), stroke: none)
      circle(x0 + 470 + v * 330, y0 + 50 + u * 220, 3, fill: rgb("#d02020"), stroke: none)
    }
    ln((x0 + 420, y0 + 20), (x0 + 440, y0 + h - 20), stroke: st(ink, 1.0pt))
    txt(x0 + 160, y0 + 300, [类别一只], size: 9pt, fill: rgb("#2a4ac0"))
    txt(x0 + 640, y0 + 300, [类别 B], size: 9pt, fill: rgb("#d02020"))
    // 下：三个归纳判断面板 (b)(c)(d)
    let panels = ([相似度], [类别], [归纳强度])
    for p in range(3) {
      let px = 50 + p * 330
      txt(px + 140, 470, panels.at(p), size: 9pt)
      let yb = 800; let yt = 530
      ln((px, yb), (px + 280, yb), stroke: st(ink, 0.9pt))
      ln((px, yb), (px, yt), stroke: st(ink, 0.9pt))
      for g in range(4) {
        let hh = 60 + calc.rem(g * 29 + p * 23 + 5, 140)
        rect(px + 24 + g * 62, yb - hh, px + 60 + g * 62, yb, fill: rgb("#333333"), stroke: none)
        ln((px + 42 + g * 62, yb - hh - 8), (px + 42 + g * 62, yb - hh + 3), stroke: st(ink, 0.7pt))
      }
    }
  })
}
