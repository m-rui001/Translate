// ============================================================
// 图 16.6：CAISO 2012–2020 年典型日净负荷曲线
// 原图 877×516 px；9 条小时曲线（0–23 时），含两处椭圆注释
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 9.41cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 877
#let H = 516

#canvas(length: 16cm / 877, {
  rect(0, 0, W, H, fill: white)
  txt(438, 18, "CAISO净负荷（2012—2020年）", size: 10.5pt, fill: ink, weight: "bold")
  let x0 = 76.0
  let x1 = 858.0
  let y0 = 438.0
  let y1 = 42.0
  let ky = (y0 - y1) / 28000.0
  // y 轴 0–28,000，每 2,000
  for i in range(0, 15) {
    let y = y0 - i * 2000 * ky
    seg(x0, y, x1, y, col: rgb("#e2e2e2"), w: 0.5pt)
    txt(x0 - 8, y, str(i * 2000), size: 6.8pt, fill: ink, anchor: "east")
  }
  rtxt(24, 240, "兆瓦", size: 8.5pt, fill: ink, weight: "bold")
  seg(x0, y0, x1, y0, col: ink, w: 0.8pt)
  seg(x0, y1, x0, y0, col: ink, w: 0.8pt)
  for h in range(0, 24) {
    let x = x0 + h * (x1 - x0) / 23.0
    seg(x, y0, x, y0 + 4, col: ink, w: 0.5pt)
    txt(x, y0 + 15, str(h), size: 7pt, fill: ink)
  }

  let X(h) = x0 + h * (x1 - x0) / 23.0
  let Y(v) = y0 - v * ky
  // 2012 实际曲线（夜间高、午间高、晚峰最高）
  let c2012 = (21200, 20700, 20200, 19600, 19300, 19350, 19600, 19900, 19500, 20300, 21500, 21800, 22000, 22100, 22200, 21600, 21000, 20700, 21300, 22700, 23300, 24200, 22600, 21100)
  let p12 = ()
  for h in range(24) { p12.push((X(h), Y(c2012.at(h)))) }
  pline(p12, col: rgb("#2e75b6"), w: 2.2pt)
  // 2013–2020 曲线：午间下凹逐年加深
  let dips = (1200, 2500, 3600, 4700, 5600, 6600, 7600, 8500)
  let cols = (rgb("#c0392b"), rgb("#8e44ad"), rgb("#16a085"), rgb("#2e75b6"), rgb("#d35400"), rgb("#e67e22"), rgb("#27ae60"), rgb("#7ab648"))
  let shape_base = (20800, 20300, 19700, 19100, 18700, 18700, 19100, 19400, 19000, 18200, 17200, 16300, 15600, 15200, 15000, 15300, 16000, 17800, 20500, 23500, 26000, 25800, 24000, 21500)
  for j in range(8) {
    let dip = dips.at(j)
    let pts = ()
    for h in range(24) {
      let v = shape_base.at(h)
      if h >= 8 and h <= 16 {
        let w = calc.sin((h - 8) / 8.0 * 3.14159)
        v -= dip * w
      }
      // 2019/2020 晚间峰值略高
      if j >= 6 and h >= 19 and h <= 21 { v += 400 + (j - 6) * 300 }
      pts.push((X(h), Y(v)))
    }
    pline(pts, col: cols.at(j), w: 2.0pt)
  }
  // 底部图例（年份）
  let leg = ((rgb("#2e75b6"), "2012（实际）"),) + cols.enumerate().map(((j, c)) => (c, str(2013 + j)))
  for (i, (c, name)) in leg.enumerate() {
    let col = calc.quo(i, 5)
    let row = calc.rem(i, 5)
    let lx = 96 + row * 152
    let ly = (470, 492).at(col)
    draw.line((lx, -ly), (lx + 22, -ly), stroke: (paint: c, thickness: 2pt))
    txt(lx + 27, ly, name, size: 7pt, fill: ink, anchor: "west")
  }

  // 左侧蓝色椭圆注释（净负荷 5,439 MW）
  ellipse(296, 392, 112, 48, fill: rgb("#9dc3e6"), stroke: none)
  txt(296, 372, "净负荷", size: 7.6pt, fill: ink)
  txt(296, 388, "5,439兆瓦", size: 7.6pt, fill: ink)
  txt(296, 404, "2019/5/5", size: 7.6pt, fill: ink)
  draw.line((400, -428), (520, -452), (520, -452), stroke: (paint: rgb("#9dc3e6"), thickness: 3pt))
  // 右侧灰色椭圆注释（3 小时爬坡）
  ellipse(770, 328, 86, 56, fill: rgb("#d0d0d0"), stroke: none)
  txt(770, 308, "实际3小时", size: 7.4pt, fill: ink)
  txt(770, 324, "爬坡", size: 7.4pt, fill: ink)
  txt(770, 340, "15,639兆瓦", size: 7.4pt, fill: ink)
  txt(770, 356, "2019/1/1", size: 7.4pt, fill: ink)
  draw.line((742, -300), (700, -250), stroke: (paint: rgb("#c0c0c0"), thickness: 3pt))
})
