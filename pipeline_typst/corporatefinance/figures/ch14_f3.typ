// 图 14.3 互联网泡沫，NASDAQ 综合指数，1995—2002 年
#import "../cf_common.typ": *

#fig(685, 361, {
  let x0 = 56
  let x1 = 670
  let ytop = 20
  let ybot = 320
  for v in range(0, 5001, step: 1000) {
    let y = ym(v, 0, 5000, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#7f7f7f"), w: 0.8)
    tc(x0 - 8, y, if v == 0 { "0" } else { str(v) }, size: 12, anchor: "east")
  }
  for yr in range(1994, 2006, step: 1) {
    let x = xm(yr, 1994, 2005, x0, x1)
    line(x, ytop, x, ybot, color: rgb("#7f7f7f"), w: 0.8)
    tc(x, ybot + 18, str(yr), size: 11)
  }
  line(x0, ytop, x0, ybot, color: black, w: 1)
  line(x0, ybot, x1, ybot, color: black, w: 1)
  tc(10, 170, "NASDAQ", size: 12, anchor: "west")
  // NASDAQ 指数月度近似走势（1994:743 → 2000.2:5048 → 2002.10:1114 → 2005:2150）
  let anchors = ((1994.0, 743), (1995.0, 750), (1996.0, 1050), (1997.0, 1300), (1998.0, 1600), (1998.8, 1500), (1999.0, 2200), (1999.5, 2800), (2000.0, 4100), (2000.15, 5048), (2000.4, 3300), (2000.7, 4100), (2001.0, 2800), (2001.3, 2000), (2001.6, 1750), (2002.0, 2100), (2002.3, 1600), (2002.6, 1300), (2002.85, 1114), (2003.2, 1400), (2003.6, 1900), (2004.0, 2050), (2004.5, 1950), (2005.0, 2150))
  // 在锚点间线性插值并叠加小幅锯齿波动
  let pts = ()
  let n = 220
  for i in range(n + 1) {
    let t = 1994 + i / n * 11
    // 找到所在区间
    let v = anchors.at(0).at(1)
    for k in range(anchors.len() - 1) {
      let a = anchors.at(k)
      let b = anchors.at(k + 1)
      if t >= a.at(0) and t <= b.at(0) {
        let f = (t - a.at(0)) / (b.at(0) - a.at(0))
        v = a.at(1) + (b.at(1) - a.at(1)) * f
      }
    }
    v += 55 * calc.sin(i * 1.9) + 30 * calc.sin(i * 3.7)
    pts.push((xm(t, 1994, 2005, x0, x1), -ym(calc.max(v, 0), 0, 5500, ytop, ybot)))
  }
  draw.line(..pts, stroke: (paint: rgb("#a6a6a6"), thickness: 1.6pt))
  // 填充到底部
  let area = pts + ((x1, -ybot), (x0, -ybot))
  draw.line(..area, close: true, fill: rgb("#a6a6a6").transparentize(20%), stroke: none)
})
