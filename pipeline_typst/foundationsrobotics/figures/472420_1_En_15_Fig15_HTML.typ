// 图 15.15  深度 Q 网络：输入观测，输出每个动作的最优 Q 值估计
// 原图 1173×276
#import "_kit.typ": *
#fig(1173, 276, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  // 左侧网络（3 个输入节点 + 3 个输出节点，全连接）
  let net1-in = ((285, 32), (285, 110), (285, 216))
  let net1-out = ((440, 32), (440, 110), (440, 216))
  for a in net1-in {
    for b in net1-out {
      ln(a, b, stroke: st(blk, 1.4pt))
    }
  }
  for p in net1-in { circle(p.at(0), p.at(1), 30, fill: white, stroke: st(blk, 2pt)) }
  for p in net1-out { circle(p.at(0), p.at(1), 30, fill: white, stroke: st(blk, 2pt)) }
  // 左网络省略号
  for k in range(0, 3) { circle(285, 152 + k * 10, 2.2, fill: blk, stroke: none) }
  for k in range(0, 3) { circle(440, 152 + k * 10, 2.2, fill: blk, stroke: none) }
  // 中间省略号
  for k in range(0, 3) { circle(514 + k * 12, 142, 2.6, fill: blk, stroke: none) }
  // 右侧网络
  let net2-in = ((604, 32), (604, 110), (604, 216))
  let net2-out = ((760, 32), (760, 110), (760, 216))
  for a in net2-in {
    for b in net2-out {
      ln(a, b, stroke: st(blk, 1.4pt))
    }
  }
  for p in net2-in { circle(p.at(0), p.at(1), 30, fill: white, stroke: st(blk, 2pt)) }
  for p in net2-out { circle(p.at(0), p.at(1), 30, fill: white, stroke: st(blk, 2pt)) }
  for k in range(0, 3) { circle(604, 152 + k * 10, 2.2, fill: blk, stroke: none) }
  for k in range(0, 3) { circle(760, 152 + k * 10, 2.2, fill: blk, stroke: none) }
  // 输入括号与文字
  let brace(x, y0, y1, s) = {
    pl(((x, y0), (x + 8 * s, y0 + 5), (x + 12 * s, y0 + 18), (x + 12 * s, (y0 + y1) / 2 - 12), (x + 18 * s, (y0 + y1) / 2),
        (x + 12 * s, (y0 + y1) / 2 + 12), (x + 12 * s, y1 - 18), (x + 8 * s, y1 - 5), (x, y1)), stroke: st(blk, 2pt))
  }
  brace(238, 0, 250, 1)
  brace(792, 0, 250, -1)
  txt(150, 130, "观测", size: 27pt)
  txt(112, 128, [$x$], size: 30pt, style: "italic")
  // 输出 Q 值
  txt(920, 32, [$Q^*(x, a_1)$], size: 30pt)
  txt(920, 110, [$Q^*(x, a_2)$], size: 30pt)
  txt(920, 216, [$Q^*(x, a_s)$], size: 30pt)
  // 右侧说明
  txt(1055, 92, "估计", size: 25pt)
  txt(1055, 126, "最优 Q 值", size: 25pt)
  txt(1055, 160, "每个动作", size: 25pt)
})
