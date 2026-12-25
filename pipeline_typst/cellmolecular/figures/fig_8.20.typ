// =====================================================================
// 图 8.20 —— 大肠杆菌接合的另一种结果：F+ → F+ 或 Hfr 菌株
// 原图：figures/fig_8.20.png（1064×681）
// 左侧 F+ 与 F- 接合；右上是 F 质粒进入后受体仍为 F+（含两个质粒）；
// 右下是 F 质粒整合入染色体，成为 Hfr 菌株。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1064
#let H = 681
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.68pt, lang: "zh", region: "cn")

#let yellow = rgb("#f7ec5a")
#let redc = rgb("#e02020")

#let cell(x0, y0, w, h, cx, cy, spacing) = {
  rect(x0, y0, x0 + w, y0 + h, fill: yellow, stroke: st(ink, 1.5pt), radius: 16pt)
  rect(x0 + 5, y0 + 5, x0 + w - 5, y0 + h - 5, fill: none, stroke: st(ink, 0.8pt), radius: 12pt)
  circle(cx, cy, spacing, fill: none, stroke: st(ink, 1.6pt))
  circle(cx, cy, spacing - 10, fill: none, stroke: st(ink, 1.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  draw.content(P(360, 40), anchor: "center", text(size: 11.49pt, weight: "bold")[
    Alternate Results of #text(style: "italic")[大肠杆菌] conjugation
  ])

  // ---------------- 左侧：接合的 F+/F- ----------------
  draw.content(P(100, 108), anchor: "north", text(size: 7.81pt, weight: "bold", style: "italic")[
    One F plasmid strand linearizes, \ begins transfer through tube...
  ])
  cell(10, 165, 135, 265, 78, 250, 44)
  cell(160, 180, 135, 265, 228, 265, 44)
  // 供体质粒与转移链
  circle(78, 350, 17, fill: none, stroke: st(ink, 1.6pt))
  circle(78, 350, 10, fill: none, stroke: st(redc, 1.6pt))
  ln((100, 345), (200, 345), stroke: st(redc, 2.2pt))
  txt(102, 330, [5′], size: 6.9pt, weight: "bold")
  txt(190, 358, [3′], size: 6.9pt, weight: "bold")
  txt(78, 415, [F+菌株], size: 7.36pt, weight: "bold")
  txt(230, 415, [F−菌株], size: 7.36pt, weight: "bold")
  // 复制中标注
  txt(130, 452, [正在边走边复制！], size: 8.27pt, weight: "bold", style: "italic")
  poly(((100, 468), (160, 455), (230, 438)), stroke: st(ink, 2pt))

  // ---------------- 中间 OR ----------------
  txt(530, 318, [OR,], size: 14.71pt, weight: "bold")

  // 长箭头：到右上 / 右下
  arr((300, 300), (705, 145), t: 3pt, scale: 0.6)
  arr((300, 320), (705, 450), t: 3pt, scale: 0.6)

  // 箭头上斜排文字
  txt(510, 195, [一个质粒拷贝保留在F+细胞中，\而另一个最终进入F−细胞], size: 8.27pt, weight: "bold", angle: -17deg)
  txt(510, 460, [一个质粒拷贝保留在F+细胞中，\而F−细胞中的拷贝整合到\细菌染色体], size: 8.27pt, weight: "bold", angle: 16deg)

  // ---------------- 右上：F+ / F+ ----------------
  cell(715, 5, 125, 215, 777, 92, 40)
  cell(855, 5, 125, 215, 917, 92, 40)
  // 两个菌各含 (2)(1) 个质粒
  circle(777, 145, 16, fill: none, stroke: st(ink, 1.5pt))
  circle(777, 145, 9, fill: none, stroke: st(redc, 1.5pt))
  circle(790, 165, 16, fill: none, stroke: st(ink, 1.5pt))
  circle(790, 165, 9, fill: none, stroke: st(redc, 1.5pt))
  circle(917, 145, 16, fill: none, stroke: st(ink, 1.5pt))
  circle(917, 145, 9, fill: none, stroke: st(redc, 1.5pt))
  txt(777, 242, [F+菌株], size: 6.9pt, weight: "bold")
  txt(917, 242, [F+菌株], size: 6.9pt, weight: "bold")
  draw.content(P(700, 262), anchor: "north", text(size: 6.9pt, weight: "bold")[
    Having acquired an F plasmid, the former
  ])
  draw.content(P(738, 288), anchor: "north", text(size: 6.9pt, weight: "bold")[
    F− strain is now a donor (F+) strain cell.
  ])

  // ---------------- 右下：F+ / Hfr ----------------
  cell(715, 340, 125, 215, 777, 428, 40)
  cell(855, 340, 125, 215, 917, 428, 40)
  // 左侧 F+ 菌含质粒
  circle(777, 480, 16, fill: none, stroke: st(ink, 1.5pt))
  circle(777, 480, 9, fill: none, stroke: st(redc, 1.5pt))
  // 右侧 Hfr：质粒整合入染色体（红色弧段）
  curve(((890, 400), (917, 390), (944, 400)), stroke: st(redc, 4pt))
  txt(777, 570, [F+菌株], size: 6.9pt, weight: "bold")
  txt(917, 570, [Hfr菌株], size: 6.9pt, weight: "bold")
  draw.content(P(700, 592), anchor: "north", text(size: 6.9pt, weight: "bold")[
    Having integrated the F plasmid, the
  ])
  draw.content(P(700, 618), anchor: "north", text(size: 6.9pt, weight: "bold")[
    former F− strain is now an Hfr strain cell.
  ])
})
