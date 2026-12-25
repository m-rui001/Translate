// 图 16.6 Philtronics 的现金状况——削减股利与不削减股利
#import "../cf_common.typ": *

#fig(685, 354, {
  let x0 = 68
  let x1 = 548
  let ytop = 16
  let ybot = 300
  for v in range(-300, 301, step: 100) {
    let y = ym(v, -300, 300, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e0e0e0"), w: 0.8)
    tc(x0 - 8, y, str(v), size: 12, anchor: "east")
  }
  let zero = ym(0, -300, 300, ytop, ybot)
  line(x0, ytop, x0, ybot, color: black, w: 1.4)
  line(x0, zero, x1, zero, color: black, w: 1.4)
  tc(26, 160, "百万美元", size: 13, anchor: "west")
  for i in range(2022, 2028) {
    let x = xm(i, 2021.5, 2027.5, x0, x1)
    tc(x, ybot + 22, str(i), size: 12)
  }
  // 两条折线
  let no_cut = ((2022, 250), (2023, 110), (2024, -55), (2025, -250), (2026, -235), (2027, -105))
  let cut = ((2022, 250), (2023, 165), (2024, 10), (2025, -75), (2026, 5), (2027, 130))
  let p1 = no_cut.map(((a, b)) => (xm(a, 2021.5, 2027.5, x0, x1), -ym(b, -300, 300, ytop, ybot)))
  let p2 = cut.map(((a, b)) => (xm(a, 2021.5, 2027.5, x0, x1), -ym(b, -300, 300, ytop, ybot)))
  draw.line(..p1, stroke: (paint: rgb("#e03020"), thickness: 3.6pt))
  draw.line(..p2, stroke: (paint: rgb("#4472c4"), thickness: 3.6pt))
  // 图例
  line(575, 130, 605, 130, color: rgb("#e03020"), w: 3.6)
  tc(612, 130, "现金状况（无）", size: 12, anchor: "west")
  tc(612, 148, "削减股利", size: 12, anchor: "west")
  line(575, 200, 605, 200, color: rgb("#4472c4"), w: 3.6)
  tc(612, 200, "现金状况（有）", size: 12, anchor: "west")
  tc(612, 218, "削减股利", size: 12, anchor: "west")
})
