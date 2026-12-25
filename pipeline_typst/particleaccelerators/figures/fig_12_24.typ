// =====================================================================
// 图 12.25  连续矩形扫描模拟（20 个步骤）
// 原图：fig_12_24.png（256×168 px）：小矩形在扫描区中逐步右移
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(256, 168, wcm: 8.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 256, 168, fill: white, stroke: none)
  // 扫描大框（均匀区），20 个步骤的细矩形从左到右排列（4 行 x 5 步）
  rect(26, 14, 250, 134, fill: rgb("#f4f4f4"), stroke: st(ink, 0.8pt))
  for i in range(0, 20) {
    let row = calc.floor(i / 5)
    let col = calc.rem(i, 5)
    let xx = 34 + col * 38 + row * 6
    let yy = 22 + row * 28
    rect(xx, yy, xx + 14, yy + 20, fill: rgb("#7ab0e0"), stroke: st(rgb("#1f4fa8"), 0.6pt))
  }
  txt(128, 148, [光栅扫描步长: 1 → 20], size: 6pt)
  txt(128, 6, [均匀区], size: 5.5pt)
  // 底部投影（均匀矩形密度）
  ln((26, 158), (250, 158), stroke: 0.6pt)
  ln((26, 146), (26, 164), stroke: 0.6pt)
  rect(70, 152, 206, 162, fill: rgb("#c8c8c8"), stroke: st(ink, 0.7pt))
})
