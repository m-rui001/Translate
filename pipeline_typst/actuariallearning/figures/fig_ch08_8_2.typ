// 图 8.2 两层循环神经网络的展开结构
// 手写 CeTZ 矢量图；画布 1150×788。
#import "/fig_kit.typ": *

#fig(1150, 788, (u, p) => {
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
  box(p, 340, 430, 545, 545, ([时间序列],[输入 $x_t$]), sz: 25)
  box(p, 640, 220, 950, 430, ([循环层],[$z^((1))(x_t, z_(t-1))$],[处理],[输入 $(x_t, z_(t-1))$]), sz: 23)
  box(p, 1010, 250, 1130, 330, ([输出],[$z_t$]), sz: 23)
  arr(p, (545, 487), (640, 330), color: rgb(40, 60, 160))
  arr(p, (950, 330), (1010, 290), color: rgb(214, 39, 40))
  arr(p, (1010, 290), (950, 340), color: rgb(240, 150, 30))
  // 顶部/底部输出与反馈
  box(p, 1010, 20, 1130, 100, ([输出],[$z_(t-1)$]), sz: 23)
  arr(p, (1070, 100), (950, 220), color: rgb(240, 150, 30))
  box(p, 340, 620, 545, 735, ([时间序列],[输入 $x_(t+1)$]), sz: 25)
  box(p, 640, 390, 950, 600, ([循环层],[$z^((1))(x_(t+1), z_t)$],[处理],[输入 $(x_(t+1), z_t)$]), sz: 23)
  box(p, 1010, 480, 1130, 560, ([输出],[$z_(t+1)$]), sz: 23)
  arr(p, (545, 677), (640, 560), color: rgb(40, 60, 160))
  arr(p, (950, 530), (1010, 520), color: rgb(214, 39, 40))
  arr(p, (1010, 500), (950, 430), color: rgb(240, 150, 30))

})
