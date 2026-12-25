// ============================================================
// 图 14.3：锂电池系统各成本构成占比（5 组 100% 水平堆积条）
// 原图 881×437 px；横轴 0–100%，每 10%
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.94cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 881
#let H = 437

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let x0 = 44.0
  let x1 = 860.0
  let kx = (x1 - x0) / 100.0
  txt(452, 26, "成本构成占系统总成本比例", size: 12pt, fill: ink)
  // x 轴 0–100%，每 10%
  for i in range(0, 11) {
    let x = x0 + i * 10 * kx
    seg(x, 42, x, 292, col: rgb("#e3e3e3"), w: 0.6pt)
    txt(x, 312, str(i * 10) + "%", size: 8.6pt, fill: ink)
  }
  let cols = (rgb("#1f3864"), rgb("#2e75b6"), rgb("#8faadc"), rgb("#b4c7e7"), rgb("#d9e2f3"), rgb("#70ad47"), rgb("#ffc000"), rgb("#ed7d31"), rgb("#c00000"))
  // 每行分界（百分比）
  let rows = (
    (6.5, 29.5, 35.5, 41.5, 61.0, 77.5, 88.0, 89.5, 100.0),
    (6.5, 29.5, 35.5, 41.5, 60.5, 64.5, 91.0, 97.0, 100.0),
    (6.5, 29.5, 35.0, 41.0, 54.5, 64.0, 70.5, 77.0, 100.0),
    (6.5, 29.5, 35.0, 41.0, 54.5, 64.0, 70.5, 77.0, 100.0),
    (5.0, 13.5, 20.0, 31.5, 32.0, 47.0, 47.5, 78.0, 100.0),
  )
  let ycs = (50, 106, 162, 218, 274)
  for (ri, cuts) in rows.enumerate() {
    let yc = ycs.at(ri)
    let prev = 0.0
    for j in range(9) {
      let hi = cuts.at(j)
      if hi > prev + 0.05 {
        rect(x0 + prev * kx, yc, (hi - prev) * kx, 32, fill: cols.at(j))
      }
      prev = hi
    }
  }
  // 图例（两行）
  let names = ("负极", "正极", "电解液", "隔膜", "其他材料", "人工", "管理费用", "利润率", "其余")
  let lx = (44, 160, 285, 382, 485, 622, 722, 822, 44)
  for i in range(9) {
    let col = calc.rem(i, 5)
    let row = calc.div-euclid(i, 5)
    let x = if row == 0 { (44, 160, 285, 385, 492).at(col) } else { (44, 160, 285, 385).at(col) }
    let y = 352 + row * 32
    rect(x, y - 10, 12, 12, fill: cols.at(i))
    txt(x + 18, y - 3, names.at(i), size: 8.2pt, fill: ink, anchor: "west")
  }
})
