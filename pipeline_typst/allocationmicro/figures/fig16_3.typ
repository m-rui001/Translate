// =====================================================================
// 图 16.3 —— 历史的曲棍球棒：五个国家人均国内生产总值（1000—2018）
// 原图：pipeline_typst/allocationmicro/figures/fig16_3.png（1580×1246 px）
// 来源：CORE 项目。英国（蓝）、日本（橙）、意大利（绿）、中国（紫）、
// 印度（黑）人均 GDP（2011 年国际元）；横轴年份 1000—2050，纵轴 0—40000。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1580
#let H = 1246
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

#let cUK = rgb("#3f51b5")
#let cJP = rgb("#e8963a")
#let cIT = rgb("#3f9a4a")
#let cCN = rgb("#9c4b9c")
#let cIN = rgb("#1a1a1a")

// 将控制点按年份线性插值到密集采样，并叠加确定性小波动（仅用于表现历史锯齿）
#let dense(pts, y0, y1, amp: 0.0, freq: 0.35, seed: 0.0) = {
  let out = ()
  let n = 400
  for k in range(n + 1) {
    let yr = y0 + (y1 - y0) * k / n
    // 分段线性插值
    let i = 0
    while i < pts.len() - 2 and pts.at(i + 1).at(0) < yr { i += 1 }
    let a = pts.at(i)
    let b = pts.at(calc.min(i + 1, pts.len() - 1))
    let t = if b.at(0) == a.at(0) { 0 } else { calc.min(1, calc.max(0, (yr - a.at(0)) / (b.at(0) - a.at(0)))) }
    let v = a.at(1) + (b.at(1) - a.at(1)) * t
    let noise = if amp == 0 { 0 } else { amp * (calc.sin(yr * freq + seed) + 0.6 * calc.sin(yr * freq * 2.7 + seed * 2.1) + 0.4 * calc.sin(yr * freq * 5.3 + seed)) }
    out.push((yr, calc.max(0, v + noise)))
  }
  out
}

#canvas({
  bg(W, H, u)
  let x0 = 205
  let x1 = 1450
  let y0 = 105
  let y1 = 1088
  let Ymin = 0
  let Ymax = 40000
  let X(yr) = x0 + (yr - 1000) / (2050 - 1000) * (x1 - x0)
  let Y(v) = y1 - (v - Ymin) / (Ymax - Ymin) * (y1 - y0)

  // 水平网格线与纵轴刻度
  for v in range(0, 45000, step: 5000) {
    if v > 0 { draw.line(P(x0, Y(v), u), P(x1, Y(v), u), stroke: (paint: rgb("#d9d9d9"), thickness: lw(0.9, u))) }
    if v == 0 { continue }
    let yy = Y(v)
    draw.line(P(x0 - 8 * u, yy, u), P(x0, yy, u), stroke: (paint: ink, thickness: lw(1.1, u)))
    draw.content(P(x0 - 16, yy, u), anchor: "east", text(font: pfont, size: 8.5pt)[#(if v == 0 { "0" } else { str(int(v / 1000)) + ",000" })])
  }
  // 横轴刻度
  for yr in range(1000, 2001, step: 200) {
    draw.line(P(X(yr), y1, u), P(X(yr), y1 + 8 * u, u), stroke: (paint: ink, thickness: lw(1.1, u)))
    draw.content(P(X(yr), y1 + 28, u), anchor: "center", text(font: pfont, size: 8.5pt)[#yr])
  }
  draw.line(P(x0, y0, u), P(x0, y1, u), stroke: (paint: ink, thickness: lw(1.4, u)))
  draw.line(P(x0, y1, u), P(x1, y1, u), stroke: (paint: ink, thickness: lw(1.4, u)))
  // 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 68, u), anchor: "center", text(font: pfont, size: 11pt, weight: "bold")[年份])
  draw.content(P(55, (y0 + y1) / 2, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: pfont, size: 11pt, weight: "bold")[人均GDP]))

  // ---------- 五国曲线数据 ----------
  // 英国：1700 年后缓慢起步，1900 年代剧烈波动后急升
  let uk = ((1000, 900), (1200, 900), (1250, 960), (1300, 1050), (1350, 1200), (1400, 1250),
            (1450, 1600), (1500, 1500), (1550, 1650), (1600, 1850), (1650, 2100), (1700, 2500),
            (1750, 2950), (1800, 3500), (1830, 3800), (1850, 4700), (1870, 5600), (1880, 6800),
            (1890, 8200), (1900, 9200), (1908, 7800), (1912, 10200), (1915, 12200), (1919, 9600),
            (1925, 10800), (1935, 12600), (1945, 15000), (1950, 17500), (1955, 18300),
            (1965, 21000), (1975, 22000), (1985, 25500), (1995, 28500), (2005, 33000),
            (2012, 35200), (2016, 36500), (2019, 37200), (2022, 34400), (2025, 38000))
  let jp = ((1000, 750), (1200, 700), (1250, 800), (1300, 850), (1400, 900), (1500, 950),
            (1600, 950), (1700, 900), (1800, 950), (1830, 1000), (1860, 1200), (1880, 1600),
            (1900, 2200), (1915, 2900), (1925, 3200), (1940, 2800), (1950, 3000), (1960, 5200),
            (1965, 8500), (1970, 13000), (1978, 18000), (1985, 23000), (1995, 26000),
            (2005, 28000), (2013, 33000), (2018, 36500), (2022, 35200), (2025, 39000))
  let it = ((1300, 2800), (1350, 2600), (1400, 3300), (1420, 3500), (1450, 3850), (1480, 3400),
            (1500, 3600), (1550, 3000), (1600, 3200), (1650, 3400), (1700, 3200), (1750, 3000),
            (1800, 3000), (1850, 3200), (1880, 3400), (1900, 4000), (1912, 4200), (1920, 4700),
            (1930, 4500), (1940, 4300), (1950, 4600), (1960, 3200), (1965, 5500), (1970, 8500),
            (1980, 14000), (1985, 18000), (1990, 22000), (1995, 26000), (2000, 29500),
            (2005, 32500), (2010, 36000), (2014, 36000), (2017, 37000), (2020, 35000), (2025, 34200))
  let cn = ((1000, 1000), (1200, 1100), (1300, 1100), (1400, 1200), (1500, 1300), (1600, 1300),
            (1700, 1400), (1800, 1500), (1850, 1400), (1900, 1500), (1950, 1500), (1970, 1700),
            (1980, 2100), (1990, 3500), (2000, 5000), (2010, 8500), (2015, 10500), (2020, 12000), (2025, 13200))
  let ind = ((1000, 800), (1200, 800), (1300, 800), (1400, 850), (1500, 900), (1600, 950),
             (1700, 1000), (1800, 1050), (1850, 1100), (1900, 1100), (1950, 1000), (1970, 1200),
             (1980, 1400), (1990, 1800), (2000, 2400), (2010, 3600), (2015, 5000), (2020, 5600), (2025, 6800))

  // 绘制曲线：在早期数据区间叠加小幅历史锯齿
  let plot-series(pts, col, startYr, endYr, noiseAmp) = {
    let d = dense(pts, startYr, endYr, amp: noiseAmp, freq: 0.42, seed: 1.3)
    let sp = d.map(p => (X(p.at(0)), Y(p.at(1))))
    draw.line(..tr(sp, u), stroke: (paint: col, thickness: lw(1.3, u)))
    // 末端大实心圆点
    let last = pts.at(pts.len() - 1)
    draw.circle(P(X(last.at(0)), Y(last.at(1)), u), radius: 7.5 * u, fill: col, stroke: none)
  }
  plot-series(uk, cUK, 1000, 2025, 120)
  plot-series(jp, cJP, 1000, 2025, 40)
  plot-series(it, cIT, 1300, 2025, 260)
  plot-series(cn, cCN, 1000, 2025, 35)
  plot-series(ind, cIN, 1000, 2025, 35)

  // 图例（右上，线 + 大圆点 + 国名）
  let leg = ((cUK, "英国", 120), (cJP, "日本", 185), (cIT, "意大利", 250), (cCN, "中国", 315), (cIN, "印度", 380))
  for (col, name, yy) in leg {
    draw.line(P(1130, yy, u), P(1200, yy, u), stroke: (paint: col, thickness: lw(1.6, u)))
    draw.circle(P(1175, yy, u), radius: 7.5 * u, fill: col, stroke: none)
    draw.content(P(1215, yy, u), anchor: "west", text(font: pfont, size: 8.5pt)[#name])
  }
})
