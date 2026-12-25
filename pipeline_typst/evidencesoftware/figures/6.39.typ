// 图 6.39　不同 SRAM 器件的累计位翻转数随 Mbit 小时的变化
// 原图：figures/6.39.png（747×739）
// 说明：红=40nm SRAM（山上）、绿=山体下的 65nm SRAM、蓝=130nm SRAM（山下）；
// 三条曲线均呈阶梯状累计上升，图例位于左上。
#import "kit_es.typ": *

#let interp(tbl, x) = {
  let y = tbl.at(0).at(1)
  for i in range(tbl.len() - 1) {
    let a = tbl.at(i)
    let b = tbl.at(i + 1)
    if x >= a.at(0) and x <= b.at(0) {
      let t = (x - a.at(0)) / (b.at(0) - a.at(0))
      y = a.at(1) + t * (b.at(1) - a.at(1))
    }
  }
  y
}

#let stair(P, X, Y, tbl, col, n: 220, width: 1.5) = {
  let t0 = tbl.at(0).at(0)
  let t1 = tbl.at(tbl.len() - 1).at(0)
  let pp = ()
  let prev = tbl.at(0).at(1)
  for i in range(n + 1) {
    let t = t0 + (t1 - t0) * i / n
    let v = calc.max(prev, interp(tbl, t))
    prev = v
    if i > 0 { pp.push((X(t), Y(prev))) }
    pp.push((X(t), Y(v)))
  }
  line(P, pp, color: col, width: width)
}

#let W = 747
#let H = 739
#escanvas(W, H, 10cm, (P, u) => {
  let X(t) = 145 + t * 33.6
  let Y(v) = 645 - v * 0.665
  draw.line(P(140, 645), P(140, 15), stroke: (paint: black, thickness: 1.3pt))
  draw.line(P(140, 645), P(735, 645), stroke: (paint: black, thickness: 1.3pt))
  for (t, lab) in ((5, "5"), (10, "10"), (15, "15")) {
    draw.line(P(X(t), 645), P(X(t), 635), stroke: (paint: black, thickness: 1.2pt))
    T(P, X(t), 658, lab, size: 10, anchor: "north")
  }
  for (v, lab) in ((200, "200"), (400, "400"), (600, "600"), (800, "800")) {
    draw.line(P(140, Y(v)), P(152, Y(v)), stroke: (paint: black, thickness: 1.2pt))
    T(P, 130, Y(v), lab, size: 10, anchor: "east")
  }
  TY(P, 50, 330, "累计位翻转", size: 11)
  T(P, 430, 700, "Mbit 小时 x107", size: 11, anchor: "north")

  let rd = rgb("#e00000")
  let gr = rgb("#40e000")
  let bl = rgb("#2030e0")
  let red = ((0.5, 0), (1.2, 50), (1.8, 90), (2.2, 130), (2.6, 150), (3.0, 160), (3.6, 190), (4.0, 200), (4.6, 220), (5.2, 250), (5.8, 270), (6.4, 300), (7.0, 320), (7.5, 340), (8.0, 360), (8.2, 380), (8.6, 420), (9.2, 450), (10.0, 460), (10.3, 480), (10.6, 500), (10.9, 520), (11.2, 550), (11.5, 560), (12.2, 590), (12.8, 615), (13.1, 650), (13.6, 670), (14.0, 680), (14.2, 730), (14.6, 750), (15.0, 770), (15.2, 830), (15.6, 850), (16.0, 890), (16.2, 900))
  let green = ((0.5, 0), (1.2, 10), (1.8, 20), (2.4, 30), (3.0, 42), (3.6, 50), (4.6, 83), (5.2, 90), (6.0, 97), (7.0, 102), (8.0, 108), (9.0, 120), (10.0, 132), (11.0, 150), (12.0, 170), (13.0, 190), (14.0, 204), (15.0, 230), (15.6, 235))
  let blue = ((0.5, 0), (1.2, 10), (1.6, 28), (2.2, 50), (2.8, 76), (3.4, 95), (4.0, 110), (5.0, 130), (6.0, 143), (7.0, 158), (8.0, 170), (8.6, 175))
  stair(P, X, Y, red, rd)
  stair(P, X, Y, green, gr)
  stair(P, X, Y, blue, bl)

  // 左上角图例
  let items = ((rd, "40nm SRAM，山上"), (gr, "山体下的65nm SRAM"), (bl, "130nm SRAM，山下"))
  for i in range(items.len()) {
    let yy = 38 + i * 34
    draw.rect(P(207, yy - 11), P(228, yy + 11), fill: items.at(i).at(0), stroke: (paint: black, thickness: 1.6pt))
    T(P, 238, yy, items.at(i).at(1), size: 10, anchor: "west")
  }
})
