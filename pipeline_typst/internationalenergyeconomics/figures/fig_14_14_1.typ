// ============================================================
// 图 14.1：2010–2017 年各类储能累计装机容量（GWh）
// 原图 881×342 px；堆积柱状图（5 种技术）
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.21cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 881
#let H = 342

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let base = 276.0
  let top = 14.0
  let ky = (base - top) / 4.0
  // y 轴 0–4.0，每 0.5
  for i in range(0, 9) {
    let y = base - i * 0.5 * ky
    seg(66, y, 840, y, col: rgb("#e2e2e2"), w: 0.6pt)
    txt(58, y, if i == 0 { "0.0" } else { str(i * 0.5) }, size: 8.2pt, fill: ink, anchor: "east")
  }
  rtxt(18, 160, "总装机容量（吉瓦时）", size: 10pt, fill: ink)
  let cols = (rgb("#1a9850"), rgb("#ffc000"), rgb("#7030a0"), rgb("#4fc3e8"), rgb("#c00000"))
  // 自底向上各年分段：Li-ion, Lead-Acid, Sodium, Flow, Other
  let data = (
    (0.01, 0.05, 0.57, 0.00, 0.00),
    (0.11, 0.06, 0.62, 0.02, 0.01),
    (0.25, 0.06, 0.60, 0.02, 0.01),
    (0.36, 0.08, 0.62, 0.02, 0.02),
    (0.50, 0.14, 0.71, 0.08, 0.02),
    (0.86, 0.12, 1.02, 0.13, 0.03),
    (1.50, 0.10, 1.25, 0.15, 0.04),
    (2.02, 0.06, 1.32, 0.14, 0.08),
  )
  for (i, segs) in data.enumerate() {
    let xc = 134.0 + i * 84.0
    let yb = base
    for j in range(5) {
      let h = segs.at(j) * ky
      if h > 0.2 { rect(xc - 27, yb - h, 54, h, fill: cols.at(j)) }
      yb -= h
    }
    txt(xc, base + 18, str(2010 + i), size: 8.6pt, fill: ink)
  }
  // 图例（左上）
  let names = ("其他", "液流", "钠", "铅酸", "锂离子")
  let lcols = (rgb("#c00000"), rgb("#4fc3e8"), rgb("#7030a0"), rgb("#ffc000"), rgb("#1a9850"))
  for i in range(5) {
    let y = 46 + i * 26
    rect(100, y - 8, 13, 13, fill: lcols.at(i))
    txt(120, y - 1, names.at(i), size: 9pt, fill: ink, anchor: "west")
  }
})
