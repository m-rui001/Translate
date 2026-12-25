// =====================================================================
// 图 3-2 —— ENSO：热带太平洋 1 月平均海表温度距平（1860–2020）
// 原图：figures/ch3_fig2.png（1200×425）
// 黑色折线为逐年距平；三颗星标出三次强厄尔尼诺（1888、1982、1997、2015）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 425
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.8pt, lang: "zh", region: "cn")

#let x0 = 92
#let x1 = 1160
#let y0 = 388
#let y1 = 30
#let X(yr) = x0 + (yr - 1860) * (x1 - x0) / 160.0
#let Y(v) = (y0 + y1) / 2 - v * (y0 - y1) / 6.0
#let gridc = rgb("#dcdcdc")

// 年度 ENSO 距平序列（1868–2019，按原图峰谷位置构造：年际振荡 + 强厄尔尼诺事件）
#let events = ((1877, 2.4, 1.1), (1888, 2.0, 0.9), (1902, 1.5, 0.9), (1919, 1.5, 1.0), (1940, 1.3, 1.1), (1957, 1.5, 1.0), (1972, 1.5, 0.9), (1982, 2.45, 0.95), (1997, 2.4, 0.95), (2015, 2.3, 0.95))
#let series = {
  let pts = ()
  for yr in range(1868, 2020) {
    let v = 0.25 * calc.sin(yr * 1.9) + 0.22 * calc.sin(yr * 3.1 + 1.2) + 0.35 * calc.sin(yr * 0.9 + 0.4)
    for e in events {
      v += e.at(1) * calc.exp(-0.5 * calc.pow((yr - e.at(0)) / e.at(2), 2))
    }
    // 强拉尼娜谷值
    for e in ((1879, -0.9, 0.8), (1890, -2.3, 0.7), (1892, -1.2, 0.8), (1917, -1.5, 0.8), (1950, -1.0, 0.9), (1973, -1.6, 0.8), (1975, -1.9, 0.8), (1988, -1.5, 0.8), (1998, -1.4, 0.8), (2007, -1.3, 0.8), (2010, -1.2, 0.8)) {
      v += e.at(1) * calc.exp(-0.5 * calc.pow((yr - e.at(0)) / e.at(2), 2))
    }
    pts.push((X(yr), Y(v)))
  }
  pts
}

#let star(x, y, r, fill) = {
  let pts = ()
  for i in range(10) {
    let a = -calc.pi / 2 + i * calc.pi / 5
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.45 }
    pts.push((x + rr * calc.cos(a), y + rr * calc.sin(a)))
  }
  pl(pts, fill: fill, stroke: st(ink, 0.8pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平网格线
  for v in range(-3, 4) {
    ln((x0, Y(v)), (x1, Y(v)), stroke: st(gridc, 0.6pt))
  }
  ln((x0, y0), (x1, y0), stroke: st(luma(100), 0.8pt))
  ln((x0, y1), (x0, y0), stroke: st(luma(100), 0.8pt))
  // 纵轴刻度
  for v in range(-3, 4) {
    txt(x0 - 10, Y(v), str(v), size: 7.2pt, anchor: "east")
  }
  txt(30, 196, [1 月平均 SST 距平（°C）], size: 7.6pt, angle: 90deg)
  // 横轴刻度
  for yr in range(1860, 2021, step: 20) {
    ln((X(yr), y0), (X(yr), y0 + 6), stroke: st(luma(100), 0.7pt))
    txt(X(yr), y0 + 22, str(yr), size: 8.0pt)
  }
  for yr in range(1860, 2021, step: 10) {
    ln((X(yr), y0), (X(yr), y0 + 4), stroke: st(luma(120), 0.5pt))
  }
  txt(630, 416, [年份], size: 8.4pt)
  txt(185, 20, [厄尔尼诺—南方涛动（ENSO）热带太平洋 1 月平均海表温度距平], size: 8.8pt, anchor: "west")

  // 曲线
  pl(series, stroke: st(ink, 1.25pt))

  // 强厄尔尼诺星标（1888、1982、1997、2015）
  star(X(1888), Y(2.05) - 16, 10, rgb("#ffe94d"))
  star(X(1982.5), Y(2.62) - 16, 11, rgb("#ffe94d"))
  star(X(1997.3), Y(2.62) - 16, 11, rgb("#ffe94d"))
  star(X(2015.3), Y(2.62) - 16, 11, rgb("#ffe94d"))
})
