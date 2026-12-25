// 图 12.2 —— 语义网络/类别结构：节点与边（原图 830×586）
#import "_kit.typ": *
#let W = 830
#let H = 586
#let K = kit(W, H, wcm: 13.0)
#let (rect, txt, ln, circle, ellipse) = (K.rect, K.txt, K.ln, K.circle, K.ellipse)
#set page(width: 13.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let node(x, y, s) = { (K.ellipse)(x, y, 46, 26, fill: white, stroke: st(ink, 1.1pt)); txt(x, y, s, size: 9pt) }
    // 顶层与中层节点
    node(410, 80, [动物])
    node(220, 220, [哺乳动物]); node(590, 220, [鸟])
    node(110, 380, [狗]); node(320, 380, [猫]); node(510, 380, [知更鸟]); node(700, 380, [鹰])
    node(110, 520, [贵宾犬]); node(320, 520, [连体])
    for (a, b) in (((410, 106), (220, 194)), ((410, 106), (590, 194)), ((220, 246), (110, 354)), ((220, 246), (320, 354)), ((590, 246), (510, 354)), ((590, 246), (700, 354)), ((110, 406), (110, 494)), ((320, 406), (320, 494))) {
      ln(a, b, stroke: st(ink, 0.9pt))
    }
    // 特征标注
    txt(292, 150, [有毛], size: 7.5pt, angle: 62deg); txt(512, 150, [有羽毛], size: 7.5pt, angle: -62deg)
    txt(150, 310, [barks], size: 7.5pt, angle: 62deg); txt(280, 310, [meows], size: 7.5pt, angle: -62deg)
    txt(130, 462, [curly], size: 7pt); txt(340, 462, [色点], size: 7pt)
  })
}
