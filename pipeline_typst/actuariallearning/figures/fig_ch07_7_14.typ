// 图 7.14 带跳跃连接的瓶颈网络结构
// 手写 CeTZ 矢量图；画布 679×659。
#import "/fig_kit.typ": *

#fig(679, 659, (u, p) => {
  let f = n => fpt(n, u)
  // 输入列 8 个原始变量 + 嵌入向量 -> 4 个隐层(各 8 个节点) -> 输出 Y
  let inlabs = ("地区","功率","车辆车龄","驾驶员年龄","奖惩")
  let yn = range(0, 8).map(i => 90 + i * 62)
  for (i, y) in yn.enumerate() {
    circ(u, p, 90, y, 20, fill: white, stroke: 1.3pt + rgb(40, 60, 160))
    circ(u, p, 190, y, 20, fill: white, stroke: 1.3pt + blk)
    circ(u, p, 240, y, 20, fill: white, stroke: 1.3pt + blk)
    circ(u, p, 290, y, 20, fill: white, stroke: 1.3pt + blk)
    circ(u, p, 340, y, 20, fill: white, stroke: 1.3pt + blk)
  }
  circ(u, p, 470, 355, 21, fill: white, stroke: 1.6pt + rgb(214, 39, 40))
  txt(p, 505, 335, [Y], size: f(44), fill: rgb(214, 39, 40))
  for (i, y1) in yn.enumerate() {
    for (j, y2) in yn.enumerate() {
      seg(p, (110, y1), (170, y2), lw: 1.1pt, color: rgb(130, 130, 130))
      seg(p, (210, y1), (220, y2), lw: 1.1pt, color: rgb(130, 130, 130))
      seg(p, (260, y1), (270, y2), lw: 1.1pt, color: rgb(130, 130, 130))
      seg(p, (310, y1), (320, y2), lw: 1.1pt, color: rgb(130, 130, 130))
    }
    seg(p, (360, y1), (450, 355), lw: 1.1pt, color: rgb(130, 130, 130))
  }
  for (i, lab) in inlabs.enumerate() {
    txt(p, 58, yn.at(i), [#lab], size: f(30), anchor: "east", fill: rgb(40, 60, 160))
  }
  txt(p, 58, yn.at(6), [燃料类型], size: f(30), anchor: "east", fill: rgb(40, 60, 160))
  txt(p, 58, yn.at(7), [密度], size: f(30), anchor: "east", fill: rgb(40, 60, 160))
  circ(u, p, 36, 380, 21, fill: white, stroke: 1.5pt + rgb(240, 150, 20))
  circ(u, p, 36, 462, 21, fill: white, stroke: 1.5pt + rgb(240, 150, 20))
  circ(u, p, 130, 390, 20, fill: white, stroke: 1.5pt + rgb(240, 150, 20))
  circ(u, p, 130, 452, 20, fill: white, stroke: 1.5pt + rgb(240, 150, 20))
  seg(p, (57, 380), (110, 390), lw: 1.1pt, color: rgb(240, 150, 20))
  seg(p, (57, 462), (110, 452), lw: 1.1pt, color: rgb(240, 150, 20))
  txt(p, 145, 420, [VehBrEmb], size: f(28), fill: rgb(240, 150, 20), anchor: "west")
  circ(u, p, 36, 560, 21, fill: white, stroke: 1.5pt + rgb(180, 60, 180))
  circ(u, p, 36, 642, 21, fill: white, stroke: 1.5pt + rgb(180, 60, 180))
  circ(u, p, 130, 560, 20, fill: white, stroke: 1.5pt + rgb(180, 60, 180))
  circ(u, p, 130, 642, 20, fill: white, stroke: 1.5pt + rgb(180, 60, 180))
  seg(p, (57, 560), (110, 560), lw: 1.1pt, color: rgb(180, 60, 180))
  seg(p, (57, 642), (110, 642), lw: 1.1pt, color: rgb(180, 60, 180))
  txt(p, 70, 601, [RegEmb], size: f(28), fill: rgb(180, 60, 180))
  txt(p, 300, 35, [跳跃连接], size: f(34), fill: rgb(20, 130, 30), weight: "bold")
  seg(p, (70, 70), (70, 90), lw: 4pt, color: rgb(20, 130, 30))
  seg(p, (70, 70), (520, 70), lw: 4pt, color: rgb(20, 130, 30))
  seg(p, (520, 70), (520, 350), lw: 4pt, color: rgb(20, 130, 30))

})
