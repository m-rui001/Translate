// 图 7.36 瓶颈神经网络结构示意图
// 手写 CeTZ 矢量图；画布 900×620。
#import "/fig_kit.typ": *

#fig(900, 620, (u, p) => {
  let f = n => fpt(n, u)
  // 左侧 block1：20 个输入 -> 2 个隐层(各20) -> 1 个瓶颈(红) -> 2 个隐层 -> 20 个输出
  let ys = range(0, 20).map(i => 70 + i * 28)
  for (i, y) in ys.enumerate() {
    txt(p, 18, y, [y#(i+1)], size: f(13), anchor: "east")
    circ(u, p, 34, y, 9, fill: white, stroke: 0.9pt + blk)
    circ(u, p, 250, y, 9, fill: white, stroke: 0.9pt + blk)
    txt(p, 266, y, [Y#(i+1)], size: f(13), anchor: "west")
    circ(u, p, 100, y, 9, fill: white, stroke: 0.9pt + blk)
    circ(u, p, 126, y, 9, fill: white, stroke: 0.9pt + blk)
    circ(u, p, 176, y, 9, fill: white, stroke: 0.9pt + blk)
    circ(u, p, 202, y, 9, fill: white, stroke: 0.9pt + blk)
  }
  circ(u, p, 151, 350, 10, fill: white, stroke: 1.3pt + rgb(214, 39, 40))
  for (i, y1) in ys.enumerate() {
    for (j, y2) in ys.enumerate() {
      if calc.rem(i * 7 + j * 3, 5) == 0 {
        seg(p, (43, y1), (91, y2), lw: 0.35pt, color: rgb(120, 120, 120))
        seg(p, (135, y1), (167, y2), lw: 0.35pt, color: rgb(120, 120, 120))
        seg(p, (211, y1), (241, y2), lw: 0.35pt, color: rgb(120, 120, 120))
      }
    }
    seg(p, (109, y1), (151, 350), lw: 0.35pt, color: rgb(120, 120, 120))
    seg(p, (151, 350), (177, y1), lw: 0.35pt, color: rgb(120, 120, 120))
  }
  for (i, y) in ys.enumerate() {
    txt(p, 328, y, [y#(i+1)], size: f(13), anchor: "east")
    circ(u, p, 344, y, 9, fill: white, stroke: 0.9pt + blk)
    circ(u, p, 560, y, 9, fill: white, stroke: 0.9pt + blk)
    txt(p, 576, y, [Y#(i+1)], size: f(13), anchor: "west")
    circ(u, p, 410, y, 9, fill: white, stroke: 0.9pt + blk)
    circ(u, p, 436, y, 9, fill: white, stroke: 0.9pt + blk)
    circ(u, p, 486, y, 9, fill: white, stroke: 0.9pt + blk)
    circ(u, p, 512, y, 9, fill: white, stroke: 0.9pt + blk)
  }
  circ(u, p, 461, 320, 10, fill: white, stroke: 1.3pt + rgb(214, 39, 40))
  circ(u, p, 461, 380, 10, fill: white, stroke: 1.3pt + rgb(214, 39, 40))
  for (i, y1) in ys.enumerate() {
    for (j, y2) in ys.enumerate() {
      if calc.rem(i * 7 + j * 3, 5) == 0 {
        seg(p, (353, y1), (401, y2), lw: 0.35pt, color: rgb(120, 120, 120))
        seg(p, (445, y1), (477, y2), lw: 0.35pt, color: rgb(120, 120, 120))
        seg(p, (521, y1), (551, y2), lw: 0.35pt, color: rgb(120, 120, 120))
      }
    }
    seg(p, (419, y1), (461, 320), lw: 0.35pt, color: rgb(120, 120, 120))
    seg(p, (419, y1), (461, 380), lw: 0.35pt, color: rgb(120, 120, 120))
    seg(p, (461, 320), (487, y1), lw: 0.35pt, color: rgb(120, 120, 120))
    seg(p, (461, 380), (487, y1), lw: 0.35pt, color: rgb(120, 120, 120))
  }
  let zs = range(0, 7).map(i => 80 + i * 85)
  for (i, y) in zs.enumerate() {
    txt(p, 690, y, [z#(i+1)], size: f(17), anchor: "east")
    circ(u, p, 712, y, 12, fill: white, stroke: 1.1pt + blk)
    circ(u, p, 860, y, 12, fill: white, stroke: 1.1pt + blk)
    txt(p, 880, y, [Z#(i+1)], size: f(17), anchor: "west")
  }
  circ(u, p, 786, 300, 14, fill: white, stroke: 1.8pt + rgb(214, 39, 40))
  circ(u, p, 786, 470, 14, fill: white, stroke: 1.8pt + rgb(214, 39, 40))
  for (i, y) in zs.enumerate() {
    seg(p, (724, y), (772, 300), lw: 0.7pt, color: rgb(120, 120, 120))
    seg(p, (724, y), (772, 470), lw: 0.7pt, color: rgb(120, 120, 120))
    seg(p, (800, 300), (848, y), lw: 0.7pt, color: rgb(120, 120, 120))
    seg(p, (800, 470), (848, y), lw: 0.7pt, color: rgb(120, 120, 120))
  }
})
