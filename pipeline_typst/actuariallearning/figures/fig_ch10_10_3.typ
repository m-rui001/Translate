// 图 10.3 词的共现矩阵
// 手写 CeTZ 矢量图；画布 675×571。
#import "/fig_kit.typ": *

#fig(675, 571, (u, p) => {
  let f = n => fpt(n, u)
  // 共现矩阵：横轴 context word，纵轴 center word；对角线灰线，稀疏彩色方块
  boxr(p, 69, 62, 609, 520, stroke: 0.9pt + blk)
  seg(p, (69, 62), (609, 520), lw: 1.0pt, color: rgb(120, 120, 120))
  let rnd = 12345
  for i in range(0, 150) {
    for j in range(0, 150) {
      let h = calc.rem(i * 7919 + j * 104729 + i * j * 31, 977)
      if h < 16 {
        let x = 70 + j * 3.5
        let y = 63 + i * 3.0
        let sh = calc.rem(i * 17 + j * 13, 5)
        let c = if sh == 0 { rgb(210, 30, 20) } else if sh == 1 { rgb(240, 160, 30) } else if sh == 2 { rgb(240, 220, 60) } else if sh == 3 { rgb(60, 160, 70) } else { rgb(60, 90, 200) }
        boxr(p, x, y, x + 3, y + 2.6, fill: c, stroke: none)
      }
    }
  }
  txt(p, 340, 36, [共现矩阵], size: f(26), weight: "bold")
  txt(p, 340, 555, [上下文词（有序）], size: f(24))
  txt(p, 30, 290, [中心词（有序）], size: f(24), rot: -90deg)
  for k in range(0, 8) {
    txt(p, 75 + k * 75, 50, [#(k * 20)], size: f(15))
  }
  for k in range(0, 8) {
    txt(p, 58, 70 + k * 58, [#(10 + k * 20)], size: f(15), rot: -90deg)
  }
  // 色标
  for k in range(0, 30) {
    let t = k / 29
    let c = if t < 0.2 { rgb(230, 60, 30) } else if t < 0.4 { rgb(240, 200, 50) } else if t < 0.6 { rgb(80, 180, 80) } else if t < 0.8 { rgb(60, 170, 170) } else { rgb(50, 70, 190) }
    boxr(p, 629, 62 + 458 * t, 653, 62 + 458 * (t + 0.0345), fill: c, stroke: none)
  }
  boxr(p, 629, 62, 653, 520, stroke: 0.8pt + blk)
  for v in (0, 50, 100, 150, 200, 250, 300) {
    let y = 520 - v / 300 * 458
    txt(p, 662, y, [#(v)], size: f(14), anchor: "west")
  }

})
