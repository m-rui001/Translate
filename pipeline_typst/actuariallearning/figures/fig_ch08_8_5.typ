// 图 8.5 深度循环网络的输出与全连接网络预测结构
// 手写 CeTZ 矢量图；画布 1375×754。
#import "/fig_kit.typ": *

#fig(1375, 754, (u, p) => {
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
  // 三行：RN 层 -> 输出 -> FN 网络 -> 预测
  let rows = ((30, 340), (480, 560), (900, 720))
  for (k, (y0, y1)) in rows.enumerate() {
    let yc = (y0 + y1) / 2
    box(p, 15, y0 + 10, 140, y1 - 10, ([时间序列],[输入 $x_(t+k-2)$]), sz: 17)
    box(p, 175, y0, 345, y1, ([循环层],[$z^((1))$],[处理]), sz: 17)
    box(p, 395, y0 + 25, 480, y1 - 25, ([输出],[$z_(t+k-2)^((1))$]), sz: 14)
    box(p, 530, y0, 700, y1, ([前馈网络],[$z^((D:1))$],[处理],[记忆 $z$]), sz: 15)
    box(p, 755, y0 + 25, 880, y1 - 25, ([预测],[$hat(Y)_(t+k-2)$]), sz: 17)
    arr(p, (140, yc), (175, yc), color: rgb(40, 60, 160))
    arr(p, (345, yc), (395, yc), color: rgb(214, 39, 40))
    arr(p, (480, yc), (530, yc), color: rgb(150, 50, 160))
    arr(p, (700, yc), (755, yc), color: rgb(150, 50, 160))
  }
  // 橙色时间反馈（自下而上）
  arr(p, (260, 30), (260, 45), color: rgb(240, 150, 30), lw: 2pt)
  arr(p, (260, 340), (260, 480), color: rgb(240, 150, 30), lw: 2pt)
  arr(p, (260, 560), (260, 720), color: rgb(240, 150, 30), lw: 2pt)

})
