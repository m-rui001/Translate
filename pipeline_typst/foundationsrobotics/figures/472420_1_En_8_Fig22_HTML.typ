// 图 8.22  模糊逻辑控制系统（感测—计算—FLC—机器人闭环）
// 原图 709×579
#import "_kit.typ": *
#fig(709, 579, wcm: 9.5, h => {
  let (P, rect, txt, ln, pl, arr) = (h.P, h.rect, h.txt, h.ln, h.pl, h.arr)
  let fs = 13pt
  // 四个矩形框
  rect(4, 4, 350, 156, fill: white, stroke: st(ink, 3pt))
  txt(177, 50, [计算], size: fs)
  txt(177, 104, [$Delta e_d$ and $Delta e_a$], size: fs)
  rect(512, 4, 704, 162, fill: white, stroke: st(ink, 3pt))
  txt(608, 72, [模糊逻辑控制器], size: fs)
  rect(64, 362, 300, 526, fill: white, stroke: st(ink, 3pt))
  txt(182, 408, [传感器], size: fs)
  txt(182, 458, [读数], size: fs)
  rect(512, 368, 704, 524, fill: white, stroke: st(ink, 3pt))
  txt(608, 452, [机器人], size: fs)
  // 箭头
  arr((352, 78), (508, 78), col: ink, t: 3.5pt, scale: 0.6)
  arr((612, 164), (612, 364), col: ink, t: 3.5pt, scale: 0.6)
  arr((510, 446), (304, 446), col: ink, t: 3.5pt, scale: 0.6)
  arr((182, 360), (182, 162), col: ink, t: 3.5pt, scale: 0.6)
})
