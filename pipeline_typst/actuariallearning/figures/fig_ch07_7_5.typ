// 图 7.5 损失曲面 D(Y,theta) 的两个视角
// 手写 CeTZ 矢量图；画布 1375×717。
#import "/fig_kit.typ": *

#fig(1375, 717, (u, p) => {
  let f = n => fpt(n, u)
  // ---------------- view 1：三维曲面（分层色带近似） ----------------
  txt(p, 355, 24, [损失曲面（视角 1）], size: f(30), anchor: "center", weight: "bold")
  let band_cols = (rgb(214, 39, 40), rgb(240, 120, 30), rgb(248, 200, 40), rgb(255, 240, 90),
                   rgb(160, 215, 90), rgb(80, 175, 80), rgb(120, 210, 140), rgb(130, 210, 220), rgb(60, 115, 180))
  // 从上到下叠放 9 条波浪色带（模拟 3D 损失曲面）
  for (bi, col) in band_cols.enumerate() {
    let yb = 150 + bi * 48
    let q = ()
    for xi in range(0, 41) {
      let x = 118 + xi * 12
      let dip = 34 * calc.exp(-((x - 215) / 55) * ((x - 215) / 55)) + 34 * calc.exp(-((x - 420) / 60) * ((x - 420) / 60))
      let wx = if bi >= 6 { 0 } else { dip }
      q.push((x, yb + wx + (if calc.even(xi) { 4 } else { -4 })))
    }
    // 色带下边界
    let low = ()
    for xj in range(0, 41) {
      let xi = 40 - xj
      let x = 118 + xi * 12
      let dip = 34 * calc.exp(-((x - 215) / 55) * ((x - 215) / 55)) + 34 * calc.exp(-((x - 420) / 60) * ((x - 420) / 60))
      let wx = if bi >= 6 { 0 } else { dip }
      low.push((x, yb + 52 + wx + (if calc.rem(xi, 2) == 0 { -4 } else { 4 })))
    }
    poly(p, q + low, lw: 0pt, color: col, fill: col, close: true)
  }
  // 立方体线框
  seg(p, (60, 182), (190, 100), lw: 1.4pt)
  seg(p, (190, 100), (612, 160), lw: 1.4pt)
  seg(p, (612, 160), (600, 700), lw: 1.4pt)
  seg(p, (600, 700), (190, 612), lw: 1.4pt)
  seg(p, (190, 612), (60, 535), lw: 1.4pt)
  seg(p, (60, 535), (60, 182), lw: 1.4pt)
  seg(p, (612, 160), (640, 370), lw: 1.2pt)
  // 坐标轴标注与箭头
  seg(p, (48, 320), (48, 220), lw: 1.6pt)
  poly(p, ((42, 232), (48, 216), (54, 232)), lw: 1.6pt)
  txt(p, 30, 270, [D(Y,theta)], size: f(24), rot: -90deg)
  seg(p, (80, 548), (150, 600), lw: 1.6pt)
  poly(p, ((138, 590), (152, 602), (134, 604)), lw: 1.6pt)
  txt(p, 92, 620, [θ2], size: f(26), rot: 25deg)
  seg(p, (200, 640), (340, 668), lw: 1.6pt)
  poly(p, ((328, 660), (344, 670), (326, 676)), lw: 1.6pt)
  txt(p, 410, 678, [θ1], size: f(26))

  // ---------------- view 2：俯视等高线 ----------------
  txt(p, 1072, 24, [损失曲面（视角 2）], size: f(30), anchor: "center", weight: "bold")
  let quad = ((762, 323), (1145, 88), (1350, 470), (970, 700))
  poly(p, quad, lw: 1.4pt, color: blk, fill: rgb(80, 175, 80), close: true)
  // 两个局部极小（红心）与外围等高色带
  let centers = ((942, 388), (1158, 392))
  let radii = (22, 40, 62, 88, 118, 152)
  let ring_cols = (rgb(214, 39, 40), rgb(250, 120, 30), rgb(248, 200, 40), rgb(230, 230, 80), rgb(150, 215, 110), rgb(100, 190, 170))
  for c in centers {
    for (k, r) in radii.enumerate() {
      let q = ()
      for t in range(0, 36) {
        let a = t * 10deg
        q.push((c.at(0) + r * calc.cos(a) * 1.25, c.at(1) + r * calc.sin(a) * 0.92))
      }
      poly(p, q, lw: 0pt, color: ring_cols.at(k), fill: ring_cols.at(k), close: true)
    }
  }
  // 角落的蓝色低值区
  poly(p, ((800, 300), (1030, 105), (1140, 92), (1040, 200), (850, 340)), lw: 0pt, color: rgb(60, 115, 180), fill: rgb(60, 115, 180), close: true)
  poly(p, ((780, 350), (820, 320), (820, 460), (800, 500)), lw: 0pt, color: rgb(130, 210, 220), fill: rgb(130, 210, 220), close: true)
  poly(p, ((1230, 500), (1340, 470), (1290, 540), (1120, 660), (1090, 650)), lw: 0pt, color: rgb(130, 210, 220), fill: rgb(130, 210, 220), close: true)
  poly(p, ((990, 690), (1150, 560), (1140, 620), (1030, 690)), lw: 0pt, color: rgb(60, 115, 180), fill: rgb(60, 115, 180), close: true)

})
