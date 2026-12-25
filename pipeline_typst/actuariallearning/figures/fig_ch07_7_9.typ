// 图 7.9 网络结构与嵌入层示意图
// 手写 CeTZ 矢量图；画布 1367×688。
#import "/fig_kit.typ": *

#fig(1367, 688, (u, p) => {
  let f = n => fpt(n, u)
  // 左侧网络：输入层(20) -> 3 个隐层(各 20) -> 输出 Y
  let ys = range(0, 20).map(i => 40 + i * 24)
  for (i, y) in ys.enumerate() {
    circ(u, p, 34, y, 8.5, fill: white, stroke: 0.9pt + blk)
    circ(u, p, 112, y, 8.5, fill: white, stroke: 0.9pt + blk)
    circ(u, p, 150, y, 8.5, fill: white, stroke: 0.9pt + blk)
    circ(u, p, 188, y, 8.5, fill: white, stroke: 0.9pt + blk)
  }
  circ(u, p, 236, 278, 9, fill: white, stroke: 1.2pt + rgb(214, 39, 40))
  txt(p, 250, 278, [Y], size: f(26), fill: rgb(214, 39, 40))
  for (i, y1) in ys.enumerate() {
    for (j, y2) in ys.enumerate() {
      if calc.rem(i * 7 + j * 3, 5) == 0 {
        seg(p, (43, y1), (103, y2), lw: 0.35pt, color: rgb(120, 120, 120))
        seg(p, (121, y1), (141, y2), lw: 0.35pt, color: rgb(120, 120, 120))
        seg(p, (159, y1), (179, y2), lw: 0.35pt, color: rgb(120, 120, 120))
      }
    }
    seg(p, (197, y1), (236, 278), lw: 0.35pt, color: rgb(120, 120, 120))
  }
  let labs = ("地区","功率","车辆车龄","驾驶员年龄","奖惩")
  for (i, lab) in labs.enumerate() {
    txt(p, 22, 40 + i * 24, [#lab], size: f(11), anchor: "east", fill: rgb(40, 60, 160))
  }
  for i in range(0, 12) {
    txt(p, 22, 40 + (5 + i) * 24, [B#(i+1)], size: f(10), anchor: "east", fill: rgb(240, 150, 20))
  }
  for i in range(0, 3) {
    txt(p, 22, 40 + (17 + i) * 24, [R#(i+1)], size: f(10), anchor: "east", fill: rgb(160, 60, 160))
  }
  // 右侧网络：带嵌入层(VehBrEmb / RegEmb)的嵌入向量
  let x2 = 380
  for (i, y) in ys.enumerate() {
    circ(u, p, x2 + 30, y, 8.5, fill: white, stroke: 0.9pt + blk)
    circ(u, p, x2 + 112, y, 8.5, fill: white, stroke: 0.9pt + blk)
    circ(u, p, x2 + 150, y, 8.5, fill: white, stroke: 0.9pt + blk)
    circ(u, p, x2 + 188, y, 8.5, fill: white, stroke: 0.9pt + blk)
  }
  circ(u, p, x2 + 236, 278, 9, fill: white, stroke: 1.2pt + rgb(214, 39, 40))
  txt(p, x2 + 250, 278, [Y], size: f(26), fill: rgb(214, 39, 40))
  for (i, y1) in ys.enumerate() {
    for (j, y2) in ys.enumerate() {
      if calc.rem(i * 7 + j * 3, 5) == 0 {
        seg(p, (x2 + 39, y1), (x2 + 103, y2), lw: 0.35pt, color: rgb(120, 120, 120))
        seg(p, (x2 + 121, y1), (x2 + 141, y2), lw: 0.35pt, color: rgb(120, 120, 120))
        seg(p, (x2 + 159, y1), (x2 + 179, y2), lw: 0.35pt, color: rgb(120, 120, 120))
      }
    }
    seg(p, (x2 + 197, y1), (x2 + 236, 278), lw: 0.35pt, color: rgb(120, 120, 120))
  }
  for (i, lab) in labs.enumerate() {
    txt(p, x2 + 20, 40 + i * 24, [#lab], size: f(11), anchor: "east", fill: rgb(40, 60, 160))
  }
  txt(p, x2 + 2, 40 + 5 * 24, [燃料类型], size: f(11), anchor: "east", fill: rgb(40, 60, 160))
  txt(p, x2 + 2, 40 + 6 * 24, [密度], size: f(11), anchor: "east", fill: rgb(40, 60, 160))
  circ(u, p, x2 - 30, 40 + 5 * 24 + 5, 9, fill: white, stroke: 1.2pt + rgb(240, 150, 20))
  circ(u, p, x2 - 30, 40 + 6 * 24 - 10, 9, fill: white, stroke: 1.2pt + rgb(240, 150, 20))
  txt(p, x2 - 15, 182, [VehBrEmb], size: f(11), fill: rgb(240, 150, 20), anchor: "west")
  circ(u, p, x2 - 30, 40 + 9 * 24, 9, fill: white, stroke: 1.2pt + rgb(180, 60, 180))
  circ(u, p, x2 - 30, 40 + 10 * 24, 9, fill: white, stroke: 1.2pt + rgb(180, 60, 180))
  txt(p, x2 - 15, 340, [RegEmb], size: f(11), fill: rgb(180, 60, 180), anchor: "west")

})
