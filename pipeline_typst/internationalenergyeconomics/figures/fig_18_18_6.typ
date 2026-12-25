// ============================================================
// 图 18.6：2000–2019 年 Benchmark basket 月度交易数量
// 原图 868×362 px；20 根柱状图
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.67cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 868
#let H = 362

#canvas(length: 16cm / 868, {
  rect(0, 0, W, H, fill: white)
  txt(434, 26, "基准一篮子油种月度交易笔数", size: 14pt, fill: rgb("#555555"))
  let x0 = 70.0
  let x1 = 846.0
  let y0 = 280.0
  let y1 = 42.0
  let ky = (y0 - y1) / 60.0
  // y 轴 0–60，每 10
  for i in range(0, 7) {
    let y = y0 - i * 10 * ky
    seg(x0, y, x1, y, col: rgb("#e0e0e0"), w: 0.8pt)
    txt(x0 - 10, y, str(i * 10), size: 9.5pt, fill: ink, anchor: "east")
  }
  seg(x0, y0, x1, y0, col: rgb("#bfbfbf"), w: 0.8pt)
  let vals = (29, 16, 55, 29, 25, 21, 19, 25, 18, 14, 17, 14, 13, 12, 13, 16, 15, 16, 11, 6)
  let step = (x1 - x0) / 20.0
  for i in range(20) {
    let xc = x0 + (i + 0.5) * step
    rect(xc - 8, y0 - vals.at(i) * ky, 16, vals.at(i) * ky, fill: rgb("#2e64b5"))
    rtxt(xc, y0 + 57, str(2000 + i), size: 9pt, fill: ink, angle: -45deg)
  }
})
