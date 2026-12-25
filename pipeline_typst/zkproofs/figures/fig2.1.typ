// =====================================================================
// 图 2.1 —— 向量 a、b 到向量 a·b 的映射（逐元素乘积展开）
// 原图：figures/fig2.1.png（893×474）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 893
#let H = 474
#let k = kit(W, H, wcm: 12.5)
#let (P, rect, ln, pl, txt) = (k.P, k.rect, k.ln, k.pl, k.txt)

#set page(width: 12.5cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 12pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lw = st(ink, 1.0pt)
  let vec(x0, x1, y0, y1, vals, fs: 12pt) = {
    let n = vals.len()
    let dy = (y1 - y0) / n
    rect(x0, y0, x1, y1, stroke: lw)
    for i in range(1, n) { ln((x0, y0 + i * dy), (x1, y0 + i * dy), stroke: lw) }
    for (i, v) in vals.enumerate() { txt((x0 + x1) / 2, y0 + (i + 0.5) * dy, v, size: fs) }
  }
  // 左侧 a
  vec(15, 75, 175, 295, ([$2$], [$1$], [$1$]))
  txt(50, 318, [$a$], size: 14pt)
  // 粗黑块箭头（左 → 中）
  pl(((85, 222), (205, 222), (205, 200), (250, 233), (205, 266), (205, 244), (85, 244)), fill: ink, stroke: none, close: true)
  // 中间展开向量（11 项）
  vec(270, 330, 27, 455, ([$2$], [$4$], [$8$], [$3$], [$0$], [$10$], [$0$], [$3$], [$8$], [$0$], [$2$]))
  // 右侧 b
  vec(510, 570, 175, 295, ([$2$], [$1$], [$0$]))
  txt(540, 318, [$b$], size: 14pt)
  pl(((550, 222), (685, 222), (685, 200), (740, 233), (685, 266), (685, 244), (550, 244)), fill: ink, stroke: none, close: true)
  // 右侧展开向量（11 项）
  vec(745, 805, 25, 455, ([$2$], [$3$], [$4$], [$5$], [$6$], [$7$], [$8$], [$9$], [$10$], [$0$], [$1$]))
})
