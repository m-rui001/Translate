// ============================================================
// 图 16.3：陆地风电与光伏 30 天逐时发电出力曲线（GW）
// 原图 879×484 px；上下两幅折线图
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.81cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 879
#let H = 484

#canvas(length: 16cm / 879, {
  rect(0, 0, W, H, fill: white)
  let blue = rgb("#1f6fb5")
  let yel = rgb("#ffc000")

  // ---------- 上图：Wind onshore ----------
  txt(440, 16, "陆上风电出力曲线", size: 11pt, fill: ink, weight: "bold")
  let x0 = 55.0
  let x1 = 852.0
  let y0 = 158.0
  let y1 = 42.0
  let ky = (y0 - y1) / 60.0
  for v in (0, 20, 40, 60) {
    let y = y0 - v * ky
    seg(x0, y, x1, y, col: rgb("#e3e3e3"), w: 0.6pt)
    txt(x0 - 10, y, if v == 0 { "-" } else { str(v) }, size: 7.5pt, fill: ink, anchor: "east")
  }
  rtxt(18, 100, "吉瓦", size: 8.5pt, fill: ink, weight: "bold")
  seg(x0, y0, x1, y0, col: rgb("#bfbfbf"), w: 0.7pt)
  for d in range(1, 32) {
    let x = x0 + (d - 0.5) * (x1 - x0) / 31.0
    txt(x, y0 + 12, str(d), size: 6.5pt, fill: ink)
  }
  txt(x1, y0 + 24, "days", size: 7pt, fill: ink, anchor: "east")
  // 风电曲线（按原图主要峰谷逐日近似）
  let wind = (31, 26, 29, 38, 36, 30, 22, 16, 13, 9, 6, 5, 7, 11, 22, 24, 15, 11, 8, 14, 16, 24, 33, 28, 34, 30, 24, 15, 11, 9, 6, 9, 19)
  let pts = ()
  let nsub = 10
  for i in range(wind.len() - 1) {
    for k in range(0, nsub) {
      let t = k / nsub
      let x = x0 + (i + t) * (x1 - x0) / 30.0
      let base = wind.at(i) + (wind.at(i + 1) - wind.at(i)) * t
      let v = calc.max(1, base + calc.sin((i + t) * 3.1) * 3.2 + calc.sin((i + t) * 7.3) * 2.2)
      pts.push((x, y0 - v * ky))
    }
  }
  pline(pts, col: blue, w: 2.2pt)

  // ---------- 下图：Solar PV ----------
  txt(440, 198, "光伏发电出力曲线", size: 11pt, fill: ink, weight: "bold")
  let y0b = 438.0
  let y1b = 232.0
  let kyb = (y0b - y1b) / 60.0
  for v in (0, 20, 40, 60) {
    let y = y0b - v * kyb
    seg(x0, y, x1, y, col: rgb("#e3e3e3"), w: 0.6pt)
    txt(x0 - 10, y, if v == 0 { "-" } else { str(v) }, size: 7.5pt, fill: ink, anchor: "east")
  }
  rtxt(18, 335, "吉瓦", size: 8.5pt, fill: ink, weight: "bold")
  seg(x0, y0b, x1, y0b, col: rgb("#bfbfbf"), w: 0.7pt)
  for d in range(1, 32) {
    let x = x0 + (d - 0.5) * (x1 - x0) / 31.0
    txt(x, y0b + 12, str(d), size: 6.5pt, fill: ink)
  }
  txt(x1, y0b + 24, "days", size: 7pt, fill: ink, anchor: "east")
  // 光伏出力：每日典型白天单峰，峰值随日期变化
  let peaks = (25, 34, 26, 29, 30, 30, 25, 27, 33, 37, 33, 35, 29, 17, 18, 19, 20, 20, 27, 28, 27, 30, 28, 27, 25, 30, 34, 35, 40, 38, 34)
  let ppts = ()
  for d in range(0, 31) {
    let xc = x0 + (d + 0.5) * (x1 - x0) / 31.0
    let pk = peaks.at(d)
    for k in range(0, 16) {
      let t = k / 15.0
      let val = pk * calc.pow(calc.sin(t * 3.14159), if d == 13 or d == 14 or d == 15 { 1.6 } else { 1.3 })
      ppts.push((xc - 0.42 * (x1 - x0) / 31.0 + t * 0.84 * (x1 - x0) / 31.0, y0b - val * kyb))
    }
  }
  pline(ppts, col: yel, w: 2.2pt)
})
