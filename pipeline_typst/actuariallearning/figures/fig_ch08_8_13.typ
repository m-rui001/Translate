// 图 8.13 行程速度预测的 LSTM 网络结构
// 手写 CeTZ 矢量图；画布 1254×571。
#import "/fig_kit.typ": *

#fig(1254, 571, (u, p) => {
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
  box(p, 15, 55, 150, 130, ([输入],[$x_(t-tau:t-1)$]), sz: 20)
  box(p, 230, 45, 430, 140, ([LSTM 单元],[深度 $d = 1$]), fill: rgb(252, 224, 190), sz: 21)
  box(p, 520, 30, 750, 170, ([拼接],[进入浅层],[线性解码器]), fill: rgb(224, 224, 245), sz: 22)
  box(p, 845, 58, 1070, 150, ([输出],[$(hat(x)_(x,t))_(0 <= x <= 99)$]), fill: rgb(250, 210, 215), sz: 21)
  arr(p, (150, 92), (230, 92))
  arr(p, (430, 92), (520, 92))
  arr(p, (750, 92), (845, 92))
  box(p, 15, 230, 150, 310, ([国家],[$c$]), sz: 22)
  box(p, 230, 225, 430, 315, ([嵌入],[层]), fill: rgb(255, 250, 210), sz: 22)
  arr(p, (150, 270), (230, 270))
  arr(p, (430, 260), (560, 170))
  box(p, 15, 410, 150, 490, ([性别],[$g$]), sz: 22)
  box(p, 230, 405, 430, 495, ([嵌入],[层]), fill: rgb(255, 250, 210), sz: 22)
  arr(p, (150, 450), (230, 450))
  arr(p, (430, 440), (560, 170))

})
