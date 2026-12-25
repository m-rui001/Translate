// =====================================================================
// 图 26.3 —— 钢铁工业单位能耗（UEC, koe/t）与电炉工艺占比（2017）
// 原图：fig_26_26_3.png（882×352 px）
// 左：五国（US/Japan/China/EU/Brazil）× 5 年（2000/2010/2015/2016/2017）柱状图；
// 右：2017 年 UEC 与电炉工艺比例（%）散点图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 882
#let H0 = 338
#let u = W / W0
#let P(x, y) = (x * u, -y * u * 0.960)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let cols = (
  rgb("#4472C4"), rgb("#ED7D31"), rgb("#BFBFBF"), rgb("#FFC000"), rgb("#5B9BD5"),
)
#let yrs = ("2000", "2010", "2015", "2016", "2017")

// 左图绘图区：x=48..486，y=42（700）..288（0）
#let lx0 = 48
#let lx1 = 486
#let lyt = 42
#let lyb = 288
#let lyy(v) = lyb - v * (lyb - lyt) / 700

#let data = (
  ("美国", (355, 258, 258, 260, 252)),
  ("日本", (405, 400, 398, 398, 398)),
  ("中国", (680, 495, 448, 465, 418)),
  ("欧盟", (325, 310, 303, 298, 300)),
  ("巴西", (545, 535, 498, 475, 465)),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 左图 ============
  txt(265, 14, "钢铁工业单位能耗（UEC）", size: 9pt)
  txt(265, 32, "工业，千克油当量/吨", size: 9pt)
  for k in range(8) {
    let v = k * 100
    draw.line(P(lx0, lyy(v)), P(lx1, lyy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(38, lyy(v), str(v), size: 8pt, anchor: "east")
  }
  draw.line(P(lx0, lyb), P(lx1, lyb), stroke: (paint: rgb("#BFBFBF"), thickness: 0.7pt))

  let slot = (lx1 - lx0) / 5
  let bw = 12
  for (ci, (name, vals)) in data.enumerate() {
    let gx = lx0 + (ci + 0.5) * slot
    for (j, v) in vals.enumerate() {
      let cx = gx + (j - 2) * (bw + 1.5)
      draw.rect(P(cx - bw / 2, lyy(v)), P(cx + bw / 2, lyb), fill: cols.at(j), stroke: none)
    }
    let lines = name.split("\n")
    for (li, line) in lines.enumerate() {
      txt(gx, 307 + li * 14, line, size: 8pt)
    }
  }
  // 图例
  for (j, yr) in yrs.enumerate() {
    let lx = 76 + j * 78
    draw.rect(P(lx, 336), P(lx + 11, 347), fill: cols.at(j), stroke: none)
    txt(lx + 15, 341, yr, size: 8pt, anchor: "west")
  }

  // ============ 右图：散点 ============
  txt(675, 14, "单位能耗与电炉工艺占比（2017年）", size: 9pt)
  txt(478, 30, "占比（%）", size: 7.2pt, anchor: "east")
  let rx0 = 490
  let rx1 = 870
  let ryt = 38
  let ryb = 270
  let rxx(v) = rx0 + (v - 200) * (rx1 - rx0) / 300
  let ryy(v) = ryb - v * (ryb - ryt) / 80
  for k in range(9) {
    let v = k * 10
    draw.line(P(rx0, ryy(v)), P(rx1, ryy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(rx0 - 8, ryy(v), str(v), size: 8pt, anchor: "east")
  }
  for k in range(7) {
    let v = 200 + k * 50
    draw.line(P(rxx(v), ryt), P(rxx(v), ryb), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(rxx(v), 288, str(v), size: 8pt)
  }
  draw.rect(P(rx0, ryt), P(rx1, ryb), fill: none, stroke: (paint: rgb("#D9D9D9"), thickness: 0.6pt))
  txt(820, 258, "千克油当量/吨", size: 8.5pt)

  let pts = (
    ("美国", 258, 68), ("德国", 305, 40), ("日本", 410, 24), ("中国", 418, 9), ("巴西", 475, 21),
  )
  for (name, x, y) in pts {
    draw.circle(P(rxx(x), ryy(y)), radius: 4.5 * u * 1cm, fill: rgb("#4472C4"), stroke: none)
  }
  txt(rxx(258), ryy(68) - 15, "美国", size: 8pt)
  txt(rxx(305), ryy(40) - 15, "德国", size: 8pt)
  txt(rxx(410), ryy(24) - 15, "日本", size: 8pt)
  txt(rxx(418), ryy(9) - 15, "中国", size: 8pt)
  txt(rxx(475), ryy(21) - 15, "巴西", size: 8pt)
})
