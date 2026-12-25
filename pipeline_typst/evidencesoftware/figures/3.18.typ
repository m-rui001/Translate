// 图 3.18 —— 提案数与提及次数（双对数散点与趋势线）
// 原图：figures/3.18.png（769×868）
#import "hug13_kit.typ": *

#fig(769, 868, wcm: 10.5, (u, P) => {
  let X(v) = 155 + calc.log(v, base: 10) * 205
  let Y(v) = 770 - calc.log(v, base: 10) * 305
  // 三组数据与对应趋势线
  let g = (
    (red, 50, 0.1, ((1,50),(2,25),(5,12),(10,7),(20,4.5),(50,2.3),(100,1.3),(300,0.8))),
    (rgb("#00c000"), 38, 40, ((1,52),(2,35),(5,20),(10,14),(20,10),(50,6.5),(100,4.5),(300,3.0))),
    (blue, 22, 12, ((1,20),(2,12),(5,6.5),(10,4),(20,2.2),(50,1.0))),
  )
  for gg in g {
    let col = gg.at(0)
    // 散点
    for i in range(14) {
      let xv = calc.pow(10, -0.1 + i / 13 * 2.35)
      let base = gg.at(2) * calc.pow(xv / 1.5, -1.0)
      let yy = base * (0.6 + 0.9 * calc.abs(calc.sin(i * 2.1 + gg.at(1))))
      if yy > 0.9 and yy < 60 {
        mark(u, "plus", X(xv), Y(yy), s: 9, color: col, w: 2.2pt)
      }
    }
    // 趋势线
    line(u, gg.at(3).map(p => (X(p.at(0)), Y(p.at(1)))), color: col, w: 2.0pt)
  }
  line(u, ((140, 40), (140, 770)), color: ink, w: 1.8pt)
  line(u, ((140, 770), (740, 770)), color: ink, w: 1.8pt)
  for v in (1, 2, 5, 10, 20, 50, 100, 300) {
    line(u, ((X(v), 770), (X(v), 780)), color: ink, w: 1.3pt)
    txt(u, X(v), 812, str(v), size: 8.5pt)
  }
  for v in (1, 2, 5, 10, 20, 50) {
    line(u, ((140, Y(v)), (152, Y(v))), color: ink, w: 1.3pt)
    txt(u, 128, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 430, 850, [提案], size: 11pt)
  txt(u, 55, 390, [提及次数], size: 8.5pt, rot: -90deg)
  // 图例
  let lg = (("与工作组主席", red), ("无工作组主席", rgb("#00c000")), ("等，带工作组主席", blue))
  for i in range(lg.len()) {
    let yy = 120 + i * 48
    swatch(u, 370, yy, 30, fill: lg.at(i).at(1), color: ink, w: 1.9pt)
    txt(u, 425, yy + 18, lg.at(i).at(0), size: 9.75pt, anchor: "west")
  }
})
