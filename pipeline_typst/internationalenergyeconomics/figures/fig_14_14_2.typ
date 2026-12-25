// ============================================================
// 图 14.2：2010–2017 年锂离子电池销售量（按用途，GWh/年）
// 原图 881×411 px；堆积面积图
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.47cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 881
#let H = 411

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let x0 = 86.0
  let x1 = 838.0
  let y0 = 366.0
  let y1 = 18.0
  let ky = (y0 - y1) / 140.0
  // y 轴 0–140，每 20
  for i in range(0, 8) {
    let y = y0 - i * 20 * ky
    seg(78, y, x1 + 8, y, col: rgb("#e2e2e2"), w: 0.6pt)
    txt(70, y, str(i * 20), size: 8.8pt, fill: ink, anchor: "east")
  }
  rtxt(22, 190, "锂离子电池销量（吉瓦时/年）", size: 10pt, fill: ink)
  seg(78, y0, x1 + 8, y0, col: rgb("#bfbfbf"), w: 0.8pt)

  // 各年累计边界（2010–2017）：Electronics、EV、Stationary、Other
  let e = (20.5, 22.0, 24.0, 25.5, 26.5, 25.5, 26.0, 26.0)
  let v = (21.0, 23.0, 26.0, 32.0, 42.0, 67.0, 75.0, 100.0)
  let s = (21.5, 23.5, 26.5, 33.0, 43.5, 72.0, 81.0, 107.0)
  let o = (22.5, 25.0, 28.0, 35.5, 48.0, 77.0, 91.0, 123.0)
  let X(i) = x0 + i * (x1 - x0) / 7.0
  let Y(vv) = y0 - vv * ky
  // 自底向上绘制面积：Electronics、EV、Stationary、Other
  let fill_area(lo, hi, col) = {
    let pts = ()
    for i in range(8) { pts.push((X(i), Y(hi.at(i)))) }
    for j in range(8) { let i = 7 - j; pts.push((X(i), Y(lo.at(i)))) }
    let c = pts.map(p => (p.at(0), -p.at(1)))
    draw.line(..c, close: true, fill: col, stroke: (paint: rgb("#3a3a3a"), thickness: 0.8pt))
  }
  fill_area((0, 0, 0, 0, 0, 0, 0, 0), e, rgb("#1f6aa5"))
  fill_area(e, v, rgb("#8bc34a"))
  fill_area(v, s, rgb("#c0392b"))
  fill_area(s, o, rgb("#f5b800"))

  // x 轴年份
  for i in range(8) {
    txt(X(i), y0 + 20, str(2010 + i), size: 9.5pt, fill: ink)
  }
  // 图例（左上）
  let names = ("其他", "固定式储能与工业", "电动汽车", "电子")
  let cols = (rgb("#f5b800"), rgb("#c0392b"), rgb("#8bc34a"), rgb("#1f6aa5"))
  for i in range(4) {
    let y = 34 + i * 27
    rect(128, y - 8, 13, 13, fill: cols.at(i), stroke: (paint: rgb("#3a3a3a"), thickness: 0.6pt))
    txt(148, y - 1, names.at(i), size: 9pt, fill: ink, anchor: "west")
  }
})
