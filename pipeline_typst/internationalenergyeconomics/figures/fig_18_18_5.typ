// ============================================================
// 图 18.5：Dated/WTI 与 Dated/LNS 价差（1999–2019，$/bbl）
// 原图 880×426 px；两条年度高频折线
// 说明：按原图主要峰谷以确定性月度公式近似
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.75cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 880
#let H = 426

#canvas(length: 16cm / 880, {
  rect(0, 0, W, H, fill: white)
  let x0 = 72.0
  let x1 = 858.0
  let y0 = 266.0
  let ky = (266.0 - 20.0) / 50.0
  let Y(v) = y0 - v * ky
  // y 轴 -20..30，每 10
  for v in (-20, -10, 0, 10, 20, 30) {
    let y = Y(v)
    seg(x0, y, x1, y, col: rgb("#e3e3e3"), w: 0.6pt)
    txt(x0 - 10, y, if v == 0 { "0.00" } else if v > 0 { str(v) + ".00" } else { str(v) + ".00" }, size: 8pt, fill: ink, anchor: "east")
  }
  seg(x0, 332, x1, 332, col: rgb("#bfbfbf"), w: 0.6pt)
  // 月度 n=246（1999-01 至 2019-06）
  let n = 246
  let X(i) = x0 + i * (x1 - x0) / (n - 1)
  let anchors_w = ((1999, -1), (2001, -0.5), (2003, 0.5), (2004, 2.5), (2005, 1), (2006, 3), (2007, 2), (2008, 9), (2008.8, -3), (2009.2, -5), (2009.7, 1), (2010.5, 1), (2011.0, 10), (2011.5, 25), (2011.8, 29), (2012.2, 17), (2012.7, 21), (2013.0, 20), (2013.3, 25), (2013.8, 15), (2014.0, 17), (2014.5, 10), (2015.0, 18), (2015.5, 8), (2016.0, 7), (2016.5, -2), (2017.0, 1), (2017.5, 1), (2018.0, 5), (2018.5, 9), (2019.0, 10), (2019.5, 5))
  let anchors_l = ((1999, -2), (2003, -1), (2005, -1), (2007, -2), (2008, -1), (2008.8, -8), (2009.0, -23), (2009.3, -3), (2009.8, -2), (2010.5, -1), (2011.0, 1), (2011.6, 3), (2012.0, 2), (2013.0, 7), (2013.5, 4), (2014.0, 5), (2014.5, 7), (2015.0, 2), (2016.0, 0), (2016.6, -4), (2017.0, 4), (2018.0, 2), (2018.5, 5), (2019.0, 4), (2019.5, 1))
  let interp(arr, yr) = {
    let v = arr.at(0).at(1)
    for k in range(arr.len() - 1) {
      let (ya, va) = arr.at(k)
      let (yb, vb) = arr.at(k + 1)
      if yr >= ya and yr <= yb {
        let t = (yr - ya) / (yb - ya)
        v = va + (vb - va) * t
      }
    }
    v
  }
  let pw = ()
  let pl = ()
  for i in range(n) {
    let yr = 1999 + i / 12.0
    let jw = 0.9 * calc.sin(i * 2.1) + 0.7 * calc.sin(i * 0.77 + 1)
    let jl = 0.5 * calc.sin(i * 1.7 + 0.5) + 0.4 * calc.sin(i * 0.6)
    pw.push((X(i), Y(interp(anchors_w, yr) + jw)))
    pl.push((X(i), Y(interp(anchors_l, yr) + jl)))
  }
  pline(pw, col: rgb("#2e75b6"), w: 2.4pt)
  pline(pl, col: rgb("#70ad47"), w: 2.4pt)
  // x 轴：每月标签（竖排 "1月" 与年份后两位）
  for yr in range(1999, 2020) {
    let i = (yr - 1999) * 12.0
    let x = X(i)
    rtxt(x + 4, 352, "1月", size: 7.2pt, fill: ink, angle: -90deg)
    let yy = yr - 2000
    rtxt(x + 15, 368, (if yy < 10 { "0" + str(yy) } else { str(yy) }), size: 7.2pt, fill: ink, angle: -90deg)
  }
  // 图例
  seg(270, 408, 325, 408, col: rgb("#2e75b6"), w: 2.6pt)
  txt(335, 408, "Dated/WTI", size: 8.5pt, fill: ink, anchor: "west")
  seg(450, 408, 505, 408, col: rgb("#70ad47"), w: 2.6pt)
  txt(515, 408, "Dated/LNS", size: 8.5pt, fill: ink, anchor: "west")
})
