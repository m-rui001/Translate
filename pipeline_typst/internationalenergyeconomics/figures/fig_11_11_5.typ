// ============================================================
// 图 11.5：主要国家地热发电年发电量（GWh）
// 原图 878×460 px；水平条形图，11 个国家/地区
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.38cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 878
#let H = 460

#canvas(length: 16cm / 878, {
  rect(0, 0, W, H, fill: white)
  let x0 = 150.0
  let x1 = 850.0
  let kx = (x1 - x0) / 20000.0
  // x 轴刻度 0–20000，每 5000
  for i in range(0, 5) {
    let x = x0 + i * 5000 * kx
    seg(x, 18, x, 415, col: rgb("#e3e3e3"), w: 0.7pt)
    txt(x, 430, str(i * 5000), size: 8.4pt, fill: ink)
  }
  let rows = (
    ("其他", 5700),
    ("*日本", 2700),
    ("冰岛", 6000),
    ("意大利", 6300),
    ("*肯尼亚", 5100),
    ("墨西哥", 5500),
    ("新西兰", 7800),
    ("土耳其", 7500),
    ("菲律宾", 10500),
    ("印度尼西亚", 13200),
    ("美国", 19000),
  )
  for (i, (name, v)) in rows.enumerate() {
    let yc = 30 + i * 38.5
    txt(138, yc, name, size: 8.6pt, fill: ink, anchor: "east")
    rect(x0, yc - 8, v * kx, 16, fill: rgb("#8c8c8c"))
  }
})
