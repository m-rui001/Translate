// ============================================================
// 图 11.3：2019 年各地区地热装机容量份额（水平条形图，%）
// 原图 881×444 px；8 个地区，横轴 0–35%
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.06cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 881
#let H = 444

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let x0 = 176.0
  let kx = (870.0 - x0) / 35.0
  // 纵向网格与 x 轴刻度 0–35%，每 5%
  for i in range(0, 8) {
    let x = x0 + i * 5 * kx
    seg(x, 14, x, 400, col: rgb("#e3e3e3"), w: 0.7pt)
    txt(x, 416, str(i * 5) + "%", size: 8.2pt, fill: ink)
  }
  let rows = (
    ("南美洲", 0.3, 30),
    ("中美洲与加勒比", 5.0, 80),
    ("非洲", 5.8, 130),
    ("大洋洲", 7.0, 181),
    ("欧亚大陆", 11.1, 231),
    ("欧洲", 11.6, 281),
    ("北美洲", 24.5, 331),
    ("亚洲", 32.2, 381),
  )
  for (name, v, yc) in rows {
    txt(x0 - 16, yc, name, size: 8.8pt, fill: ink, anchor: "east")
    rect(x0, yc - 9, v * kx, 18, fill: rgb("#d0d0d0"))
  }
  txt(440, 438, "装机容量份额（%）", size: 9.2pt, fill: ink)
})
