// 图 3.4 机构投资者的崛起（资产占 GDP 百分比，1990—2016）
#import "../cf_common.typ": *

#fig(685, 304, {
  let x0 = 68
  let x1 = 650
  let ytop = 38
  let ybot = 250
  tc(350, 16, "机构投资者（占 GDP %）", size: 14)
  for v in range(0, 251, step: 50) {
    let y = ym(v, 0, 250, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.7)
    tc(x0 - 8, y, str(v), size: 10.5, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  line(x0, ybot, x1, ybot, color: black, w: 1.2)
  let years = (1990, 1992, 1994, 1996, 1998, 2000, 2002, 2004, 2006, 2008, 2010, 2012, 2014, 2016)
  for i in range(years.len()) {
    let cx = xm(years.at(i), 1990, 2016, x0, x1)
    line(cx, ybot, cx, ybot + 5, color: black, w: 1)
    tc(cx, ybot + 20, str(years.at(i)), size: 10)
  }
  // 数据折线（1990 年 67，2016 年约 230）
  let data = ((1990, 67), (1992, 78), (1994, 98), (1996, 112), (1998, 135), (2000, 154), (2002, 157), (2004, 162), (2006, 166), (2008, 172), (2010, 178), (2012, 190), (2014, 205), (2016, 229))
  let pts = data.map(((a, b)) => (xm(a, 1990, 2016, x0, x1), -ym(b, 0, 250, ytop, ybot)))
  draw.line(..pts, stroke: (paint: rgb("#4472c4"), thickness: 2.6pt))
  for (a, b) in data {
    circ(xm(a, 1990, 2016, x0, x1), ym(b, 0, 250, ytop, ybot), 3, fill: rgb("#4472c4"), stroke: none)
  }
})
