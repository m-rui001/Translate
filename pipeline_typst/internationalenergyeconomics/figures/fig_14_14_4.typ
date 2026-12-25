// ============================================================
// 图 14.4：原材料需求与超级工厂产能（2018/2023/2028）
// 原图 881×534 px；4 种材料分组柱 + 底部 Megafactory Capacity
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 9.70cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 881
#let H = 534

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  txt(452, 24, "原材料需求与超级工厂产能", size: 11pt, fill: ink)
  let base = 372.0
  let top = 48.0
  let ky = (base - top) / 2000000.0
  // y 轴 0–2,000,000，每 500,000
  let labs = ("0", "500,000", "1,000,000", "1,500,000", "2,000,000")
  for i in range(0, 5) {
    let y = base - i * 500000 * ky
    seg(130, y, 872, y, col: rgb("#e3e3e3"), w: 0.7pt)
    txt(122, y, labs.at(i), size: 8.8pt, fill: ink, anchor: "east")
  }
  rtxt(34, 200, "吨", size: 9.5pt, fill: ink)
  let cols = (rgb("#2e75b6"), rgb("#ed7d31"), rgb("#a6a6a6"), rgb("#ffc000"))
  let names = ("石墨负极", "锂", "镍", "钴")
  let groups = ((196, "2018", (380000, 320000, 100000, 100000), "296.5吉瓦时"), (470, "2023", (1160000, 1030000, 520000, 220000), "964.8吉瓦时"), (744, "2028", (1920000, 1720000, 1020000, 290000), "1,593.5吉瓦时"))
  for (xc, yr, vals, cap) in groups {
    for j in range(4) {
      let x = xc - 76 + j * 38
      bar(x, base - vals.at(j) * ky, base, 30, fill: cols.at(j))
    }
    txt(xc, base + 18, yr, size: 9.5pt, fill: ink)
    txt(xc, 484, cap, size: 9.5pt, fill: ink, weight: "bold")
  }
  // 图例（左上）
  for i in range(4) {
    let y = 62 + i * 30
    rect(168, y - 9, 11, 11, fill: cols.at(i))
    txt(186, y - 3, names.at(i), size: 9pt, fill: ink, anchor: "west")
  }
  // 底部超级工厂产能说明
  txt(86, 470, "超级工厂", size: 9.5pt, fill: ink, weight: "bold")
  txt(86, 488, "容量", size: 9.5pt, fill: ink, weight: "bold")
})
