// ============================================================
// 图 7.1：主要国家/地区发电机组（或设备）年龄结构（100% 堆积条）
// 原图 875×403 px；右侧标注各区域平均年龄
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.37cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 875
#let H = 403

#canvas(length: 16cm / 875, {
  rect(0, 0, W, H, fill: white)
  let cd = rgb("#00839d")
  let cl = rgb("#6ac1d8")
  let cg = rgb("#029b3f")
  let cy = rgb("#fabb0a")
  let co = rgb("#e7791b")
  let x0 = 157.0
  let x1 = 745.0
  let kx = (x1 - x0) / 100.0

  // 各行：名称、平均年龄、五段百分比累计边界
  let rows = (
    ("美国", 39, (0.5, 9.0, 9.0, 56.6, 100.0)),
    ("欧盟", 35, (0.0, 0.0, 16.2, 89.1, 100.0)),
    ("俄罗斯", 40, (24.5, 31.6, 38.4, 85.0, 100.0)),
    ("日本", 29, (1.7, 13.3, 54.6, 90.6, 100.0)),
    ("韩国", 21, (23.5, 44.2, 71.6, 100.0, 100.0)),
    ("印度", 23, (38.9, 70.9, 83.8, 93.7, 100.0)),
    ("中国", 7, (79.3, 94.6, 99.7, 100.0, 100.0)),
  )
  let cols = (cd, cl, cg, cy, co)
  let ycs = (55, 96, 138, 180, 221, 264, 305)
  for (i, (name, avg, cuts)) in rows.enumerate() {
    let yc = ycs.at(i)
    txt(150, yc, name, size: 8.5pt, fill: ink, anchor: "east")
    let prev = 0.0
    for j in range(5) {
      let hi = cuts.at(j)
      if hi > prev + 0.05 {
        rect(x0 + prev * kx, yc - 11, (hi - prev) * kx, 22, fill: cols.at(j))
      }
      prev = hi
    }
    txt(806, yc, str(avg), size: 8.5pt, fill: ink, weight: "bold")
  }
  // 右侧标题
  txt(806, 20, "平均年龄", size: 9pt, fill: ink, weight: "bold")

  // 横轴 0–100%，每 20%
  for i in range(0, 6) {
    let x = x0 + i * 20 * kx
    seg(x, 328, x, 333, col: ink, w: 0.6pt)
    txt(x, 344, str(i * 20) + "%", size: 8.5pt, fill: ink)
  }
  // 图例
  let leg = (("<10年", cd), ("10–20年", cl), ("20–30年", cg), ("30–40年", cy), (">40年", co))
  let lx = (163, 276, 420, 552, 687)
  for i in range(5) {
    let (lab, col) = leg.at(i)
    rect(lx.at(i), 376, 10, 10, fill: col)
    txt(lx.at(i) + 16, 383, lab, size: 7.8pt, fill: ink, anchor: "west")
  }
})
