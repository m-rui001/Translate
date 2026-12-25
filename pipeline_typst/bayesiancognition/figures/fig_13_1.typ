// 图 13.1 —— 计划/意图推断的三个层级（原图 1040×361）
#import "_kit.typ": *
#let W = 1040
#let H = 361
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 三列框：目标/行动/运动
    let cols = ([目标], [动作], [运动])
    for c in range(3) {
      let x0 = 60 + c * 330
      rect(x0, 60, x0 + 220, 320, fill: rgb("#f4f4f4"), stroke: st(ink, 1.0pt), radius: 10pt)
      txt(x0 + 110, 38, cols.at(c), size: 11pt)
      for i in range(4) {
        let y = 100 + i * 52
        (K.ellipse)(x0 + 110, y, 72, 19, fill: white, stroke: st(ink, 0.9pt))
        txt(x0 + 110, y, [层级 ] + str(c + 1) + [.] + str(i + 1), size: 8.5pt)
      }
    }
    for c in range(2) {
      let x1 = 280 + c * 330; let x2 = 390 + c * 330
      arr((x1, 180), (x2, 180), col: ink, t: 1.2pt, scale: 0.5)
      arr((x2, 240), (x1, 240), col: ink, t: 1.2pt, scale: 0.5)
    }
  })
}
