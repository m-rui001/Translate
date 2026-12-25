// =====================================================================
// 图 20.2 —— 环境是否产生了一个独一无二的“原初生命体”？
// 原图：figures/fig_20.2.png（947×604）
// 标题：Did a favorable environment generate a one-&-only single progenote?
// 上部：All living things → (Last Universal Common Ancestor) (LUCA)；
// 下部：左侧 3 个灭绝的小树（multiple extinctions），右侧 1 个延续至今的树；
//       底部：multiple ‘first cells’, multiple life origins?。
// 纯 CeTZ 折线树形图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 947
#let H = 604
#let k = kit(W, H, wcm: 13.5)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.22pt, lang: "zh", region: "cn")

#let branch-st = st(ink, 2pt)

// 小树：root 在 (x, ry)，向上分出 5 个末枝 + 2 个中途终止的短枝（灭绝）
#let small-tree(root-x, root-y, h, seed) = {
  ln((root-x, root-y), (root-x, root-y - h * 0.82), stroke: branch-st)
  let pal = ((-1, 0.34), (1, 0.28), (-1, 0.62), (1, 0.56), (0, 0.78))
  for (s, f) in pal {
    let by = root-y - h * f
    let ex = root-x + s * (34 + 6 * calc.sin(seed + f * 3))
    let ey = by - h * 0.20
    ln((root-x, by), (ex, ey), stroke: st(ink, 1.8pt))
    ln((ex, ey), (ex - 10, ey - 14), stroke: st(ink, 1.6pt))
    ln((ex, ey), (ex + 9, ey - 12), stroke: st(ink, 1.6pt))
  }
  // 两个中途终止的小支（短黑线，表示灭绝谱系）
  for (s, f) in ((-1, 0.44), (1, 0.48)) {
    let by = root-y - h * f
    ln((root-x, by), (root-x + s * 18, by - 8), stroke: st(ink, 1.5pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题两行 ----------------
  txt(474, 34, [有利的环境是否产生了], size: 8.99pt, weight: "bold")
  txt(474, 84, [唯一的一个祖先？], size: 8.99pt, weight: "bold")

  // ---------------- 上部：All living things ----------------
  txt(474, 132, [所有生物], size: 6.67pt, weight: "bold")
  // 虚线（推测的祖先来源）与实线
  ln((474, 148), (474, 174), stroke: st(ink, 2pt, dash: (2.4pt, 3.2pt)))
  ln((474, 182), (474, 232), stroke: branch-st)
  // LUCA 标注
  txt(474, 244, [（最后普遍共同祖先）], size: 6.38pt, weight: "regular", style: "italic")
  txt(474, 274, [(LUCA)], size: 6.38pt, weight: "bold", style: "italic")
  ln((474, 292), (474, 330), stroke: branch-st)
  // 从 LUCA 向下分叉到右侧延续树
  ln((474, 330), (548, 378), stroke: branch-st)

  // ---------------- 左侧三棵小树 ----------------
  small-tree(78, 478, 128, 0.3)
  small-tree(232, 478, 132, 1.1)
  small-tree(372, 478, 122, 2.4)
  txt(140, 300, [多次灭绝], size: 6.67pt, weight: "bold")

  // ---------------- 右侧较大树（延续至今的谱系） ----------------
  let r = (552, 478)
  ln((r.at(0), r.at(1)), (r.at(0), 388), stroke: branch-st)
  // 向上分叉成左右两支
  ln((552, 402), (505, 352), stroke: branch-st)
  ln((552, 402), (606, 344), stroke: branch-st)
  // 左支末梢
  ln((505, 352), (480, 316), stroke: st(ink, 1.8pt))
  ln((480, 316), (470, 296), stroke: st(ink, 1.6pt))
  ln((480, 316), (492, 292), stroke: st(ink, 1.6pt))
  ln((505, 352), (524, 306), stroke: st(ink, 1.8pt))
  ln((524, 306), (518, 284), stroke: st(ink, 1.6pt))
  // 右支末梢
  ln((606, 344), (634, 306), stroke: st(ink, 1.8pt))
  ln((634, 306), (646, 288), stroke: st(ink, 1.6pt))
  ln((634, 306), (624, 282), stroke: st(ink, 1.6pt))
  ln((606, 344), (596, 300), stroke: st(ink, 1.8pt))
  ln((596, 300), (590, 280), stroke: st(ink, 1.6pt))
  // 右侧标注（位于树右侧上方）
  txt(700, 292, [多个], size: 6.67pt, weight: "bold", anchor: "west")
  txt(700, 318, [消光], size: 6.67pt, weight: "bold", anchor: "west")

  // ---------------- 底部说明 ----------------
  txt(474, 548, [多个“第一个细胞”，多个生命起源？], size: 7.54pt, weight: "bold")
})
