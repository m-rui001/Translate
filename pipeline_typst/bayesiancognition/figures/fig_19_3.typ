// 图 19.3 —— 序列/类别学习中的试次与反馈结构（原图 1036×379）
#import "_kit.typ": *
#let W = 1036
#let H = 379
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 五个阶段方框与箭头
    let names = ([线索], [延迟], [目标], [反应], [反馈])
    for i in range(5) {
      let x = 60 + i * 190
      rect(x, 110, x + 140, 230, fill: white, stroke: st(ink, 1.1pt), radius: 10pt)
      txt(x + 70, 84, names.at(i), size: 9.5pt)
      if i < 4 { arr((x + 144, 170), (x + 184, 170), col: ink, t: 1.2pt, scale: 0.5) }
    }
    txt(520, 300, [时间], size: 9.5pt)
  })
}
