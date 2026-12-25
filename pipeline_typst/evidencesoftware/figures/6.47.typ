// 图 6.47　五个开源项目测试套件的语句覆盖率随时间的变化（散点图）
// 原图：figures/6.47.png（750×731）
// 说明：红=Git、黄绿=Lighttpd、绿=Memcached、蓝=Redis、紫=Zeromq；
// 青色/彩色十字为各时间点的覆盖率测量值，图例位于左下。
#import "kit_es.typ": *

#let W = 750
#let H = 731
#escanvas(W, H, 10cm, (P, u) => {
  let X(t) = 140 + (t - 2009) * 112.4
  let Y(v) = 639 - v * 7.5375
  draw.line(P(134, 639), P(134, 18), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(134, 639), P(725, 639), stroke: (paint: black, thickness: 1.4pt))
  for (t, lab) in ((2009, "2009"), (2010, "2010"), (2011, "2011"), (2012, "2012"), (2013, "2013"), (2014, "2014")) {
    draw.line(P(X(t), 639), P(X(t), 627), stroke: (paint: black, thickness: 1.2pt))
    T(P, X(t), 662, lab, size: 10, anchor: "north")
  }
  for (v, lab) in ((0, "0"), (20, "20"), (40, "40"), (60, "60"), (80, "80")) {
    draw.line(P(134, Y(v)), P(146, Y(v)), stroke: (paint: black, thickness: 1.2pt))
    T(P, 122, Y(v), lab, size: 10, anchor: "east")
  }
  TY(P, 48, 330, "语句覆盖率", size: 11)
  T(P, 440, 700, "年份", size: 11, anchor: "north")

  let fr(i, k) = calc.rem(i * k + 0.257, 1.0)
  // 一组点云：x 范围、y 范围、点数、颜色
  let cloud(xa, xb, ya, yb, n, col, seed) = {
    for i in range(n) {
      let x = xa + (xb - xa) * fr(i + seed, 0.61803)
      let y = ya + (yb - ya) * fr(i * 1.7 + seed, 0.7548)
      // 点云在中心更密：按两端向中心收缩
      y = (ya + yb) / 2 + (y - (ya + yb) / 2) * 0.55
      mark(P, X(x), Y(y), kind: "plus", color: col, size: 7, width: 1.9)
    }
  }
  let rd = rgb("#e00000")
  let yg = rgb("#d8e000")
  let gr = rgb("#00e040")
  let bl = rgb("#1030e0")
  let pu = rgb("#a000e0")

  // Git
  cloud(2013.52, 2013.87, 80.0, 81.0, 55, rd, 1.0)
  // Lighttpd
  cloud(2010.78, 2010.95, 37.0, 39.0, 10, yg, 2.0)
  cloud(2010.95, 2011.45, 38.0, 40.5, 55, yg, 3.0)
  cloud(2011.5, 2012.25, 40.0, 42.0, 60, yg, 4.0)
  cloud(2012.45, 2012.92, 40.0, 41.5, 42, yg, 5.0)
  cloud(2013.25, 2013.80, 41.0, 43.0, 48, yg, 6.0)
  cloud(2013.85, 2013.97, 45.0, 49.5, 20, yg, 7.0)
  for p in ((2010.88, 2.0), (2011.47, 8.2), (2013.50, 8.2)) {
    mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: yg, size: 7, width: 1.9)
  }
  // Memcached
  cloud(2009.35, 2009.55, 70.0, 75.0, 30, gr, 8.0)
  cloud(2009.50, 2010.35, 74.0, 78.0, 90, gr, 9.0)
  cloud(2010.80, 2011.10, 74.0, 75.0, 8, gr, 10.0)
  cloud(2011.60, 2011.95, 73.0, 75.0, 42, gr, 11.0)
  cloud(2012.40, 2012.65, 72.0, 74.0, 26, gr, 12.0)
  cloud(2012.75, 2012.95, 72.0, 73.0, 18, gr, 13.0)
  for p in ((2011.47, 1.3), (2012.18, 0.6)) {
    mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: gr, size: 7, width: 1.9)
  }
  // Zeromq
  cloud(2011.95, 2012.50, 62.0, 67.0, 44, pu, 14.0)
  cloud(2012.50, 2013.00, 62.5, 65.0, 38, pu, 15.0)
  cloud(2013.10, 2013.65, 67.0, 72.0, 48, pu, 16.0)
  cloud(2013.72, 2013.85, 68.0, 72.0, 20, pu, 17.0)
  for p in ((2012.18, 60.2), (2012.38, 66.5), (2012.15, 46.2), (2013.52, 66.0)) {
    mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: pu, size: 7, width: 1.9)
  }
  // Redis
  cloud(2013.10, 2013.30, 62.0, 63.0, 22, bl, 18.0)
  cloud(2013.32, 2013.45, 60.0, 61.0, 12, bl, 19.0)
  cloud(2013.50, 2013.88, 59.0, 60.0, 32, bl, 20.0)
  mark(P, X(2013.55), Y(28.2), kind: "plus", color: bl, size: 7, width: 1.9)

  // 左下角图例
  let items = ((rd, "Git"), (yg, "Lighttpd"), (gr, "Memcached"), (bl, "Redis"), (pu, "Zeromq"))
  for i in range(items.len()) {
    let yy = 452 + i * 44
    draw.rect(P(160, yy - 12), P(190, yy + 12), fill: items.at(i).at(0), stroke: (paint: black, thickness: 1.8pt))
    T(P, 200, yy, items.at(i).at(1), size: 10, anchor: "west")
  }
})
