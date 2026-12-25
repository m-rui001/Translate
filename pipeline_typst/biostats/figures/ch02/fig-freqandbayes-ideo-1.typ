// 图 2.26 —— 8 号染色体选定区域的 CpG 位置图（Gviz 风格，原图 640×640）
// 上方灰色坐标尺（3–5 mb）、左侧 CpG 竖条、中间密集的 CpG 位点灰线，
// 下方为 8 号染色体 ideogram（着丝粒、带型、端粒与红色高亮框）。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 640
#let u = 7.5 / W

#fig(W, H, u, P => {
  let ink = rgb("#222222")
  let grey = rgb("#9A9A9A")
  // 坐标尺外框
  box(P, 105, 62, 575, 102, fill: white, paint: ink, sw: 1.2pt)
  // 坐标尺内灰色条与刻度
  box(P, 110, 70, 570, 90, fill: rgb("#C9C9C9"), paint: rgb("#888888"), sw: 0.6pt)
  for (x, lab) in ((250, "3 mb"), (360, "4 mb"), (470, "5 mb")) {
    seg(P, x, 70, x, 90, sw: 0.8pt)
    t(P, x, 82, lab, size: 7pt, anchor: "center")
  }
  // 左侧竖条（CpG 标签）
  box(P, 40, 130, 92, 480, fill: rgb("#D8D8D8"), paint: ink, sw: 1pt)
  t(P, 66, 305, "CpG", size: 9pt, fill: white, weight: "bold", anchor: "center", rot: 90deg)
  // 密集 CpG 位点灰色竖线（位置为示意性分布，覆盖 130–480）
  let sites = (
    108, 118, 126, 137, 148, 160, 171, 180, 190, 201, 214, 225, 238, 247, 258, 269, 279, 289,
    300, 312, 322, 334, 345, 356, 367, 378, 389, 399, 410, 421, 432, 443, 454, 465, 476, 487,
    497, 508, 519, 530, 541, 552, 562,
  )
  for x in sites {
    seg(P, x, 132, x, 478, paint: grey, sw: 0.7pt)
  }
  // 红色高亮框（左侧 CpG 岛区域）
  box(P, 108, 435, 168, 478, paint: rgb("#E02020"), sw: 2pt)
  // 底部染色体 ideogram（圆角长条，带带型与着丝粒）
  let cy = 545
  let hh = 48
  // 染色体主体（两端圆角）
  let chrpts = ()
  for k in range(13) {
    let a = -calc.pi / 2 + k * calc.pi / 12
    chrpts.push((108 + 24 * calc.cos(a), cy + hh / 2 * calc.sin(a)))
  }
  chrpts.push((492, cy + hh / 2))
  for k in range(13) {
    let a = calc.pi / 2 + k * calc.pi / 12
    chrpts.push((516 + 24 * calc.cos(a), cy + hh / 2 * calc.sin(a)))
  }
  chrpts.push((516, cy - hh / 2))
  chrpts.push((108, cy - hh / 2))
  ln(P, chrpts, closed: true, fill: white, paint: ink, sw: 1.6pt)
  // 端粒橙色（两端）
  box(P, 88, cy - hh / 2, 120, cy + hh / 2, fill: rgb("#F5A623"), paint: ink, sw: 1pt, radius: 10pt)
  box(P, 504, cy - hh / 2, 536, cy + hh / 2, fill: rgb("#F5A623"), paint: ink, sw: 1pt, radius: 10pt)
  // 臂标注 p / q
  t(P, 200, cy + 4, "p", size: 11pt, weight: "bold", anchor: "center")
  t(P, 380, cy + 4, "q", size: 11pt, weight: "bold", anchor: "center")
  // 着丝粒缢痕（中心横线 + 缺口）
  box(P, 258, cy - hh / 2, 320, cy + hh / 2, fill: white, paint: ink, sw: 1.4pt)
  seg(P, 258, cy, 320, cy, paint: ink, sw: 1.2pt)
  // 异染色质网纹区（右侧 q 臂末段）
  box(P, 400, cy - hh / 2, 505, cy + hh / 2, paint: ink, sw: 1.2pt)
  for k in range(14) {
    let x1 = 400 + k * 7.5
    seg(P, x1, cy - hh / 2, x1 + 26, cy + hh / 2, paint: rgb("#666666"), sw: 0.6pt)
    seg(P, x1 + 26, cy - hh / 2, x1, cy + hh / 2, paint: rgb("#666666"), sw: 0.6pt)
  }
  // 虚线连接：红框 → 染色体端粒区；右侧刻度 → 异染色质
  seg(P, 138, 480, 138, 515, paint: ink, sw: 1pt, dash: (3pt, 3pt))
  seg(P, 475, 480, 475, 515, paint: ink, sw: 1pt, dash: (3pt, 3pt))
  // 底部注释
  t(P, 42, 600, "Pseudoautosomal", size: 7pt, fill: rgb("#E8A020"), anchor: "start")
  t(P, 42, 614, "区域", size: 7pt, fill: rgb("#E8A020"), anchor: "start")
  t(P, 470, 600, "heterochromatin", size: 7pt, fill: ink, anchor: "start")
  t(P, 520, 600, "Pseudoautosomal", size: 7pt, fill: rgb("#E8A020"), anchor: "start")
  t(P, 520, 614, "区域", size: 7pt, fill: rgb("#E8A020"), anchor: "start")
}, size: 8pt)
