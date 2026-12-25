// 图 9.2 股权投资分类（股票、私募/公募、被动/主动）
#import "../cf_common.typ": *

#fig(685, 298, {
  let bxx(x, y, w, h, s, size: 13) = {
    rect(x, y, w, h, fill: white, stroke: 2, color: black, radius: 8)
    tb(x + w / 2, y + h / 2, w - 10, s, size: size)
  }
  bxx(2, 96, 164, 108, [股票], size: 15)
  bxx(256, 6, 164, 116, [私募], size: 14)
  bxx(256, 154, 164, 140, [公开], size: 14)
  bxx(504, 2, 178, 86, [\#align(center)[*=基本面* \ 选择业务基本面]], size: 11)
  bxx(504, 104, 178, 86, [\#align(center)[*=量化* \ 选择量化因子]], size: 11)
  bxx(504, 206, 178, 88, [\#align(center)[*=被动* \ 选择指数]], size: 11)
  // 连线
  line(166, 150, 256, 64, color: black, w: 1.8)
  line(166, 150, 256, 224, color: black, w: 1.8)
  line(420, 224, 504, 45, color: black, w: 1.8)
  line(420, 224, 504, 147, color: black, w: 1.8)
  line(420, 224, 504, 250, color: black, w: 1.8)
})
