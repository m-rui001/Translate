// 图 8.6 LSTM 单元（cell state 与门结构）
// 手写 CeTZ 矢量图；画布 1375×746。
#import "/fig_kit.typ": *

#fig(1375, 746, (u, p) => {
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
  // 外框与输入/输出标记
  boxr(p, 400, 110, 1170, 420, stroke: 2.4pt + blk, fill: white, r: 20pt)
  circ(u, p, 340, 120, 42, fill: white, stroke: 2pt + rgb(150, 50, 180))
  txt(p, 340, 120, [$c_(t-1)^([m])$], size: f(26))
  txt(p, 340, 40, [细胞状态], size: f(28), weight: "bold")
  circ(u, p, 1230, 120, 42, fill: white, stroke: 2pt + rgb(150, 50, 180))
  txt(p, 1230, 120, [$c_t^([m])$], size: f(26))
  txt(p, 1230, 40, [细胞状态], size: f(28), weight: "bold")
  circ(u, p, 340, 310, 42, fill: white, stroke: 2pt + rgb(214, 39, 40))
  txt(p, 340, 310, [$z_(t-1)^([m])$], size: f(26))
  txt(p, 340, 395, [层], size: f(28), weight: "bold")
  circ(u, p, 1230, 310, 42, fill: white, stroke: 2pt + rgb(214, 39, 40))
  txt(p, 1230, 310, [$z_t^([m])$], size: f(26))
  txt(p, 1230, 395, [层], size: f(28), weight: "bold")
  circ(u, p, 640, 500, 42, fill: white, stroke: 2pt + rgb(40, 60, 170))
  txt(p, 640, 500, [$z_t^([m-1])$], size: f(26))
  txt(p, 640, 575, [输入], size: f(28), weight: "bold")
  // 运算节点
  boxr(p, 520, 92, 560, 132, stroke: 1.8pt + blk, fill: white)
  txt(p, 540, 112, [$dot$], size: f(26))
  boxr(p, 700, 92, 740, 132, stroke: 1.8pt + blk, fill: white)
  txt(p, 720, 112, [$+$], size: f(28))
  boxr(p, 880, 195, 920, 235, stroke: 1.8pt + blk, fill: white)
  txt(p, 900, 215, [$phi$], size: f(26))
  boxr(p, 880, 315, 920, 355, stroke: 1.8pt + blk, fill: white)
  txt(p, 900, 335, [$dot$], size: f(26))
  boxr(p, 700, 255, 740, 295, stroke: 1.8pt + blk, fill: white)
  txt(p, 720, 275, [$dot$], size: f(26))
  // 门
  boxr(p, 510, 330, 560, 380, stroke: 1.6pt + blk, fill: white)
  txt(p, 535, 355, [$phi_sigma^f$], size: f(22))
  boxr(p, 610, 330, 660, 380, stroke: 1.6pt + blk, fill: white)
  txt(p, 635, 355, [$phi_sigma^i$], size: f(22))
  boxr(p, 720, 330, 770, 380, stroke: 1.6pt + blk, fill: white)
  txt(p, 745, 355, [$phi_("tanh")$], size: f(20))
  boxr(p, 840, 330, 890, 380, stroke: 1.6pt + blk, fill: white)
  txt(p, 865, 355, [$phi_sigma^o$], size: f(22))
  // 连线
  seg(p, (382, 120), (520, 120), lw: 1.6pt)
  seg(p, (560, 112), (700, 112), lw: 1.6pt)
  seg(p, (740, 112), (1188, 112), lw: 1.6pt)
  seg(p, (382, 310), (1188, 310), lw: 1.6pt)
  seg(p, (640, 458), (640, 360), lw: 1.6pt)
  seg(p, (535, 310), (535, 120), lw: 1.6pt)
  seg(p, (635, 330), (635, 275), lw: 1.6pt)
  seg(p, (660, 265), (720, 275), lw: 1.6pt)
  seg(p, (720, 255), (720, 200), lw: 1.6pt)
  seg(p, (745, 330), (745, 250), lw: 1.6pt)
  seg(p, (770, 245), (860, 245), lw: 1.6pt)
  seg(p, (865, 330), (865, 255), lw: 1.6pt)
  seg(p, (890, 255), (920, 255), lw: 1.6pt)
  seg(p, (900, 235), (900, 112), lw: 1.6pt)
  seg(p, (900, 112), (900, 355), lw: 1.6pt)
  seg(p, (900, 355), (900, 360), lw: 1.6pt)
  // 箭头头部近似
  arr(p, (540, 310), (540, 140), color: blk)
  arr(p, (640, 310), (640, 370), color: blk)

})
