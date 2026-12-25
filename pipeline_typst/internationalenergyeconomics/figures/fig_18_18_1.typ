// ============================================================
// 图 18.1：CL Aggregate OI 月度走势（1995–2019）
// 原图 884×422 px；蓝色面积图
// 说明：原图高频波动，按总体趋势与关键峰谷以确定性公式近似
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.64cm, margin: 0pt)
#set text(font: font, size: 7pt)
#let W = 884
#let H = 422

#canvas(length: 16cm / 884, {
  rect(0, 0, W, H, fill: white)
  txt(438, 18, "WTI原油总持仓量", size: 11pt, fill: ink)
  let x0 = 56.0
  let x1 = 866.0
  let y0 = 342.0
  let y1 = 40.0
  let ky = (y0 - y1) / 3000000.0
  // y 轴 0–3,000,000，每 500,000
  for i in range(0, 7) {
    let y = y0 - i * 500000 * ky
    seg(x0, y, x1, y, col: rgb("#e3e3e3"), w: 0.6pt)
    txt(x0 - 6, y, str(i * 500000), size: 8pt, fill: ink, anchor: "east")
  }
  // 月度序列：1995-01 至 2019-05（约 293 个月）
  let n = 293
  let X(i) = x0 + i * (x1 - x0) / (n - 1)
  // 关键趋势锚点（年份 -> 值）
  let anchors = ((1995, 330000), (1998, 430000), (1999, 520000), (2000, 620000), (2001, 520000), (2003, 460000), (2005, 650000), (2006, 780000), (2007, 1050000), (2008, 1480000), (2009, 1200000), (2010, 1280000), (2011, 1500000), (2012, 1380000), (2013, 1580000), (2014, 1850000), (2015, 1480000), (2016, 1650000), (2017, 1900000), (2018, 2450000), (2018.7, 2700000), (2019, 2150000), (2019.4, 2050000))
  let interp(yr) = {
    let v = anchors.at(0).at(1)
    for k in range(anchors.len() - 1) {
      let (ya, va) = anchors.at(k)
      let (yb, vb) = anchors.at(k + 1)
      if yr >= ya and yr <= yb {
        let t = (yr - ya) / (yb - ya)
        v = va + (vb - va) * t
      }
    }
    v
  }
  let pts = ()
  for i in range(n) {
    let yr = 1995 + i / 12.0
    let base = interp(yr)
    let noisy = 1 + 0.055 * calc.sin(i * 1.7) + 0.045 * calc.sin(i * 0.61 + 1.2) + 0.03 * calc.sin(i * 3.3)
    let spike = if i > 220 and i < 286 { 0.08 * calc.sin(i * 0.9) } else { 0 }
    let v = base * (noisy + spike)
    pts.push((X(i), y0 - v * ky))
  }
  let poly = ((X(0), y0),) + pts + ((X(n - 1), y0),)
  let c = poly.map(p => (p.at(0), -p.at(1)))
  draw.line(..c, close: true, fill: rgb("#4472c4"), stroke: (paint: rgb("#2f5597"), thickness: 0.5pt))
  // x 轴年份（旋转 -45°）
  for k in range(0, 25) {
    let yr = 1995 + k
    if yr <= 2019 {
      let i = (yr - 1995) * 12.0 + 2
      let x = X(i)
      if x <= x1 - 4 {
        rtxt(x, y0 + 14, "03/01/" + str(yr), size: 7.2pt, fill: ink, angle: -45deg)
      }
    }
  }
})
