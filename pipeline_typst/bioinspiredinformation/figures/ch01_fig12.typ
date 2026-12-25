// =====================================================================
//  图 ch01_fig12 —— 布鲁姆认知层次金字塔（Remember → Create 六层）
//  原图：figures/ch01_fig12.png（685×282），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, teal

#let W = 685
#let kit = kit(685, 282, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 14.0cm, height: 282 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

// 金字塔几何：顶点 (342, 4)，底边 y = 278，左右底角 0 与 684
#let apex-x = 342
#let apex-y = 4
#let base-y = 278
#let half-w = 342
// 某高度 y 处金字塔半宽
#let hw(y) = half-w * (y - apex-y) / (base-y - apex-y)

#context canvas({
  draw.rect(P(0, 0), P(W, 282), fill: white, stroke: none)

  // 六个层级：y 区间、填充色、文字颜色
  let tiers = (
    (4, 48, rgb("#ececec"), rgb("#1a1a1a"), "创造"),
    (48, 94, rgb("#d2d2d2"), rgb("#1a1a1a"), "评估"),
    (94, 136, rgb("#b4b4b4"), rgb("#1a1a1a"), "分析"),
    (136, 174, rgb("#8e8e8e"), rgb("#1a1a1a"), "应用"),
    (174, 226, rgb("#6e6e6e"), rgb("#ffffff"), "理解"),
    (226, 278, rgb("#545454"), rgb("#ffffff"), "记忆"),
  )
  for (y0, y1, fc, tc, label) in tiers {
    let poly = ((apex-x, y0), (apex-x + hw(y0), y0), (apex-x + hw(y1), y1), (apex-x - hw(y1), y1), (apex-x - hw(y0), y0))
    pl(poly, close: true, fill: fc, stroke: st(rgb("#444444"), 0.6pt))
    txt(apex-x, (y0 + y1) / 2, label, size: 13pt, fill: tc)
  }
  // 外轮廓加粗
  pl(((apex-x, apex-y), (684, base-y), (0, base-y)), close: true, stroke: st(ink, 1.6pt))
})
