// 图 7.1 双曲正切函数（不同陡度 w）
// 手写 CeTZ 矢量图；数据坐标由原图像素量取。画布 679×642。
#import "/fig_kit.typ": *

#fig(679, 642, (u, p) => {
  let f = n => fpt(n, u)
  boxr(p, 76, 40, 675, 577, stroke: 0.7pt + blk)
  txt(p, 375.5, 16, [双曲正切函数], size: f(30), anchor: "center", fill: blk, weight: "bold")
  txt(p, 375.5, 625, [x], size: f(26), anchor: "center")
  txt(p, 32, 308.5, [tanh], size: f(26), rot: -90deg)
  seg(p, (100, 577), (100, 585), lw: 0.7pt)
  txt(p, 100, 597, [-10], size: f(18))
  seg(p, (238, 577), (238, 585), lw: 0.7pt)
  txt(p, 238, 597, [-5], size: f(18))
  seg(p, (376, 577), (376, 585), lw: 0.7pt)
  txt(p, 376, 597, [0], size: f(18))
  seg(p, (514, 577), (514, 585), lw: 0.7pt)
  txt(p, 514, 597, [5], size: f(18))
  seg(p, (652, 577), (652, 585), lw: 0.7pt)
  txt(p, 652, 597, [10], size: f(18))
  seg(p, (68, 60), (76, 60), lw: 0.7pt)
  txt(p, 52, 60, [1.0], size: f(18), rot: -90deg)
  seg(p, (68, 184), (76, 184), lw: 0.7pt)
  txt(p, 52, 184, [0.5], size: f(18), rot: -90deg)
  seg(p, (68, 308), (76, 308), lw: 0.7pt)
  txt(p, 52, 308, [0.0], size: f(18), rot: -90deg)
  seg(p, (68, 432.5), (76, 432.5), lw: 0.7pt)
  txt(p, 52, 432.5, [-0.5], size: f(18), rot: -90deg)
  seg(p, (68, 557), (76, 557), lw: 0.7pt)
  txt(p, 52, 557, [-1.0], size: f(18), rot: -90deg)
  seg(p, (76, 308), (675, 308), lw: 1.0pt, dash: (4pt, 3pt))
  // 三条双曲正切曲线：w=5, 1, 1/5
  let ws = ((5, rgb(39, 58, 154)), (1, rgb(214, 39, 40)), (0.2, rgb(120, 200, 196)))
  for (w, col) in ws {
    let q = ()
    for k in range(0, 201) {
      let x = -10 + k * 0.1
      let e = calc.exp(2 * w * x)
      let y = (e - 1) / (e + 1)
      q.push((376 + x * 27.6, 308 - y * 248.5))
    }
    poly(p, q, lw: 1.6pt, color: col)
  }
  // 图例（左上角）
  boxr(p, 80, 46, 245, 155, stroke: 0.7pt + blk)
  let items = ((rgb(39, 58, 154), "w=5"), (rgb(214, 39, 40), "w=1"), (rgb(120, 200, 196), "w=1/5"))
  for (i, it) in items.enumerate() {
    let y = 66 + i * 30
    seg(p, (92, y), (138, y), lw: 1.6pt, color: it.at(0))
    txt(p, 148, y, it.at(1), size: f(18), anchor: "west")
  }

})
