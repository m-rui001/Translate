// ============================================================
// 图 8.1：2012–2018 年逐月电价/负荷曲线与多年平均（折线图）
// 原图 881×390 px；7 条年份灰色曲线 + 1 条黑色平均值曲线
// 说明：原图曲线极密，按各年总体走势作矢量近似，平均值逐段量取
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.08cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 881
#let H = 390

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let x0 = 48.0
  let x1 = 738.0
  let y0 = 362.0
  let y1 = 14.0
  let ky = (y0 - y1) / 1400.0
  // 横向网格与 y 轴刻度 0–1400，每 200
  for i in range(0, 8) {
    let y = y0 - i * 200 * ky
    seg(42, y, 740, y, col: rgb("#e2e2e2"), w: 0.6pt)
    txt(34, y, str(i * 200), size: 7.6pt, fill: ink, anchor: "east")
  }
  // x 轴月份
  let months = ("1月", "2月", "3月", "4月", "5月", "6月", "7月", "8月", "9月", "10月", "11月", "12月")
  for i in range(0, 12) {
    let x = x0 + i * (x1 - x0) / 11.5
    txt(x, y0 + 14, months.at(i), size: 7.6pt, fill: ink)
  }
  seg(x0, y0, x1, y0, col: ink, w: 0.8pt)
  seg(x0, y1, x0, y0, col: ink, w: 0.8pt)

  // 七年份灰色曲线：以确定性正弦扰动叠加各自水平生成（示意原图密集波动）
  let n = 78
  let cols = (rgb("#8c8c8c"), rgb("#bdbdbd"), rgb("#a6a6a6"), rgb("#7f7f7f"), rgb("#c8c8c8"), rgb("#9e9e9e"), rgb("#8c8c8c"))
  let bases = (860, 780, 950, 820, 760, 900, 780)
  let amps = (120, 90, 110, 130, 80, 100, 95)
  let phs = (0.3, 1.5, 2.2, 0.8, 2.9, 1.1, 2.0)
  let dashes = (none, "dashed", none, "dotted", none, none, "dashed")
  let wts = (1.1pt, 1.3pt, 1.1pt, 1.3pt, 1.1pt, 1.1pt, 1.3pt)
  for j in range(7) {
    let pts = ()
    for i in range(n) {
      let t = i / (n - 1)
      let u = i * 1.0
      let wv = calc.sin(u * 0.63 + phs.at(j)) * 0.55 + calc.sin(u * 1.47 + phs.at(j) * 0.7) * 0.35 + calc.sin(u * 2.35 + j) * 0.22
      let trend = calc.sin(t * 3.14) * 60
      let val = calc.clamp(bases.at(j) + amps.at(j) * wv + trend, 250, 1080)
      pts.push((x0 + t * (x1 - x0), y0 - val * ky))
    }
    pline(pts, col: cols.at(j), w: wts.at(j), dash: dashes.at(j))
  }

  // 多年平均曲线（黑色粗线，按原图逐段量取）
  let avg = (720, 740, 780, 850, 800, 740, 750, 730, 770, 750, 720, 700, 730, 790, 860, 920, 960, 950, 970, 940, 910, 950, 920, 890, 860, 840, 830, 820, 810, 840, 820, 870, 830, 800, 760, 740, 750, 780, 770, 750, 730, 720, 700, 715, 720, 700, 705, 700)
  let aps = ()
  for i in range(avg.len()) {
    aps.push((x0 + i / (avg.len() - 1) * (x1 - x0), y0 - avg.at(i) * ky))
  }
  pline(aps, col: rgb("#111111"), w: 2.8pt)

  // 图例
  let lg = (("2012", cols.at(0), none), ("2013", cols.at(1), "dashed"), ("2014", cols.at(2), none), ("2015", cols.at(3), "dotted"), ("2016", cols.at(4), none), ("2017", cols.at(5), none), ("2018", cols.at(6), "dashed"))
  for i in range(7) {
    let (lab, col, dash) = lg.at(i)
    let y = 106 + i * 26
    seg(752, y, 790, y, col: col, w: 1.6pt, dash: dash)
    txt(798, y, lab, size: 7.8pt, fill: ink, anchor: "west")
  }
  seg(752, 292, 790, 292, col: rgb("#111111"), w: 2.8pt)
  txt(798, 292, "Average", size: 7.8pt, fill: ink, anchor: "west")
})
