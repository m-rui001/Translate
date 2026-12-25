// ============================================================
// 图 18.2：1960–1989 年石油价格与市场结构变化（$/bbl）
// 原图 855×293 px；柱状图 + 三个时期标注
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 5.48cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 855
#let H = 293

#canvas(length: 16cm / 855, {
  rect(0, 0, W, H, fill: white)
  let x0 = 82.0
  let x1 = 820.0
  let y0 = 196.0
  let y1 = 12.0
  let ky = (y0 - y1) / 40.0
  // y 轴 0–40，每 5
  for i in range(0, 9) {
    let y = y0 - i * 5 * ky
    seg(x0, y, x1, y, col: rgb("#d9d9d9"), w: 0.6pt)
    txt(x0 - 6, y, str(i * 5), size: 8.5pt, fill: ink, anchor: "east")
  }
  rtxt(16, 100, "美元/桶", size: 9pt, fill: ink, weight: "bold")
  seg(x0, y0, x1, y0, col: ink, w: 0.8pt)
  // 30 根柱（1960–1989）
  let vals = (2.2, 2.2, 2.2, 2.2, 2.2, 2.2, 2.2, 2.2, 2.2, 2.2, 2.2, 2.4, 2.4, 3.2, 3.3, 3.4, 6.4, 7.3, 11.7, 13.0, 13.2, 20.0, 32.2, 35.1, 32.2, 27.3, 27.1, 25.8, 12.2, 15.5)
  let step = (x1 - x0) / 30.0
  for i in range(30) {
    let xc = x0 + (i + 0.5) * step
    rect(xc - 8.5, y0 - vals.at(i) * ky, 17, vals.at(i) * ky, fill: rgb("#7f86bf"), stroke: (paint: ink, thickness: 0.8pt))
    if calc.rem(i, 2) == 0 {
      rtxt(xc, y0 + 16, str(1960 + i), size: 8pt, fill: ink, angle: -45deg)
    }
  }
  // 标注
  txt(198, 118, "大型石油公司控制市场", size: 9pt, fill: ink)
  seg(105, 160, 290, 160, col: ink, w: 0.7pt)
  txt(432, 62, "水平井时代结束", size: 9pt, fill: ink)
  txt(432, 78, "整合", size: 9pt, fill: ink)
  seg(320, 180, 605, 40, col: ink, w: 0.9pt)
  txt(758, 34, "直井时代结束", size: 9pt, fill: ink)
  txt(758, 50, "整合", size: 9pt, fill: ink)
  txt(822, 278, "年份", size: 10pt, fill: ink, weight: "bold", anchor: "east")
})
