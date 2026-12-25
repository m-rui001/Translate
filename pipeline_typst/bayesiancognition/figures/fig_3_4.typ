// 图 3.4 —— 数据与假设的对数概率分解示意（原图 619×521）
// 左侧竖直框为数据块 Data 对应的 log P(d|h)，右侧为逐块 hypotheses 及求和。
#import "_kit.typ": *
#let W = 619
#let H = 521
#let K = kit(W, H, wcm: 11.5)
#let (P, ln, txt, rect, pl) = (K.P, K.ln, K.txt, K.rect, K.pl)
#set page(width: 11.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let f = 1.0pt
    // 左框
    rect(51, 104, 289, 474, fill: white, stroke: st(ink, f))
    // 内部分隔线
    for y in (199, 286, 382, 424) { ln((51, y), (289, y), stroke: st(ink, 0.9pt)) }
    txt(171, 86, [假设], size: 11pt)
    txt(168, 322, $log P(d|h)$, size: 10.5pt)
    txt(27, 286, [数据], size: 11pt, angle: -90deg)
    // 右列框
    let rbox(y, s) = {
      rect(359, y, 601, y + 31, fill: white, stroke: st(ink, f))
      txt(480, y + 16, s, size: 10pt)
    }
    txt(480, 66, [假设], size: 11pt)
    rbox(74, $log P(h)$)
    rbox(174, $log P(d_1 | h)$)
    rbox(264, $log P(d_2 | h)$)
    rbox(340, $log P(d_3 | h)$)
    rbox(458, $log P(d|h) + log P(h)$)
    // 加号与等号
    txt(480, 143, [+], size: 13pt); txt(480, 236, [+], size: 13pt)
    txt(480, 314, [+], size: 13pt); txt(480, 420, [=], size: 13pt)
    // 指示箭头（由左框指向右侧对应项）
    let arrow(a, b, y) = {
      draw.line(P(a, y), P(b - 14, y), stroke: st(rgb("#555555"), 1.2pt), fill: rgb("#9a9a9a"))
      draw.line(P(a, y), P(b, y), stroke: st(rgb("#555555"), 1.2pt), fill: rgb("#9a9a9a"))
      (K.polygon)(((b - 16, y - 10), (b, y), (b - 16, y + 10)), fill: rgb("#9a9a9a"), stroke: st(rgb("#555555"), 1.0pt))
    }
    arrow(289, 359, 190); arrow(289, 359, 278); arrow(289, 359, 358)
  })
}
