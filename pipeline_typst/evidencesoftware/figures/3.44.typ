// 图 3.44 —— 2011/2012/2014 年按排名分布的收入（SaaS 与总计，双对数）
// 原图：figures/3.44.png（767×726）
#import "hug13_kit.typ": *

#fig(767, 726, wcm: 10.5, (u, P) => {
  let X(v) = 140 + calc.log(v, base: 10) * 285
  let Y(v) = 640 - calc.log(v / 100, base: 10) * 155
  let cols = (rgb("#e00000"), rgb("#00c000"), blue)
  // 三组：总计（上）与 SaaS（下），各 3 年曲线（近幂律）
  for gi in range(3) {
    let col = cols.at(gi)
    // 总计
    let pts = ()
    for i in range(60) {
      let r = calc.pow(10, 0.0 + 2.0 * i / 59)
      let y = 60000 * calc.pow(r, -1.35 + 0.08 * gi)
      pts.push((X(r), Y(y)))
    }
    line(u, pts, color: col, w: 2.0pt)
    // SaaS（约 5 倍低）
    let pts2 = ()
    for i in range(45) {
      let r = calc.pow(10, 0.0 + 1.35 * i / 44)
      let y = 12000 * calc.pow(r, -1.35 + 0.12 * gi) * calc.pow(1.25, gi)
      pts2.push((X(r), Y(y)))
    }
    line(u, pts2, color: col, w: 2.0pt)
  }
  line(u, ((140, 25), (140, 640)), color: ink, w: 1.8pt)
  // 对数横轴
  line(u, ((140, 640), (725, 640)), color: ink, w: 1.8pt)
  for v in (1, 2, 5, 10, 20, 50, 100) {
    line(u, ((X(v), 640), (X(v), 650)), color: ink, w: 1.3pt)
    txt(u, X(v), 678, str(v), size: 9.33pt)
  }
  for v in (100, 200, 500, 1000, 2000, 5000, 10000, 20000, 50000) {
    line(u, ((140, Y(v)), (152, Y(v))), color: ink, w: 1.3pt)
    txt(u, 128, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 430, 708, [排名], size: 11pt)
  txt(u, 50, 330, [收入（百万美元）], size: 9.33pt, rot: -90deg)
  // 图例
  let lg = (("2014", cols.at(0)), ("2012", cols.at(1)), ("2011", cols.at(2)))
  for i in range(3) {
    let yy = 45 + i * 44
    swatch(u, 590, yy, 24, fill: lg.at(i).at(1), color: ink, w: 1.8pt)
    txt(u, 640, yy + 15, lg.at(i).at(0), size: 10.17pt, anchor: "west")
  }
  txt(u, 340, 470, [SaaS], size: 11pt)
  txt(u, 590, 390, [总计], size: 11pt)
})
