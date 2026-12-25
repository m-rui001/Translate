// =====================================================================
// 图 1.29 —— MHC I 类与 MHC II 类分子的结构域组成及其在细胞膜上的分布
// 原图：1.29.jpg（792×342）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 792
#let H = 342
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let mhc1-l = rgb("#d8c2e4")
#let mhc1-l-d = rgb("#7a5a94")
#let mhc1-d = rgb("#b08cc8")
#let mhc2-o = rgb("#f0c070")
#let mhc2-o-d = rgb("#b08030")

// 圆角矩形
#let rr(x0, y0, x1, y1, fill, edge, r: 5pt) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: st(edge, 1.3pt), radius: r)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 背景：胞外液（上）与胞质（下）----
  draw.rect(P(0, 0), P(W, 180), fill: rgb("#f6f6f6"), stroke: none)
  draw.rect(P(0, 270), P(W, H), fill: rgb("#faf6e8"), stroke: none)

  // ---- 磷脂双分子层（水平横贯全图）----
  // 尾部（疏水脂肪酸链）
  for row in (0, 1) {
    let ybase = if row == 0 { 208 } else { 248 }
    let dir = if row == 0 { 1 } else { -1 }
    for i in range(80) {
      let x = 8 + i * 9.8
      // 两条波浪尾
      curve(((x - 1.5, ybase), (x - 2.5, ybase + dir * 6), (x - 0.5, ybase + dir * 12), (x - 2, ybase + dir * 17)),
            stroke: st(rgb("#b8a878"), 1.1pt))
      curve(((x + 1.5, ybase), (x + 2.5, ybase + dir * 6), (x + 0.5, ybase + dir * 12), (x + 2, ybase + dir * 17)),
            stroke: st(rgb("#b8a878"), 1.1pt))
    }
  }
  // 头部（浅棕色小圆）
  for row in (0, 1) {
    let y = if row == 0 { 204 } else { 252 }
    for i in range(80) {
      let x = 8 + i * 9.8
      circle(x, y, 4.6, fill: rgb("#e8d8b0"), stroke: st(rgb("#a89260"), 1pt))
    }
  }

  // ================= 左：MHC I 类 =================
  // α3 结构域（跨膜，深紫）
  rr(238, 140, 274, 214, mhc1-d, mhc1-l-d)
  txt(256, 180, [α3], size: 8.4pt, fill: white)
  // α2、α1（顶部两个浅紫域）
  rr(236, 96, 270, 138, mhc1-l, mhc1-l-d)
  txt(253, 117, [α2], size: 8.4pt)
  rr(272, 96, 306, 138, mhc1-l, mhc1-l-d)
  txt(289, 117, [α1], size: 8.4pt)
  // β2 微球蛋白（橙色椭圆）
  let bg = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    (322 + 17 * calc.cos(t), 166 + 24 * calc.sin(t))
  })
  curve(bg, fill: mhc2-o, stroke: st(mhc2-o-d, 1.4pt), close: true)
  // 标注
  txt(306, 34, [MHC I 类], size: 9.2pt)
  txt(268, 78, [抗原], size: 8.2pt)
  txt(268, 94, [结合槽], size: 8.2pt)
  draw.line(P(304, 84), P(278, 100), stroke: st(ink, 1.1pt))
  txt(356, 152, [β2 微球蛋白], size: 8.4pt, anchor: "west")
  txt(306, 276, [所有有核], size: 8.4pt)
  txt(306, 294, [体细胞], size: 8.4pt)

  // ================= 右：MHC II 类 =================
  // β1（左上浅紫）、α1（右上橙）
  rr(620, 100, 652, 140, mhc1-l, mhc1-l-d)
  txt(636, 120, [β1], size: 8.4pt)
  rr(655, 96, 690, 144, mhc2-o, mhc2-o-d)
  txt(672, 120, [α1], size: 8.4pt)
  // β2（左下紫）、α2（右下橙）
  rr(620, 142, 652, 214, mhc1-d, mhc1-l-d)
  txt(636, 180, [β2], size: 8.4pt, fill: white)
  rr(656, 142, 690, 214, mhc2-o, mhc2-o-d)
  txt(672, 180, [α2], size: 8.4pt)
  // 标注
  txt(682, 34, [MHC II 类], size: 9.2pt)
  txt(618, 78, [抗原], size: 8.2pt)
  txt(618, 94, [结合槽], size: 8.2pt)
  draw.line(P(664, 86), P(648, 104), stroke: st(ink, 1.1pt))
  txt(682, 276, [巨噬细胞、树突状], size: 8.4pt)
  txt(682, 294, [细胞和 B 细胞], size: 8.4pt)

  // ================= 左侧区域标注 =================
  txt(18, 20, [细胞外液], size: 8.6pt, anchor: "west")
  // 膜括号
  draw.line(P(138, 186), P(122, 186), P(122, 268), P(138, 268), stroke: st(ink, 1.3pt))
  txt(18, 222, [磷脂双分子层], size: 8.6pt, anchor: "west")
  txt(18, 240, [（质膜）], size: 8.6pt, anchor: "west")
  txt(18, 318, [细胞质], size: 8.6pt, anchor: "west")
})
