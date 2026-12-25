// 图 20.1 —— 领域内/跨领域因果框架理论与故事书证据（原图 1039×812）
#import "_kit.typ": *
#let W = 1039
#let H = 812
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle, pl) = (K.rect, K.txt, K.ln, K.arr, K.circle, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let red = rgb("#c02020")
    // 左上框架理论
    txt(20, 82, [框架理论], size: 11pt, anchor: "west")
    arr((110, 112), (110, 216), col: ink, t: 1.4pt, scale: 0.55)
    txt(96, 246, [假设空间], size: 11pt)
    txt(80, 286, [先验 P($h_n$)], size: 10.5pt)
    txt(54, 424, [似然 P(D|$h_n$)], size: 10.5pt)
    txt(54, 466, [$= product_m P(d_m | h)$], size: 10.5pt)
    arr((110, 520), (110, 636), col: ink, t: 1.4pt, scale: 0.55)
    txt(96, 664, [证据], size: 11pt); txt(96, 686, [(故事书)], size: 9pt)
    // 右上框
    rect(388, 48, 730, 156, fill: white, stroke: st(ink, 1.0pt))
    txt(404, 74, [域内原因], size: 9.5pt, anchor: "west"); txt(610, 74, [$arrow.r$ 效应 = p], size: 9.5pt, anchor: "west")
    txt(404, 104, [跨域原因], size: 9.5pt, anchor: "west", fill: red); txt(610, 104, [$arrow.r$ 效应 = q], size: 9.5pt, anchor: "west")
    txt(404, 134, [Whereby p > q], size: 9.5pt, anchor: "west")
    // 假设空间 4 个框
    txt(526, 236, [跨域示例], size: 11pt)
    let hyp(x, y, num, kind) = {
      rect(x, y, x + 154, y + 96, fill: white, stroke: st(ink, 1.0pt))
      for i in range(5) {
        let cx = x + 20 + i * 28
        if kind == 0 { circle(cx, y + 20, 8, fill: white, stroke: st(ink, 1.0pt)) }
        else { circle(cx, y + 20, 8, fill: white, stroke: st(ink, 1.0pt)) }
        if i == 4 { circle(cx, y + 20, 8, fill: rgb("#f4d0d0"), stroke: st(red, 1.0pt)) }
      }
      txt(x + 70, y + 70, [$h_#num$], size: 11pt)
      // 顶部概率标注
      txt(x + 76, y - 8, if kind == 0 { [(1-p)(1-p)(1-p)(1-p)...(1-q)] } else { [(p)(p)(p)(p)...(q)] }, size: 5.6pt)
    }
    hyp(298, 268, 1, 0); hyp(458, 268, 2, 0); hyp(618, 268, 3, 0); hyp(830, 268, 256, 1)
    // 框内圆与箭头
    circle(375, 332, 9, fill: white, stroke: st(ink, 1.0pt))
    circle(520, 332, 9, fill: white, stroke: st(ink, 1.0pt)); ln((512, 288), (520, 322), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.35))
    circle(676, 332, 9, fill: white, stroke: st(ink, 1.0pt)); ln((668, 288), (676, 322), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.35))
    circle(892, 330, 9, fill: white, stroke: st(ink, 1.0pt))
    for i in range(4) { ln((848 + i * 26, 288), (892, 320), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.3)) }
    ln((908, 288), (900, 320), stroke: st(red, 0.9pt), dash: (2pt, 2pt), mark: (end: "stealth", scale: 0.3))
    txt(790, 352, [⋯], size: 14pt)
    // 下半：故事书证据
    txt(344, 540, [域内], size: 10.5pt); txt(700, 540, [跨域], size: 10.5pt, fill: red)
    ln((344, 550), (470, 550), stroke: st(ink, 0.9pt)); ln((730, 550), (860, 550), stroke: st(red, 0.9pt))
    txt(196, 584, [Baseline], size: 10pt); txt(196, 606, [条件], size: 10pt)
    txt(196, 664, [证据], size: 10pt); txt(196, 686, [条件], size: 10pt)
    // 两排小书封面
    let book(x, y) = {
      rect(x, y, x + 110, y + 84, fill: rgb("#f8f8f8"), stroke: st(ink, 0.8pt), radius: 4pt)
      // 书上小插画（蓝/棕小动物）
      rect(x + 12, y + 12, x + 44, y + 40, fill: rgb("#c8d4e8"), stroke: st(rgb("#8a9ab0"), 0.6pt))
      circle(x + 32, y + 26, 7, fill: rgb("#e8b090"))
      rect(x + 60, y + 16, x + 92, y + 44, fill: rgb("#e8e0c8"), stroke: st(rgb("#a09880"), 0.6pt))
      circle(x + 78, y + 30, 7, fill: rgb("#c8a070"))
      ln((x + 14, y + 56), (x + 96, y + 56), stroke: st(rgb("#777"), 0.6pt))
      ln((x + 14, y + 68), (x + 82, y + 68), stroke: st(rgb("#777"), 0.6pt))
    }
    book(326, 570); book(720, 570)
    txt(378, 668, [一只,B $arrow.r$ 效应], size: 8.5pt)
    txt(740, 668, [一只,B $arrow.r$ 效应], size: 8.5pt)
    for (i, x) in (232, 370, 500).enumerate() { book(x, 700) }
    book(760, 700); book(860, 700)
    txt(290, 796, [一只,B $arrow.r$ 效应], size: 8pt); txt(410, 796, [一只,C $arrow.r$ 效应], size: 8pt); txt(530, 796, [一只,D $arrow.r$ 效应], size: 8pt)
    txt(800, 796, [一只,B $arrow.r$ 效应], size: 8pt); txt(895, 796, [一只,C $arrow.r$ 效应], size: 8pt)
    txt(470, 732, [⋯], size: 14pt)
  })
}
