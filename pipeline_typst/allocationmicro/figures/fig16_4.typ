// =====================================================================
// 图 16.4 —— 英国劳动生产率与实际工资（1760—1935）
// 原图：pipeline_typst/allocationmicro/figures/fig16_4.png（1466×818 px）
// 五年中心移动平均；指数以 1760 年 = 100 计。
// 红色：Real wages；蓝色：Labour productivity；横轴 1760—1930。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1466
#let H = 818
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

#let cred = rgb("#d13a32")
#let cblue = rgb("#3a4f9a")

// 线性插值加密，保持原图年际小波动
#let dense(pts, y0, y1, n: 300) = {
  let out = ()
  for k in range(n + 1) {
    let yr = y0 + (y1 - y0) * k / n
    let i = 0
    while i < pts.len() - 2 and pts.at(i + 1).at(0) < yr { i += 1 }
    let a = pts.at(i)
    let b = pts.at(calc.min(i + 1, pts.len() - 1))
    let t = if b.at(0) == a.at(0) { 0 } else { calc.min(1, calc.max(0, (yr - a.at(0)) / (b.at(0) - a.at(0)))) }
    out.push((yr, a.at(1) + (b.at(1) - a.at(1)) * t))
  }
  out
}

#canvas({
  bg(W, H, u)
  let x0 = 185
  let x1 = 1400
  let y0 = 56
  let y1 = 655
  let X(yr) = x0 + (yr - 1760) / (1935 - 1760) * (x1 - x0)
  let Y(v) = y1 - v / 400 * (y1 - y0)

  // 水平网格线（100, 200, 300, 400）
  for v in (0, 100, 200, 300, 400) {
    draw.line(P(x0, Y(v), u), P(x1, Y(v), u), stroke: (paint: rgb("#c8c8c8"), thickness: lw(1.1, u)))
    draw.line(P(x0 - 8 * u, Y(v), u), P(x0, Y(v), u), stroke: (paint: ink, thickness: lw(1.2, u)))
    draw.content(P(x0 - 16, Y(v), u), anchor: "east", text(font: pfont, size: 8pt)[#v])
  }
  // 横轴刻度
  for yr in (1760, 1810, 1860, 1910, 1930) {
    draw.line(P(X(yr), y1, u), P(X(yr), y1 + 8 * u, u), stroke: (paint: ink, thickness: lw(1.2, u)))
    draw.content(P(X(yr), y1 + 28, u), anchor: "center", text(font: pfont, size: 8pt)[#yr])
  }
  draw.line(P(x0, y0, u), P(x0, y1, u), stroke: (paint: ink, thickness: lw(1.3, u)))
  draw.line(P(x0, y1, u), P(x1, y1, u), stroke: (paint: ink, thickness: lw(1.3, u)))
  // 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 70, u), anchor: "center", text(font: pfont, size: 9pt, weight: "bold")[年份])
  draw.content(P(45, (y0 + y1) / 2, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: pfont, size: 9pt, weight: "bold")[指数（1760 = 100）]))

  // ---------- 数据（1760—1935）----------
  let prod = ((1760, 104), (1765, 100), (1770, 99), (1780, 102), (1790, 103), (1800, 105),
              (1805, 110), (1810, 117), (1820, 126), (1830, 127), (1840, 134), (1850, 145),
              (1855, 152), (1860, 160), (1865, 178), (1870, 192), (1875, 200), (1880, 211),
              (1885, 228), (1890, 247), (1895, 260), (1900, 272), (1905, 277), (1908, 282),
              (1910, 295), (1912, 325), (1914, 345), (1916, 350), (1919, 320), (1921, 313),
              (1924, 325), (1928, 345), (1932, 352), (1935, 358))
  let wage = ((1760, 103), (1762, 98), (1765, 90), (1768, 87), (1770, 85), (1772, 78),
              (1775, 84), (1780, 88), (1785, 90), (1790, 88), (1795, 80), (1800, 78),
              (1805, 82), (1810, 87), (1813, 86), (1815, 80), (1820, 84), (1825, 92),
              (1830, 94), (1835, 96), (1840, 93), (1845, 98), (1850, 100), (1853, 101),
              (1856, 104), (1858, 95), (1860, 98), (1862, 98), (1865, 106), (1868, 108),
              (1870, 102), (1873, 102), (1876, 110), (1880, 116), (1885, 124), (1890, 134),
              (1895, 142), (1900, 152), (1905, 155), (1908, 170), (1910, 165), (1912, 145),
              (1914, 132), (1916, 150), (1918, 170), (1920, 195), (1924, 200), (1928, 205),
              (1932, 215), (1935, 228))

  let dprod = dense(prod, 1760, 1935).map(p => (X(p.at(0)), Y(p.at(1))))
  let dwage = dense(wage, 1760, 1935).map(p => (X(p.at(0)), Y(p.at(1))))
  curve(dprod, u, color: cblue, w: lw(1.9, u), seg: 6)
  curve(dwage, u, color: cred, w: lw(1.9, u), seg: 6)

  // 图例（左上）
  draw.line(P(215, 78, u), P(275, 78, u), stroke: (paint: cred, thickness: lw(1.8, u)))
  draw.content(P(285, 78, u), anchor: "west", text(font: pfont, size: 8pt)[实际工资])
  draw.line(P(505, 78, u), P(565, 78, u), stroke: (paint: cblue, thickness: lw(1.8, u)))
  draw.content(P(575, 78, u), anchor: "west", text(font: pfont, size: 8pt)[劳动生产率])
})
