// 图 5.13 —— 序贯重要性采样/粒子滤波的粒子演化（原图 696×329）
#import "_kit.typ": *
#let W = 696
#let H = 329
#let K = kit(W, H, wcm: 13.0)
#let (rect, txt, circle) = (K.rect, K.txt, K.circle)
#set page(width: 13.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 粒子盒子 t=0
    let box(x, y, w, h, label, dots, circled) = {
      rect(x, y, x + w, y + h, fill: white, stroke: st(ink, 1.5pt), radius: 12pt)
      txt(x + w / 2, y - 16, label, size: 10pt)
      for (dx, dy) in dots { circle(x + dx, y + dy, 4.5, fill: ink, stroke: none) }
      for (dx, dy) in circled {
        circle(x + dx, y + dy, 7.5, stroke: st(rgb("#e02020"), 1.4pt))
        circle(x + dx, y + dy, 4.3, fill: ink, stroke: none)
      }
    }
    box(22, 70, 190, 160, [$t = 0$], ((48, 42), (72, 60), (108, 48), (130, 88), (48, 116), (92, 140), (150, 44)), ((30, 60), (152, 54), (100, 90), (58, 140)))
    box(138, 118, 190, 160, [$t = 1$], ((48, 42), (100, 54), (140, 90), (60, 110), (120, 138), (160, 120)), ())
    // 灰色小箭头/移动虚线
    for (x, y) in ((178, 160), (222, 180), (268, 168), (196, 218), (302, 232)) {
      txt(x, y, [→], size: 10pt, fill: rgb("#666666"))
    }
    box(246, 162, 190, 155, [$t = 2$], ((48, 42), (100, 54), (160, 78), (56, 110), (120, 138), (160, 130)), ())
    txt(462, 240, [• • •], size: 15pt)
    box(482, 146, 186, 160, [$t = n$], ((48, 50), (90, 42), (140, 64), (58, 110), (142, 120), (76, 140), (118, 150)), ((108, 84),))
    txt(116, 90, [?], size: 12pt, fill: rgb("#e02020"))
  })
}
