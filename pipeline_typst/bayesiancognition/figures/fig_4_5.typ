// 图 4.5 —— 因果解释的四种刺激类型（原图 823×497）
#import "_kit.typ": *
#let W = 823
#let H = 497
#let K = kit(W, H, wcm: 13.0)
#let (rect, txt, ln, arr, circle, pl) = (K.rect, K.txt, K.ln, K.arr, K.circle, K.pl)
#set page(width: 13.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 四行：两列面板（a）cause /（b）common effect
    let row(y, title, colA, colB) = {
      txt(28, y + 12, title, size: 9pt, anchor: "west")
      for k in range(5) {
        let x = 160 + k * 62
        (K.polygon)(((x, y + 60), (x + 34, y + 12), (x + 68, y + 60)), fill: colA, stroke: st(rgb("#333333"), 0.8pt))
      }
      txt(160 + 5 * 62 + 20, y + 40, [→], size: 16pt)
      for k in range(5) {
        let x = 570 + k * 42
        (K.polygon)(((x, y + 60), (x + 22, y + 12), (x + 44, y + 60)), fill: colB, stroke: st(rgb("#333333"), 0.8pt))
      }
    }
    row(50, [(一只) 原因], rgb("#2f6f9f"), rgb("#d8a020"))
    row(160, [(b) 效应], rgb("#2f6f9f"), rgb("#d8a020"))
    row(270, [(c) 共同原因], rgb("#2f6f9f"), rgb("#d8a020"))
    row(380, [(d) 解释消除], rgb("#c04040"), rgb("#d8a020"))
    // 箭头与说明
    arr((120, 95), (150, 95), col: ink, t: 0.8pt); arr((480, 95), (560, 95), col: ink, t: 0.8pt)
    arr((120, 205), (150, 205), col: ink, t: 0.8pt); arr((480, 205), (560, 205), col: ink, t: 0.8pt)
    arr((120, 315), (150, 315), col: ink, t: 0.8pt); arr((480, 315), (560, 315), col: ink, t: 0.8pt)
    arr((120, 425), (150, 425), col: ink, t: 0.8pt); arr((480, 425), (560, 425), col: ink, t: 0.8pt)
  })
}
