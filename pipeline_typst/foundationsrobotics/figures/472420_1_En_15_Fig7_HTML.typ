// 图 15.7  多层感知机（输入层、隐藏层与输出层）
// 原图 1063×520
#import "_kit.typ": *
#fig(1063, 520, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let r = 37
  // 各层节点坐标
  let col-x = (120, 334, 520, 720, 845)
  let ys = (65, 148, 395)
  let node(x, y, label, size: 30pt) = {
    circle(x, y, r, fill: white, stroke: st(blk, 1.8pt))
    txt(x, y, label, size: size)
  }
  // 节点标签
  let labs = (
    ("$x_(i,1)$", "$x_(i,2)$", "$x_(i,m)$"),
    ("$h_(1,1)$", "$h_(1,2)$", "$h_(1,s_1)$"),
    ("$h_(2,1)$", "$h_(2,2)$", "$h_(2,s_2)$"),
    ("$h_(k,1)$", "$h_(k,2)$", "$h_(k,s_k)$"),
    ("$f_1$", "$f_2$", "$f_s$"),
  )
  // 层间全连接线（先画线，后画节点盖住）
  for c in range(0, 2) {
    for a in range(0, 3) {
      for b in range(0, 3) {
        ln((col-x.at(c), ys.at(a)), (col-x.at(c + 1), ys.at(b)), stroke: st(blk, 1.6pt))
      }
    }
  }
  // 第 2 层 -> 第 4 层（跨过省略号，画为全连接）
  for a in range(0, 3) {
    for b in range(0, 3) {
      ln((col-x.at(2), ys.at(a)), (col-x.at(3), ys.at(b)), stroke: st(blk, 1.6pt))
    }
  }
  // 第 4 层 -> 输出层
  for a in range(0, 3) {
    for b in range(0, 3) {
      ln((col-x.at(3), ys.at(a)), (col-x.at(4), ys.at(b)), stroke: st(blk, 1.6pt))
    }
  }
  // 画节点
  for c in range(0, 5) {
    for i in range(0, 3) {
      node(col-x.at(c), ys.at(i), labs.at(c).at(i), size: if c == 0 { 27pt } else { 30pt })
    }
    // 中间的竖直省略号
    for k in range(0, 3) {
      circle(col-x.at(c), 272 + k * 13, 2.2, fill: blk, stroke: none)
    }
  }
  // 第 2 层与第 4 层之间的水平省略号
  for k in range(0, 3) {
    circle(586 + k * 14, 232, 2.6, fill: blk, stroke: none)
  }
  // 输入/输出括号
  let brace(x, y0, y1, dir) = {
    let mid = (y0 + y1) / 2
    let s = dir
    pl(((x, y0), (x + 8 * s, y0 + 6), (x + 12 * s, y0 + 22), (x + 12 * s, mid - 16), (x + 18 * s, mid),
        (x + 12 * s, mid + 16), (x + 12 * s, y1 - 22), (x + 8 * s, y1 - 6), (x, y1)), stroke: st(blk, 1.8pt))
  }
  brace(82, 30, 440, 1)
  brace(884, 30, 440, -1)
  txt(36, 232, "输入", size: 27pt)
  txt(1008, 232, "输出", size: 27pt)
  // 顶部层次标签
  txt(128, 22, [$bold(x)_i$], size: 30pt)
  txt(334, 22, [$h_1 (bold(x)_i)$], size: 30pt)
  txt(520, 22, [$h_2 (bold(h)_1)$], size: 30pt)
  txt(720, 22, [$h_k (bold(h)_(k-1))$], size: 30pt)
  txt(950, 22, [$f(bold(h)_k) = f_theta (bold(x)_i)$], size: 30pt)
  // 权重标签
  txt(360, 452, [$bold(W)_1, bold(b)_1$], size: 30pt)
  txt(492, 452, [$bold(W)_2, bold(b)_2$], size: 30pt)
  txt(712, 452, [$bold(W)_k, bold(b)_k$], size: 30pt)
  txt(905, 452, [$bold(W)_(k+1), bold(b)_(k+1)$], size: 30pt)
  // 底部括号与说明
  let hbrace(x0, x1, y) = {
    let mid = (x0 + x1) / 2
    pl(((x0, y), (x0 + 14, y + 6), (mid - 18, y + 6), (mid, y + 14), (mid + 18, y + 6), (x1 - 14, y + 6), (x1, y)), stroke: st(blk, 1.8pt))
  }
  hbrace(280, 790, 470)
  txt(535, 505, "隐藏层", size: 27pt)
  hbrace(800, 985, 470)
  txt(890, 508, "输出层", size: 27pt)
})
