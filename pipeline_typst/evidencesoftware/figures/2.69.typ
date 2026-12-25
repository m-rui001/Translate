// 图 2.69 —— 各主体的实际时间（分钟，对数纵轴）
// 原图：figures/2.69.png（761×750）
// 说明：横轴为 24 个主体，纵轴为对数刻度的实际时间；
// 多色折线为不同条件下的重复测量，整体趋势随时间/主体数增大而上升。
#import "hug13_kit.typ": *

#fig(761, 750, wcm: 10.5, (u, P) => {
  let cols = (red, rgb("#00c000"), blue, rgb("#00e0e0"), rgb("#c000c0"), rgb("#e0e000"), rgb("#ff8000"))
  let Y(v) = 600 - calc.log(v, base: 10) * 260 + calc.log(20, base: 10) * 260
  // 横轴 24 个主体
  let nmax = 24
  let X(j) = 150 + j * 24.5
  // 每个颜色画 3 条锯齿折线
  for ci in range(cols.len()) {
    for rep in range(3) {
      let pts = ()
      for j in range(nmax) {
        let base = 70 * calc.pow(1.068, j)
        let f1 = 0.55 + 0.9 * calc.abs(calc.sin(j * 1.9 + ci * 1.1 + rep * 2.3))
        let f2 = 0.85 + 0.35 * calc.cos(j * 3.1 + ci * 0.7 + rep * 1.4)
        let v = base * f1 * f2
        if v < 20 { v = 20 }
        if v > 2000 { v = 2000 }
        pts.push((X(j), Y(v)))
      }
      line(u, pts, color: cols.at(ci), w: 1.3pt)
    }
  }
  // 坐标轴
  line(u, ((140, 25), (140, 645)), color: ink, w: 2.0pt)
  line(u, ((140, 645), (740, 645)), color: ink, w: 2.0pt)
  for v in (20, 50, 100, 200, 500, 1000, 2000) {
    line(u, ((140, Y(v)), (150, Y(v))), color: ink, w: 1.4pt)
    txt(u, 128, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 400, 722, [主体], size: 11pt)
  txt(u, 56, 330, [实际时间（分钟）], size: 9.75pt, rot: -90deg)
})
