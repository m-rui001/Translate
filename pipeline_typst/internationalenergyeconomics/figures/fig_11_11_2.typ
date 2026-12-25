// ============================================================
// 图 11.2：2010–2019 年全球地热发电装机容量（MW）
// 原图 881×436 px；灰色柱状图，纵轴 0–16000
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.92cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 881
#let H = 436

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let base = 357.0
  let top = 16.0
  let k = (base - top) / 16000.0
  let gc = rgb("#d0d0d0")
  // y 轴 0–16000，每 2000
  for i in range(0, 9) {
    let y = base - i * 2000 * k
    seg(84, y, 872, y, col: rgb("#e3e3e3"), w: 0.7pt)
    txt(74, y, str(i * 2000), size: 8.4pt, fill: ink, anchor: "east")
  }
  seg(84, base, 872, base, col: rgb("#bfbfbf"), w: 0.8pt)
  // 10 根柱（2010–2019）
  let vals = (10000, 10150, 10500, 10700, 11150, 11750, 12250, 12700, 13200, 13900)
  let xcs = (110, 190, 270, 350, 426, 507, 590, 670, 750, 831)
  for i in range(10) {
    bar(xcs.at(i) - 13, base - vals.at(i) * k, base, 26, fill: gc)
    txt(xcs.at(i), base + 16, str(2010 + i), size: 8.8pt, fill: ink)
  }
})
