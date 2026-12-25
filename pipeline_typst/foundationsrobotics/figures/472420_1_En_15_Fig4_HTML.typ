// 图 15.4  简单神经元（全表示与紧凑表示）
// 原图 1181×414
#import "_kit.typ": *
#fig(1181, 414, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  // 左侧花括号（输入向量）
  let brace(x, y0, y1) = {
    let mid = (y0 + y1) / 2
    let pts = ((x + 16, y0), (x + 6, y0 + 4), (x + 2, y0 + 16), (x + 2, mid - 12), (x, mid), (x + 2, mid + 12),
      (x + 2, y1 - 16), (x + 6, y1 - 4), (x + 16, y1))
    pl(pts, stroke: st(blk, 2pt))
  }
  brace(84, 22, 312)
  txt(40, 152, [$bold(x)_i$], size: 30pt)
  // 输入节点
  circle(110, 55, 30, fill: white, stroke: st(blk, 2pt))
  txt(110, 55, [$x_(i,1)$], size: 26pt)
  circle(110, 130, 30, fill: white, stroke: st(blk, 2pt))
  txt(110, 130, [$x_(i,2)$], size: 26pt)
  for k in range(0, 3) { circle(110, 182 + k * 10, 2, fill: blk, stroke: none) }
  circle(110, 268, 30, fill: white, stroke: st(blk, 2pt))
  txt(110, 268, [$x_(i,m)$], size: 26pt)
  // 权重虚线框
  rect(196, 70, 290, 388, fill: none, stroke: st(blk, 2pt, dash: "dotted"), radius: 10pt)
  // 权重文字与偏置
  txt(252, 94, [$theta$], size: 40pt)
  txt(246, 110, [$w_1$], size: 26pt)
  txt(246, 166, [$w_2$], size: 26pt)
  txt(246, 238, [$w_m$], size: 26pt)
  rect(208, 312, 280, 384, fill: white, stroke: st(blk, 2pt))
  txt(244, 348, [$b$], size: 28pt)
  // 求和节点
  rect(418, 176, 502, 262, fill: white, stroke: st(blk, 2pt))
  txt(460, 219, [$sum$], size: 44pt)
  // 激活函数
  rect(562, 186, 648, 252, fill: white, stroke: st(blk, 2pt))
  txt(605, 219, [$sigma$], size: 32pt)
  // 输出节点
  circle(710, 216, 36, fill: white, stroke: st(blk, 2pt))
  // 连线
  ln((140, 60), (196, 88), stroke: st(blk, 2pt))
  ln((140, 130), (212, 160), stroke: st(blk, 2pt))
  ln((140, 264), (212, 238), stroke: st(blk, 2pt))
  ln((276, 116), (418, 204), stroke: st(blk, 2pt))
  ln((258, 166), (418, 214), stroke: st(blk, 2pt))
  ln((258, 238), (418, 232), stroke: st(blk, 2pt))
  ln((280, 350), (418, 246), stroke: st(blk, 2pt))
  ln((502, 219), (562, 219), stroke: st(blk, 2pt))
  arr((648, 219), (674, 217), col: blk, t: 2pt, scale: 0.6)
  // 输出标签与标题
  txt(720, 148, [$f_theta (bold(x)_i)$], size: 32pt)
  txt(620, 26, "完整表示", size: 30pt)
  txt(998, 26, "紧凑表示", size: 30pt)
  // 竖虚线分隔
  ln((820, 8), (820, 400), stroke: st(blk, 2pt, dash: "dashed"))
  // 紧凑表示
  circle(942, 80, 30, fill: white, stroke: st(blk, 2pt))
  txt(942, 80, [$x_(i,1)$], size: 26pt)
  circle(926, 180, 30, fill: white, stroke: st(blk, 2pt))
  txt(926, 180, [$x_(i,2)$], size: 26pt)
  for k in range(0, 3) { circle(926, 224 + k * 10, 2, fill: blk, stroke: none) }
  circle(942, 300, 30, fill: white, stroke: st(blk, 2pt))
  txt(942, 300, [$x_(i,m)$], size: 26pt)
  circle(1082, 196, 34, fill: white, stroke: st(blk, 2pt))
  ln((972, 80), (1054, 180), stroke: st(blk, 2pt))
  ln((956, 180), (1048, 194), stroke: st(blk, 2pt))
  ln((972, 300), (1054, 214), stroke: st(blk, 2pt))
  txt(1080, 130, [$f_theta (bold(x)_i)$], size: 30pt)
  txt(1082, 276, [$w, b$], size: 30pt)
})
