// 图 8.1 循环神经网络单元结构
// 手写 CeTZ 矢量图；画布 1146×338。
#import "/fig_kit.typ": *

#fig(1146, 338, (u, p) => {
  let f = n => fpt(n, u)
  // 矩形框 + 居中多行文字
  let box(p, x0, y0, x1, y1, txts, fill: white, stroke: 1.2pt + blk, sz: 18) = {
    boxr(p, x0, y0, x1, y1, fill: fill, stroke: stroke)
    for (k, s) in txts.enumerate() {
      txt(p, (x0 + x1) / 2, (y0 + y1) / 2 + (k - (txts.len() - 1) / 2) * 22, s, size: f(sz))
    }
  }
  let arr(p, a, b, color: blk, lw: 1.4pt) = {
    draw.line(p(a.at(0), a.at(1)), p(b.at(0), b.at(1)), stroke: (paint: color, thickness: lw), mark: (end: "stealth", fill: color, scale: 0.65))
  }
  let rarr(p, x0, y0, x1, y1, color: rgb(214, 39, 40)) = { }
  box(p, 30, 70, 235, 180, ([时间序列], [输入 $x_t$]), sz: 24)
  box(p, 470, 30, 780, 230, ([循环层], [$z^((1))(x_t, z_(t-1))$], [处理], [输入 $(x_t, z_(t-1))$]), sz: 24)
  box(p, 900, 52, 1110, 134, ([输出], [$z_t$]), sz: 26)
  arr(p, (235, 125), (470, 130), color: rgb(40, 60, 160))
  arr(p, (780, 130), (900, 100), color: rgb(214, 39, 40))
  // 橙色反馈回路
  draw.line(p(1005, 134), p(1005, 240), p(760, 278), p(600, 240), p(600, 230), stroke: (paint: rgb(240, 150, 30), thickness: 2.4pt), mark: (end: "stealth", fill: rgb(240, 150, 30), scale: 0.8))

})
