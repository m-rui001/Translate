// =====================================================================
// 图 2.93 —— 透明质酸酶（hyaluronidase）降解细胞间质中的透明质酸，
//             使细菌得以在细胞间隙扩散
// 原图：2.93.png（720×284）
// 布局：(a) 紧密排列的上皮细胞（透明质酸连接）；
//       (b) 细菌分泌透明质酸酶，透明质酸被分解，细胞间隙扩大、细菌穿透。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 720
#let H = 284
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

#let cellc = rgb("#f6e4b4")
#let cell-l = rgb("#fbeec8")
#let cellb = rgb("#9a7ab8")
#let nuc = rgb("#9a7ab8")
#let nuc-l = rgb("#c8b0dc")
#let cyan = rgb("#4ac8d8")
#let red = rgb("#e85040")

// 一个上皮细胞（圆角方形 + 紫色核）
#let epi(cx, cy, w: 66, h: 96, gap: false) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: cellc, stroke: st(cellb, 3pt), radius: 9pt)
  // 上缘浅色高光
  draw.rect(P(cx - w / 2 + 6, cy - h / 2 + 5), P(cx + w / 2 - 6, cy - h / 2 + 22), fill: cell-l, stroke: none, radius: 5pt)
  // 细胞核
  circle(cx, cy + 10, 16, fill: nuc, stroke: st(rgb("#6a4a90"), 1.4pt))
  circle(cx - 4, cy + 5, 6, fill: nuc-l, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  txt(18, 72, [外部], size: 8.4pt, anchor: "west")
  txt(18, 260, [内部], size: 8.4pt, anchor: "west")
  for cx in (54, 128, 202, 278) { epi(cx, 146, w: 68, h: 88) }
  // 细胞间透明质酸细丝（在细胞上边缘之间连接）
  for (x0, x1) in ((19, 21), (88, 94), (162, 168), (236, 244)) {
    // 垂直小间隙处的高亮（细线）
  }
  txt(228, 78, [透明质酸], size: 8.4pt)
  draw.line(P(262, 86), P(250, 104), stroke: st(ink, 1.4pt))
  txt(294, 250, [细胞核], size: 8.4pt)
  draw.line(P(306, 240), P(286, 172), stroke: st(ink, 1.4pt))
  txt(241, 272, [(a)], size: 8.8pt)

  // ================= (b) =================
  // 三个细胞，中间有较大间隙（第 2、3 细胞之间）
  epi(462, 150, w: 66, h: 96)
  epi(534, 150, w: 66, h: 96)
  epi(650, 150, w: 70, h: 96)
  // 背景上下渐变带
  // 透明质酸酶（青色小圆）与分解片段（红色小点）
  for i in range(46) {
    let x = 398 + calc.rem(i * 61.3, 240)
    let y = 56 + calc.rem(i * 37.7, 52)
    if i < 24 {
      circle(x, y, 3.4, fill: cyan, stroke: st(rgb("#1a8a98"), 1pt))
    } else {
      circle(x, y, 2.6, fill: red, stroke: st(rgb("#a82018"), 0.8pt))
    }
  }
  // 细胞间隙（第 2、3 细胞之间）中的大量青色/红色小点，向下穿透
  for i in range(34) {
    let x = 570 + calc.rem(i * 23.7, 28)
    let y = 108 + calc.rem(i * 13.3, 120)
    if calc.rem(i, 3) == 0 {
      circle(x, y, 2.6, fill: red, stroke: st(rgb("#a82018"), 0.8pt))
    } else {
      circle(x, y, 3.2, fill: cyan, stroke: st(rgb("#1a8a98"), 1pt))
    }
  }
  // 上表面铺满的一层小点
  for i in range(50) {
    let x = 410 + calc.rem(i * 17.3, 220)
    let y = 86 + 6 * calc.sin(i * 0.9)
    circle(x, y, 2.8, fill: cyan, stroke: st(rgb("#1a8a98"), 0.8pt))
  }
  // 标注
  txt(462, 36, [透明质酸酶], size: 8.4pt)
  draw.line(P(470, 46), P(488, 84), stroke: st(ink, 1.4pt))
  draw.line(P(510, 46), P(566, 100), stroke: st(ink, 1.4pt))
  txt(560, 16, [细菌], size: 8.4pt)
  draw.line(P(592, 24), P(580, 60), stroke: st(ink, 1.4pt))
  draw.line(P(610, 24), P(626, 96), stroke: st(ink, 1.4pt))
  txt(620, 272, [(b)], size: 8.8pt)
})
