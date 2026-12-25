// 图 18.1 —— 五个理论假设及其模型/数据对应（原图 840×672）
#import "_kit.typ": *
#let W = 840
#let H = 672
#let K = kit(W, H, wcm: 13.0)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 13.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let items = (
      ([$Q(x) < Q(y) <-> D_1(x) < D_1(y)$], [1]),
      ([$Q(x) < Q(y) <-> D_2(x) < D_2(y)$], [2]),
      ([$Q(x) < Q(y) <-> D_3(x) < D_3(y)$], [3]),
      ([$Q(x) < Q(y) <-> D_4(x) < D_4(y)$], [4]),
      ([$Q(x) < Q(y) <-> D_5(x) < D_5(y)$], [5])
    )
    for (i, (s, n)) in items.enumerate() {
      let y = 80 + i * 112
      txt(60, y, s, size: 9.5pt, anchor: "west")
      txt(760, y, n, size: 9pt)
      if i < 4 { arr((420, y + 18), (420, y + 78), col: ink, t: 0.9pt, scale: 0.45) }
    }
  })
}
