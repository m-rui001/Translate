// 图 13.11 —— 信念树、计算成本与外部奖励的计划评估（原图 810×287）
#import "_kit.typ": *
#let W = 810
#let H = 287
#let K = kit(W, H, wcm: 13.5)
#let (rect, txt, ln, arr, circle, ellipse) = (K.rect, K.txt, K.ln, K.arr, K.circle, K.ellipse)
#set page(width: 13.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    txt(28, 56, [信念], size: 9.5pt)
    txt(96, 30, [认知成本], size: 9.5pt)
    txt(474, 30, [外部奖励], size: 9.5pt)
    let red = rgb("#c02020"); let green = rgb("#1a8a3a"); let blue = rgb("#2a4ac0")
    // 四个信念树圆圈
    let circ(x) = circle(x, 142, 58, fill: white, stroke: st(ink, 1.1pt))
    circ(110); circ(330); circ(560)
    // 菱形计划
    (K.polygon)(((704, 142), (790, 84), (802, 142), (716, 200)), fill: white, stroke: st(ink, 1.1pt))
    // 树状节点（根、左右子）
    let tree(x, y, cols) = {
      circle(x - 14, y + 20, 7, fill: cols.at(0), stroke: st(ink, 0.8pt))
      circle(x - 34, y - 10, 7, fill: rgb("#e8e8e8"), stroke: st(ink, 0.8pt))
      circle(x + 10, y - 14, 7, fill: cols.at(1), stroke: st(ink, 0.8pt))
      ln((x - 14, y + 20), (x - 34, y - 10), stroke: st(ink, 0.8pt)); ln((x - 14, y + 20), (x + 10, y - 14), stroke: st(ink, 0.8pt))
    }
    tree(110, 145, (rgb("#333333"), rgb("#e8e8e8")))
    tree(330, 145, (rgb("#333333"), rgb("#3a8a3a")))
    tree(560, 145, (rgb("#b02020"), rgb("#3a8a3a")))
    // 菱形内树（带黄色路径）
    tree(750, 145, (rgb("#b02020"), rgb("#3a8a3a")))
    draw.line((K.P)(725, 162), (K.P)(750, 150), (K.P)(760, 132), stroke: st(rgb("#e0b020"), 1.4pt), dash: (3pt, 2pt))
    // 箭头与成本/奖励标注
    arr((170, 142), (268, 142), col: ink, t: 1.4pt, scale: 0.6)
    txt(218, 112, [−1], size: 10pt, fill: red); txt(218, 186, [$C_0$], size: 10pt)
    draw.line((K.P)(392, 142), (K.P)(500, 142), stroke: st(ink, 1.4pt), dash: (3pt, 3pt), mark: (end: "stealth", scale: 0.5))
    txt(446, 112, [−1], size: 10pt, fill: red); txt(446, 186, [$C_1 ...$], size: 10pt)
    arr((620, 142), (706, 142), col: ink, t: 1.4pt, scale: 0.6)
    txt(664, 112, [+20], size: 10pt, fill: green)
    txt(662, 186, [$1$], size: 10pt)
    txt(44, 242, [计算], size: 9.5pt)
    txt(226, 242, [展开节点], size: 9.5pt)
    txt(382, 242, [展开节点], size: 9.5pt)
    txt(620, 242, [执行规划], size: 9.5pt)
  })
}
