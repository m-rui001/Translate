// =====================================================================
// 图 3-6 —— 北极海冰范围（1850–2020）
// 原图：figures/ch3_fig6.png（1200×440）
// 黑色折线为海冰范围（平方千米）；蓝色虚线标出卫星记录开始（1979）
// 与夏季海冰急剧下降的起点（2007）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 440
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.67cm, height: 5.62cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.8pt, lang: "zh", region: "cn")

#let X(yr) = 66 + (yr - 1850) * (1160 - 66) / 170.0
#let Y(v) = 410 - (v - 3000000) * (410 - 10) / 7000000.0
#let gridc = rgb("#dcdcdc")

// 形态控制点（平方公里）
#let ctrl = ((1850, 9200000), (1860, 9300000), (1870, 9350000), (1880, 9300000), (1890, 9300000), (1900, 9050000), (1910, 9250000), (1920, 8900000), (1930, 8950000), (1935, 8500000), (1940, 8100000), (1950, 8300000), (1960, 8500000), (1965, 8900000), (1970, 8000000), (1975, 8000000), (1980, 7800000), (1990, 7600000), (2000, 7000000), (2007, 6400000), (2010, 5200000), (2015, 4800000), (2020, 4700000))
#let interp(pts, yr) = {
  let v = pts.at(0).at(1)
  for i in range(pts.len() - 1) {
    let (y0, v0) = pts.at(i)
    let (y1, v1) = pts.at(i + 1)
    if yr >= y0 and yr <= y1 { v = v0 + (v1 - v0) * (yr - y0) / (y1 - y0) }
  }
  v
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for v in range(3000000, 10000001, step: 1000000) {
    ln((66, Y(v)), (1170, Y(v)), stroke: st(gridc, 0.6pt))
    txt(56, Y(v), str(v), size: 7.4pt, anchor: "east")
  }
  ln((66, 410), (1170, 410), stroke: st(luma(80), 0.8pt))
  ln((66, 10), (66, 410), stroke: st(luma(80), 0.8pt))
  for yr in range(1850, 2021, step: 10) {
    ln((X(yr), 410), (X(yr), 416), stroke: st(luma(100), 0.6pt))
    txt(X(yr), 430, str(yr), size: 7.4pt)
  }
  txt(60, 220, [平方公里], size: 7.8pt, angle: 90deg)
  txt(610, 436, [年份], size: 8.0pt)
  txt(120, 16, [北极海冰范围], size: 9.0pt, anchor: "west")

  // 蓝色竖虚线与注释
  ln((X(1979), 10), (X(1979), 410), stroke: st(rgb("#2c6fb5"), 1.1pt, dash: "dashed"))
  txt(X(1979) + 10, 42, [开始], size: 7.2pt, anchor: "west")
  txt(X(1979) + 10, 62, [卫星记录，], size: 7.2pt, anchor: "west")
  txt(X(1979) + 10, 82, [1979], size: 7.2pt, anchor: "west")
  ln((X(2007), 10), (X(2007), 410), stroke: st(rgb("#2c6fb5"), 1.1pt, dash: "dashed"))
  txt(X(2007) + 10, 34, [大幅下降], size: 7.2pt, anchor: "west")
  txt(X(2007) + 10, 54, [夏季海冰，], size: 7.2pt, anchor: "west")
  txt(X(2007) + 10, 74, [2007], size: 7.2pt, anchor: "west")

  // 折线：控制点 + 确定性年际涨落，并保留若干深谷
  let pts = ()
  for yr in range(1850, 2020) {
    let v = interp(ctrl, yr) + 160000 * calc.sin(yr * 2.3) + 110000 * calc.sin(yr * 0.9 + 0.7) + 90000 * calc.sin(yr * 1.7 + 2.1)
    // 少数明显低谷
    for d in ((1912, -650000), (1952, -800000), (1972, -500000), (2007, -700000), (2012, -1000000)) {
      v += d.at(1) * calc.exp(-0.5 * calc.pow((yr - d.at(0)) / 1.0, 2))
    }
    pts.push((X(yr), Y(v)))
  }
  pl(pts, stroke: st(ink, 1.2pt))
})
