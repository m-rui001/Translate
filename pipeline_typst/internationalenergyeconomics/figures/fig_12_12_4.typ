// ============================================================
// 图 12.4：Admiralty Profile 下停电时长对 PV 与 MRE 差异的箱线图
// 原图 758×742 px；4 组 × 3 种停电时长（3/7/14 天）
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 15.66cm, margin: 0pt)
#set text(font: font, size: 8.5pt)
#let W = 758
#let H = 742

#canvas(length: 16cm / 758, {
  rect(0, 0, W, H, fill: white)
  let y0 = 400.0
  let ky = 3.32
  let Y(v) = y0 - v * ky
  // 标题
  txt(340, 16, "Admiralty 剖面", size: 12pt, fill: ink)
  // 坐标轴
  seg(86, 582, 720, 582, col: ink, w: 1.3pt)
  seg(86, 60, 86, 582, col: ink, w: 1.3pt)
  // y 轴刻度 -40..100，每 20
  for v in (-40, -20, 0, 20, 40, 60, 80, 100) {
    let y = Y(v)
    seg(82, y, 86, y, col: ink, w: 1pt)
    txt(76, y, str(v), size: 9.5pt, fill: ink, anchor: "east")
  }
  rtxt(24, 305, "光伏与海洋可再生能源的百分比差异", size: 11pt, fill: ink)
  // 0 参考线（蓝色虚线）
  seg(86, Y(0), 720, Y(0), col: rgb("#1f6fb5"), w: 1.6pt, dash: "dashed")

  // 箱体数据：min, Q1, median, Q3, max
  let data = (
    (( -33, 20, 42, 72, 98), (-33, 25, 50, 73, 98), (-47, 29, 58, 83, 95)),
    (( -8, 2, 10, 20, 48), (-16, 5, 18, 40, 65), (-12, 20, 32, 48, 69)),
    (( -38, 1, 32, 100, 101), (-40, 1, 16, 81, 100), (-37, 0, 15, 43, 100)),
    (( 0, 10, 38, 83, 95), (0, 9, 35, 76, 93), (0, 20, 38, 55, 92)),
  )
  let bcols = (rgb("#2b7bba"), rgb("#f28e2b"), rgb("#4e9a3f"))
  let gcenters = (155, 280, 405, 530)
  let gnames = (("可再生能源", "容量"), ("电池", "容量"), ("发电机", "容量"), ("燃料", "消费"))
  for (gi, grp) in data.enumerate() {
    let cx = gcenters.at(gi)
    for j in range(3) {
      let x = cx - 40 + j * 27
      let (mn, q1, md, q3, mx) = grp.at(j)
      // 须线与端帽
      seg(x + 13, Y(mn), x + 13, Y(mx), col: ink, w: 1.3pt)
      seg(x + 4, Y(mn), x + 22, Y(mn), col: ink, w: 1.3pt)
      seg(x + 4, Y(mx), x + 22, Y(mx), col: ink, w: 1.3pt)
      // 箱体
      rect(x, Y(q3), 26, Y(q1) - Y(q3), fill: bcols.at(j), stroke: (paint: ink, thickness: 1.1pt))
      // 中位线
      seg(x, Y(md), x + 26, Y(md), col: ink, w: 1.3pt)
    }
    // 组标签（倾斜 -45°）
    rtxt(cx, 620, gnames.at(gi).at(0), size: 10pt, fill: ink, angle: -45deg)
    rtxt(cx + 24, 636, gnames.at(gi).at(1), size: 10pt, fill: ink, angle: -45deg)
  }

  // 图例（右下角白底框）
  rect(470, 400, 196, 130, fill: white, stroke: (paint: rgb("#bfbfbf"), thickness: 1.2pt), radius: 0.03)
  txt(568, 430, "停运时长（天）", size: 9.5pt, fill: ink)
  for j in range(3) {
    rect(532, 452 + j * 25, 28, 14, fill: bcols.at(j), stroke: (paint: ink, thickness: 0.8pt))
    txt(580, 459 + j * 25, str(3 + j * 4), size: 9.5pt, fill: ink, anchor: "west")
  }
})
