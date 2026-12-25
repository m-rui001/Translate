// 图 6.12  来自不同样本的两条重叠钟形曲线
// 原图 1063×632
#import "_kit.typ": *
#fig(1063, 632, wcm: 12, h => {
  let (P, rect, txt, ln, curve) = (h.P, h.rect, h.txt, h.ln, h.curve)
  let bgc = rgb("#ebebeb")
  rect(0, 0, 1063, 632, fill: bgc, stroke: none)
  // 白色网格
  for i in range(1, 10) {
    ln((i * 106, 0), (i * 106, 632), stroke: st(white, 1.4pt))
  }
  for j in range(1, 8) {
    ln((0, j * 79), (1063, j * 79), stroke: st(white, 1.4pt))
  }
  // 两条正态曲线
  let gauss(x, m, s, amp) = {
    let z = (x - m) / s
    amp * calc.exp(-0.5 * z * z)
  }
  let pts1 = ()
  let pts2 = ()
  for i in range(0, 121) {
    let x = 50 + i * (1010 / 120)
    pts1.push((x, 592 - gauss(x, 420, 105, 510)))
    pts2.push((x, 592 - gauss(x, 555, 105, 510)))
  }
  curve(pts1, stroke: st(rgb("#c0392b"), 1.8pt))
  curve(pts2, stroke: st(rgb("#2e4a9e"), 1.8pt))
  // 图例
  ln((892, 48), (918, 48), stroke: st(rgb("#c0392b"), 1.8pt))
  txt(926, 48, [样本 1], size: 11pt, anchor: "west", font: "Arial")
  ln((892, 78), (918, 78), stroke: st(rgb("#2e4a9e"), 1.8pt))
  txt(926, 78, [样本 2], size: 11pt, anchor: "west", font: "Arial")
})
