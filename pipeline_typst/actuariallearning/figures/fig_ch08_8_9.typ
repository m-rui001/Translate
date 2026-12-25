// 图 8.9 死亡率预测的 LSTM 网络结构
// 手写 CeTZ 矢量图；画布 1154×600。
#import "/fig_kit.typ": *

#fig(1154, 600, (u, p) => {
  let f = n => fpt(n, u)
  let box(p, x0, y0, x1, y1, txts, fill: white, stroke: 1.2pt + blk, sz: 18) = {
    boxr(p, x0, y0, x1, y1, fill: fill, stroke: stroke)
    for (k, s) in txts.enumerate() {
      txt(p, (x0 + x1) / 2, (y0 + y1) / 2 + (k - (txts.len() - 1) / 2) * 22, s, size: f(sz))
    }
  }
  let arr(p, a, b, color: blk, lw: 1.4pt) = {
    draw.line(p(a.at(0), a.at(1)), p(b.at(0), b.at(1)), stroke: (paint: color, thickness: lw), mark: (end: "stealth", fill: color, scale: 0.65))
  }
  box(p, 15, 65, 150, 140, ([输入],[$x_(t-tau:t-1)$]), sz: 20)
  box(p, 230, 55, 430, 150, ([LSTM 单元],[深度 $d = 1$]), fill: rgb(252, 224, 190), sz: 21)
  box(p, 520, 40, 750, 180, ([拼接],[进入浅层],[前馈层]), fill: rgb(224, 224, 245), sz: 22)
  box(p, 845, 68, 1010, 140, ([输出],[$hat(Y)_t$]), fill: rgb(250, 210, 215), sz: 22)
  arr(p, (150, 102), (230, 102))
  arr(p, (430, 102), (520, 102))
  arr(p, (750, 102), (845, 102))
  box(p, 15, 240, 150, 320, ([国家],[$c$]), sz: 22)
  box(p, 230, 235, 430, 325, ([嵌入],[层]), fill: rgb(255, 250, 210), sz: 22)
  arr(p, (150, 280), (230, 280))
  arr(p, (430, 270), (560, 180))
  box(p, 15, 420, 150, 500, ([性别],[$g$]), sz: 22)
  box(p, 230, 415, 430, 505, ([嵌入],[层]), fill: rgb(255, 250, 210), sz: 22)
  arr(p, (150, 460), (230, 460))
  arr(p, (430, 450), (560, 180))
  box(p, 555, 360, 655, 445, ([年份],[$t$]), sz: 22)
  arr(p, (605, 360), (605, 180))

})
