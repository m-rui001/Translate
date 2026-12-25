// ============================================================
// 图 11.4：主要国家地热发电装机容量（MW）
// 原图 881×460 px；水平条形图，11 个国家/地区
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.35cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 881
#let H = 460

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let x0 = 150.0
  let x1 = 850.0
  let kx = (x1 - x0) / 3000.0
  // x 轴刻度 0–3000，每 500
  for i in range(0, 7) {
    let x = x0 + i * 500 * kx
    seg(x, 18, x, 415, col: rgb("#e3e3e3"), w: 0.7pt)
    txt(x, 430, str(i * 500), size: 8.4pt, fill: ink)
  }
  let rows = (
    ("其他", 1000),
    ("*日本", 500),
    ("冰岛", 750),
    ("意大利", 780),
    ("*肯尼亚", 800),
    ("墨西哥", 920),
    ("新西兰", 930),
    ("土耳其", 1500),
    ("菲律宾", 1900),
    ("印度尼西亚", 2150),
    ("美国", 2570),
  )
  for (i, (name, v)) in rows.enumerate() {
    let yc = 30 + i * 38.5
    txt(138, yc, name, size: 8.6pt, fill: ink, anchor: "east")
    rect(x0, yc - 8, v * kx, 16, fill: rgb("#c9c9c9"))
  }
})
